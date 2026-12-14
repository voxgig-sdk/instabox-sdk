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
const activity_leaseEntityLiveStrict = true


func TestActivityLeaseEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.ActivityLease(nil)
		if ent == nil {
			t.Fatal("expected non-nil ActivityLeaseEntity")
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
		_, err := client.ActivityLease(nil).Update(map[string]any{"id": 1, "machine_id": "x"}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := activity_leaseBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"update"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "activity_lease." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"activity_lease.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID}\"}")
			t.Skip("Live coverage incomplete: activity_lease.update.0 excluded (GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID})")
			return
		}

		if setup.live {
			for _, _liveKey := range []string{"machine01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, activity_leaseEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_ACTIVITY_LEASE_ENTID", _liveKey)
				}
			}
		}
		if setup.live {
			liveMiss(t, activity_leaseEntityLiveStrict, "Live entity test blocked: %s", "the flow updates a activity_lease record it did not create")
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		activityLeaseRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.activity_lease")))
		var activityLeaseRef01Data map[string]any
		if len(activityLeaseRef01DataRaw) > 0 {
			activityLeaseRef01Data = core.ToMapAny(activityLeaseRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = activityLeaseRef01Data

		if setup.live {
			livePace()
		}
		// UPDATE
		activityLeaseRef01Ent := client.ActivityLease(nil)
		activityLeaseRef01DataUp0Up := map[string]any{
			"id": activityLeaseRef01Data["id"],
			"machine_id": setup.idmap["machine_id"],
		}

		activityLeaseRef01MarkdefUp0Name := "expiresAt"
		activityLeaseRef01MarkdefUp0Value := fmt.Sprintf("Mark01-activity_lease_ref01_%d", setup.now)
		activityLeaseRef01DataUp0Up[activityLeaseRef01MarkdefUp0Name] = activityLeaseRef01MarkdefUp0Value

		activityLeaseRef01ResdataUp0Result, err := activityLeaseRef01Ent.Update(activityLeaseRef01DataUp0Up, nil)
		if err != nil {
			t.Fatalf("update failed: %v", err)
		}
		activityLeaseRef01ResdataUp0 := core.ToMapAny(entityData(activityLeaseRef01ResdataUp0Result))
		if activityLeaseRef01ResdataUp0 == nil {
			t.Fatal("expected update result to be a map")
		}
		if !liveSameId(activityLeaseRef01ResdataUp0["id"], activityLeaseRef01DataUp0Up["id"]) {
			t.Fatal("expected update result id to match")
		}
		if activityLeaseRef01ResdataUp0[activityLeaseRef01MarkdefUp0Name] != activityLeaseRef01MarkdefUp0Value {
			t.Fatalf("expected %s to be updated, got %v", activityLeaseRef01MarkdefUp0Name, activityLeaseRef01ResdataUp0[activityLeaseRef01MarkdefUp0Name])
		}

	})
}

func activity_leaseBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "activity_lease", "ActivityLeaseTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read activity_lease test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse activity_lease test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"activity_lease01", "activity_lease02", "activity_lease03", "machine01", "machine02", "machine03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_ACTIVITY_LEASE_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_ACTIVITY_LEASE_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_ACTIVITY_LEASE_ENTID"])
	if idmapResolved == nil {
		idmapResolved = core.ToMapAny(idmap)
	}
	// Add machine_id alias for update test.
	if idmapResolved["machine_id"] == nil {
		idmapResolved["machine_id"] = idmapResolved["machine01"]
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
