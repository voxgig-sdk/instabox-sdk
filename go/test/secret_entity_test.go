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
const secretEntityLiveStrict = true


func TestSecretEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.Secret(nil)
		if ent == nil {
			t.Fatal("expected non-nil SecretEntity")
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
		_, err := client.Secret(nil).List(map[string]any{"org_id": 1}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := secretBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"list", "update"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "secret." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"secret.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /v1/orgs/{id}/secrets/{name}\"}")
		if setup.live {
			for _, _liveKey := range []string{"org01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, secretEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_SECRET_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		secretRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.secret")))
		var secretRef01Data map[string]any
		if len(secretRef01DataRaw) > 0 {
			secretRef01Data = core.ToMapAny(secretRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = secretRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		secretRef01Ent := client.Secret(nil)
		secretRef01Match := map[string]any{
			"org_id": setup.idmap["org01"],
		}

		secretRef01ListResult, err := secretRef01Ent.List(secretRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, secretRef01ListOk := secretRef01ListResult.([]any)
		if !secretRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", secretRef01ListResult)
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"org01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, secretEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_SECRET_ENTID", _liveKey)
				}
			}
		}
		if setup.live {
			liveMiss(t, secretEntityLiveStrict, "Live entity test blocked: %s", "the flow updates a secret record it did not create")
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		secretRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.secret")))
		var secretRef01Data map[string]any
		if len(secretRef01DataRaw) > 0 {
			secretRef01Data = core.ToMapAny(secretRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = secretRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		secretRef01Ent := client.Secret(nil)
		secretRef01Match := map[string]any{
			"org_id": setup.idmap["org01"],
		}

		secretRef01ListResult, err := secretRef01Ent.List(secretRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, secretRef01ListOk := secretRef01ListResult.([]any)
		if !secretRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", secretRef01ListResult)
		}

		if setup.live {
			livePace()
		}
		// UPDATE
		secretRef01DataUp0Up := map[string]any{
			"id": secretRef01Data["id"],
			"org_id": setup.idmap["org_id"],
		}

		secretRef01MarkdefUp0Name := "createdAt"
		secretRef01MarkdefUp0Value := fmt.Sprintf("Mark01-secret_ref01_%d", setup.now)
		secretRef01DataUp0Up[secretRef01MarkdefUp0Name] = secretRef01MarkdefUp0Value

		secretRef01ResdataUp0Result, err := secretRef01Ent.Update(secretRef01DataUp0Up, nil)
		if err != nil {
			t.Fatalf("update failed: %v", err)
		}
		secretRef01ResdataUp0 := core.ToMapAny(entityData(secretRef01ResdataUp0Result))
		if secretRef01ResdataUp0 == nil {
			t.Fatal("expected update result to be a map")
		}
		if !liveSameId(secretRef01ResdataUp0["id"], secretRef01DataUp0Up["id"]) {
			t.Fatal("expected update result id to match")
		}
		if secretRef01ResdataUp0[secretRef01MarkdefUp0Name] != secretRef01MarkdefUp0Value {
			t.Fatalf("expected %s to be updated, got %v", secretRef01MarkdefUp0Name, secretRef01ResdataUp0[secretRef01MarkdefUp0Name])
		}

	})
}

func secretBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "secret", "SecretTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read secret test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse secret test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"secret01", "secret02", "secret03", "org01", "org02", "org03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_SECRET_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_SECRET_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_SECRET_ENTID"])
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
