package sdktest

import (
	"encoding/json"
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
const exec_history_entryEntityLiveStrict = true


func TestExecHistoryEntryEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.ExecHistoryEntry(nil)
		if ent == nil {
			t.Fatal("expected non-nil ExecHistoryEntryEntity")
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
		_, err := client.ExecHistoryEntry(nil).List(map[string]any{"machine_id": 1}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := exec_history_entryBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"list", "load"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "exec_history_entry." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live {
			for _, _liveKey := range []string{"machine01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, exec_history_entryEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client
		if setup.live {
			var _liveId any
			if !setup.syntheticOnly {
				_liveId = setup.idmap["exec_history_entry01"]
			}
			livePace()
			liveExisting(t, exec_history_entryEntityLiveStrict, setup.data, "exec_history_entry", "id", _liveId,
				func() (any, error) {
					return client.ExecHistoryEntry(nil).List(map[string]any{"machine_id": setup.idmap["machine01"]}, nil)
				})
		}

		// Bootstrap entity data from existing test data (no create step in flow).
		execHistoryEntryRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.exec_history_entry")))
		var execHistoryEntryRef01Data map[string]any
		if len(execHistoryEntryRef01DataRaw) > 0 {
			execHistoryEntryRef01Data = core.ToMapAny(execHistoryEntryRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = execHistoryEntryRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		execHistoryEntryRef01Ent := client.ExecHistoryEntry(nil)
		execHistoryEntryRef01Match := map[string]any{
			"machine_id": setup.idmap["machine01"],
		}

		execHistoryEntryRef01ListResult, err := execHistoryEntryRef01Ent.List(execHistoryEntryRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, execHistoryEntryRef01ListOk := execHistoryEntryRef01ListResult.([]any)
		if !execHistoryEntryRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", execHistoryEntryRef01ListResult)
		}

		if setup.live {
			livePace()
		}
		// LOAD
		execHistoryEntryRef01MatchDt0 := map[string]any{
			"id": execHistoryEntryRef01Data["id"],
		}
		if v := setup.idmap["machine_id"]; v != nil {
			execHistoryEntryRef01MatchDt0["machine_id"] = v
		} else {
			execHistoryEntryRef01MatchDt0["machine_id"] = setup.idmap["machine01"]
		}
		execHistoryEntryRef01DataDt0Loaded, err := execHistoryEntryRef01Ent.Load(execHistoryEntryRef01MatchDt0, nil)
		if err != nil {
			t.Fatalf("load failed: %v", err)
		}
		execHistoryEntryRef01DataDt0LoadResult := core.ToMapAny(entityData(execHistoryEntryRef01DataDt0Loaded))
		if execHistoryEntryRef01DataDt0LoadResult == nil {
			t.Fatal("expected load result to be a map")
		}
		if !liveSameId(execHistoryEntryRef01DataDt0LoadResult["id"], execHistoryEntryRef01Data["id"]) {
			t.Fatal("expected load result id to match")
		}

	})
}

func exec_history_entryBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "exec_history_entry", "ExecHistoryEntryTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read exec_history_entry test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse exec_history_entry test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"exec_history_entry01", "exec_history_entry02", "exec_history_entry03", "machine01", "machine02", "machine03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID"])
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
