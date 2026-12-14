package sdktest

import (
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

	vs "github.com/voxgig-sdk/instabox-sdk/go/utility/struct"
)

// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const identityEntityLiveStrict = true


func TestIdentityEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.Identity(nil)
		if ent == nil {
			t.Fatal("expected non-nil IdentityEntity")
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
		_, err := client.Identity(nil).List(map[string]any{"org_id": 1}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := identityBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"list", "update"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "identity." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"identity.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /v1/orgs/{id}/identities/{name}\"}")
		if setup.live {
			for _, _liveKey := range []string{"org01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, identityEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_IDENTITY_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		identityRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.identity")))
		var identityRef01Data map[string]any
		if len(identityRef01DataRaw) > 0 {
			identityRef01Data = core.ToMapAny(identityRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = identityRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		identityRef01Ent := client.Identity(nil)
		identityRef01Match := map[string]any{
			"org_id": setup.idmap["org01"],
		}

		identityRef01ListResult, err := identityRef01Ent.List(identityRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, identityRef01ListOk := identityRef01ListResult.([]any)
		if !identityRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", identityRef01ListResult)
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"org01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, identityEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_IDENTITY_ENTID", _liveKey)
				}
			}
		}
		if setup.live {
			liveMiss(t, identityEntityLiveStrict, "Live entity test blocked: %s", "the flow updates a identity record it did not create")
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		identityRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.identity")))
		var identityRef01Data map[string]any
		if len(identityRef01DataRaw) > 0 {
			identityRef01Data = core.ToMapAny(identityRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = identityRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		identityRef01Ent := client.Identity(nil)
		identityRef01Match := map[string]any{
			"org_id": setup.idmap["org01"],
		}

		identityRef01ListResult, err := identityRef01Ent.List(identityRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, identityRef01ListOk := identityRef01ListResult.([]any)
		if !identityRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", identityRef01ListResult)
		}

		if setup.live {
			livePace()
		}
		// UPDATE
		identityRef01DataUp0Up := map[string]any{
			"id": identityRef01Data["id"],
			"org_id": setup.idmap["org_id"],
		}

		identityRef01MarkdefUp0Name := "audience"
		identityRef01MarkdefUp0Value := fmt.Sprintf("Mark01-identity_ref01_%d", setup.now)
		identityRef01DataUp0Up[identityRef01MarkdefUp0Name] = identityRef01MarkdefUp0Value

		identityRef01ResdataUp0Result, err := identityRef01Ent.Update(identityRef01DataUp0Up, nil)
		if err != nil {
			t.Fatalf("update failed: %v", err)
		}
		identityRef01ResdataUp0 := core.ToMapAny(entityData(identityRef01ResdataUp0Result))
		if identityRef01ResdataUp0 == nil {
			t.Fatal("expected update result to be a map")
		}
		if !liveSameId(identityRef01ResdataUp0["id"], identityRef01DataUp0Up["id"]) {
			t.Fatal("expected update result id to match")
		}
		if identityRef01ResdataUp0[identityRef01MarkdefUp0Name] != identityRef01MarkdefUp0Value {
			t.Fatalf("expected %s to be updated, got %v", identityRef01MarkdefUp0Name, identityRef01ResdataUp0[identityRef01MarkdefUp0Name])
		}

	})
}

func identityBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "identity", "IdentityTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read identity test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse identity test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"identity01", "identity02", "identity03", "org01", "org02", "org03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_IDENTITY_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_IDENTITY_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_IDENTITY_ENTID"])
	if idmapResolved == nil {
		idmapResolved = core.ToMapAny(idmap)
	}
	// Add org_id alias for update test.
	if idmapResolved["org_id"] == nil {
		idmapResolved["org_id"] = idmapResolved["org01"]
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
