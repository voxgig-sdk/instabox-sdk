package sdktest

import (
	"context"
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"runtime"
	"strings"
	"testing"
	"time"

	sdk "github.com/voxgig-sdk/instabox-sdk/go"
	"github.com/voxgig-sdk/instabox-sdk/go/core"
	sdkentity "github.com/voxgig-sdk/instabox-sdk/go/entity"

	vs "github.com/voxgig-sdk/instabox-sdk/go/utility/struct"
)

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const exportEntityLiveStrict = true


func TestExportEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.Export(nil)
		if ent == nil {
			t.Fatal("expected non-nil ExportEntity")
		}
	})

	t.Run("validate", func(t *testing.T) {
		if !fhHasFeature("validate") {
			t.Skip("feature not present in this SDK: validate")
		}
		called := 0
		onInvalid := func(map[string]any) { called++; panic("onInvalid failure") }
		client := sdk.TestSDK(nil, atPath(map[string]any{
			"feature": map[string]any{"validate": map[string]any{"active": true, "onInvalid": onInvalid}},
		}))
		_, err := client.Export(nil).Load(map[string]any{"id": 1}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("create-route", func(t *testing.T) {
		client := sdk.TestSDK(nil, nil)
		given := func() map[string]any { return map[string]any{"org_id": "route101"} }
		dflt := sdk.TestSDK(nil, atPath(map[string]any{"params": given()}))
		for i, call := range []struct {
			ent  core.InstaboxEntityBase
			data map[string]any
		}{{client.Export(given()), map[string]any{}}, {client.Export(nil), given()},
			{dflt.Export(nil), map[string]any{}}} {
			explain := map[string]any{}
			if _, err := call.ent.Create(call.data, map[string]any{"explain": explain}); err != nil {
				t.Fatalf("create %d: %v", i, err)
			}
			fetchdef, _ := explain["fetchdef"].(map[string]any)
			url, _ := fetchdef["url"].(string)
			for _, val := range []string{"route101"} {
				if !strings.Contains(url, val) {
					t.Fatalf("create %d: %q lacks %q", i, url, val)
				}
			}
		}
	})

	t.Run("direct-route", func(t *testing.T) {
		dflt := sdk.TestSDK(nil, atPath(map[string]any{"params": map[string]any{"org_id": "route101"}}))
		fetchdef, err := dflt.Prepare(map[string]any{"path": "/v1/orgs/{id}/exports", "method": "GET"})
		if err != nil {
			t.Fatalf("prepare: %v", err)
		}
		url, _ := fetchdef["url"].(string)
		for _, val := range []string{"route101"} {
			if !strings.Contains(url, val) {
				t.Fatalf("%q lacks %q", url, val)
			}
		}
	})

	t.Run("file", func(t *testing.T) {
		live := os.Getenv("INSTABOX_TEST_LIVE") == "TRUE"
		_mode := "unit"
		if live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "load"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "export." + _op, _mode); _shouldSkip && !live {
				t.Skip(_reason)
				return
			}
		}
		if live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Skip("GET-only live run: the FileExportFlow flow writes")
			return
		}
		setup := exportBasicSetup(nil)
		client := setup.client
		record := map[string]any{}
		moved, offline := 0, 0
		_ = record

		// A step's identity: from the created record, else the setup's id map.
		idOf := func(value string, key string) any {
			if id, ok := setup.idmap[value]; ok && nil != id {
				return id
			}
			return setup.idmap[key]
		}
		_ = idOf

		withArgs := func(match map[string]any, extra map[string]any) map[string]any {
			out := map[string]any{}
			for k, v := range match {
				out[k] = v
			}
			for k, v := range extra {
				out[k] = v
			}
			return out
		}
		_ = withArgs

		// Each step addresses its record afresh: a read of text replaces an entity's data.
		at := func(match map[string]any) *sdkentity.ExportEntity {
			ent := client.Export(nil).(*sdkentity.ExportEntity)
			ent.Data(withArgs(record, match))
			ent.Match(match)
			return ent
		}
		_, _ = at, context.Background

		// Offline, a read of content the flow did not write reads what the mock is
		// seeded with, under the record it names, or with no id the first by key.
		seed := func(match map[string]any, slot string) {
			if "" == slot {
				slot = "$body"
			}
			id := fmt.Sprint(match["id"])
			if nil == match["id"] {
				if keys := vs.KeysOf(vs.GetPath(setup.data, "existing.export")); 0 < len(keys) {
					id = keys[0]
				}
			}
			for _, f := range client.Features {
				if store, ok := f.(interface{ SeedSlots(map[string]any) }); ok {
					store.SeedSlots(map[string]any{"export": map[string]any{
						id: map[string]any{slot: fileContent("bytes", 64, 0)}}})
				}
			}
		}

		// CREATE
		create := core.ToMapAny(vs.Clone(vs.GetPath(setup.data, []any{"new", "export", "export_ref01"})))
		if create == nil {
			create = map[string]any{}
		}
		create["org_id"] = setup.idmap["org01"]
		createResult, err := client.Export(nil).Create(create, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		record = core.ToMapAny(entityData(createResult))
		if record == nil || record["id"] == nil {
			t.Fatalf("expected the created record to have an identity: %v", record)
		}
		moved += 0

		// LOAD: slot download get
		if !setup.live {
			seed(map[string]any{"id": record["id"]}, "download")
		}
		gotTf0, err := at(map[string]any{"id": record["id"]}).Binary("download").Bytes(context.Background(), nil, nil)
		if err != nil {
			t.Fatalf("read failed: %v", err)
		}
		if 0 == len(gotTf0) {
			t.Fatal("the read returned no content")
		}
		moved++

		fmt.Printf("file: FileExportFlow moved %d transfer(s), %d left to a live run\n", moved, offline)
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := exportBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "load"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "export." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"export.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/exports\"}")
			t.Log("LIVE STEP {\"id\":\"export.load.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: reads a record only export.create.0 gives\"}")
			t.Skip("Live coverage incomplete: export.create.0 excluded (GET-only live run: needs POST /v1/orgs/{id}/exports); export.load.1 excluded (GET-only live run: reads a record only export.create.0 gives)")
			return
		}

		if setup.live {
			for _, _liveKey := range []string{"org01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, exportEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_EXPORT_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		if setup.live {
			livePace()
		}
		// CREATE
		exportRef01Ent := client.Export(nil)
		exportRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "export"}), "export_ref01"))
		exportRef01Data["org_id"] = setup.idmap["org01"]

		exportRef01DataResult, err := exportRef01Ent.Create(exportRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		exportRef01Data = core.ToMapAny(entityData(exportRef01DataResult))
		if exportRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if exportRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

		if setup.live {
			livePace()
		}
		// LOAD
		exportRef01MatchDt0 := map[string]any{
			"id": exportRef01Data["id"],
		}
		exportRef01DataDt0Loaded, err := exportRef01Ent.Load(exportRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		exportRef01DataDt0LoadResult := core.ToMapAny(entityData(exportRef01DataDt0Loaded))
		if exportRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !liveSameId(exportRef01DataDt0LoadResult["id"], exportRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

	})
}

func exportBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "export", "ExportTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read export test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse export test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"export01", "export02", "export03", "org01", "org02", "org03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_EXPORT_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_EXPORT_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_EXPORT_ENTID"])
	if idmapResolved == nil {
		idmapResolved = core.ToMapAny(idmap)
	}

	if env["INSTABOX_TEST_LIVE"] == "TRUE" {
		// An empty map, not a nil one: Merge returns nil when its last entry
		// is nil, and BasicSetup is normally called with no extras - so a
		// bare nil silently discarded the apikey and server values below.
		extraOpts := extra
		if extraOpts == nil {
			extraOpts = map[string]any{}
		}

		mergedOpts := vs.Merge([]any{
			// liveClientOptions() FIRST, so the generated fields below win:
			// sdk-test-control.json's test.client.options adds to the live
			// client, it does not redirect it.
			liveClientOptions(),
			map[string]any{
				"apikey": env["INSTABOX_APIKEY"],
			},
			extraOpts,
		})
		client = newClient(atPath(core.ToMapAny(mergedOpts)))
	}

	live := env["INSTABOX_TEST_LIVE"] == "TRUE"
	return &entityTestSetup{
		client:        client,
		data:          entityData,
		idmap:         idmapResolved,
		env:           env,
		explain:       env["INSTABOX_TEST_EXPLAIN"] == "TRUE",
		live:          live,
		syntheticOnly: live && !idmapOverridden,
		now:           time.Now().UnixMilli(),
	}
}
