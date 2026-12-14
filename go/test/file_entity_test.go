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
const fileEntityLiveStrict = true


func TestFileEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.File(nil)
		if ent == nil {
			t.Fatal("expected non-nil FileEntity")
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
		_, err := client.File(nil).List(map[string]any{"machine_id": 1}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("file", func(t *testing.T) {
		live := os.Getenv("INSTABOX_TEST_LIVE") == "TRUE"
		_mode := "unit"
		if live {
			_mode = "live"
		}
		for _, _op := range []string{} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "file." + _op, _mode); _shouldSkip && !live {
				t.Skip(_reason)
				return
			}
		}
		setup := fileBasicSetup(nil)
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
		at := func(match map[string]any) *sdkentity.FileEntity {
			ent := client.File(nil).(*sdkentity.FileEntity)
			ent.Data(withArgs(record, match))
			ent.Match(match)
			return ent
		}
		_, _ = at, context.Background


		fmt.Printf("file: FileFileFlow moved %d transfer(s), %d left to a live run\n", moved, offline)
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := fileBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"list"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "file." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live {
			for _, _liveKey := range []string{"snapshot01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, fileEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_FILE_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		fileRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.file")))
		var fileRef01Data map[string]any
		if len(fileRef01DataRaw) > 0 {
			fileRef01Data = core.ToMapAny(fileRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = fileRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		fileRef01Ent := client.File(nil)
		fileRef01Match := map[string]any{
			"snapshot_id": setup.idmap["snapshot01"],
		}

		fileRef01ListResult, err := fileRef01Ent.List(fileRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, fileRef01ListOk := fileRef01ListResult.([]any)
		if !fileRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", fileRef01ListResult)
		}

	})
}

func fileBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "file", "FileTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read file test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse file test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"file01", "file02", "file03", "machine01", "machine02", "machine03", "snapshot01", "snapshot02", "snapshot03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_FILE_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_FILE_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_FILE_ENTID"])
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
