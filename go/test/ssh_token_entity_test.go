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
const ssh_tokenEntityLiveStrict = true


func TestSshTokenEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.SshToken(nil)
		if ent == nil {
			t.Fatal("expected non-nil SshTokenEntity")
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
		_, err := client.SshToken(nil).List(map[string]any{"machine_id": 1}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("create-route", func(t *testing.T) {
		client := sdk.TestSDK(nil, nil)
		given := func() map[string]any { return map[string]any{"machine_id": "route101"} }
		dflt := sdk.TestSDK(nil, atPath(map[string]any{"params": given()}))
		for i, call := range []struct {
			ent  core.InstaboxEntityBase
			data map[string]any
		}{{client.SshToken(given()), map[string]any{}}, {client.SshToken(nil), given()},
			{dflt.SshToken(nil), map[string]any{}}} {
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
		dflt := sdk.TestSDK(nil, atPath(map[string]any{"params": map[string]any{"machine_id": "route101"}}))
		fetchdef, err := dflt.Prepare(map[string]any{"path": "/v1/machines/{id}/ssh-tokens", "method": "GET"})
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

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := ssh_tokenBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "list", "remove"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "ssh_token." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"ssh_token.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/machines/{id}/ssh-tokens\"}")
			t.Log("LIVE STEP {\"id\":\"ssh_token.remove.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/machines/{id}/ssh-tokens/{tokenID}\"}")
			t.Log("LIVE STEP {\"id\":\"ssh_token.list.3\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
		if setup.live {
			for _, _liveKey := range []string{"machine01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, ssh_tokenEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_SSH_TOKEN_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		sshTokenRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.ssh_token")))
		var sshTokenRef01Data map[string]any
		if len(sshTokenRef01DataRaw) > 0 {
			sshTokenRef01Data = core.ToMapAny(sshTokenRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = sshTokenRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		sshTokenRef01Ent := client.SshToken(nil)
		sshTokenRef01Match := map[string]any{
			"machine_id": setup.idmap["machine01"],
		}

		sshTokenRef01ListResult, err := sshTokenRef01Ent.List(sshTokenRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, sshTokenRef01ListOk := sshTokenRef01ListResult.([]any)
		if !sshTokenRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", sshTokenRef01ListResult)
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"machine01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, ssh_tokenEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_SSH_TOKEN_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		if setup.live {
			livePace()
		}
		// CREATE
		sshTokenRef01Ent := client.SshToken(nil)
		sshTokenRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "ssh_token"}), "ssh_token_ref01"))
		sshTokenRef01Data["machine_id"] = setup.idmap["machine01"]

		sshTokenRef01DataResult, err := sshTokenRef01Ent.Create(sshTokenRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		sshTokenRef01Data = core.ToMapAny(entityData(sshTokenRef01DataResult))
		if sshTokenRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if sshTokenRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

		if setup.live {
			livePace()
		}
		// LIST
		sshTokenRef01Match := map[string]any{
			"machine_id": setup.idmap["machine01"],
		}

		sshTokenRef01ListResult, err := sshTokenRef01Ent.List(sshTokenRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		sshTokenRef01List, sshTokenRef01ListOk := sshTokenRef01ListResult.([]any)
		if !sshTokenRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", sshTokenRef01ListResult)
		}

		foundItem := vs.Select(entityListToData(sshTokenRef01List), map[string]any{"id": sshTokenRef01Data["id"]})
		if vs.IsEmpty(foundItem) {
			t.Fatal("expected to find created entity in list")
		}

		if setup.live {
			livePace()
		}
		// REMOVE
		sshTokenRef01MatchRm0 := map[string]any{
			"id": sshTokenRef01Data["id"],
		}
		if v := setup.idmap["machine_id"]; v != nil {
			sshTokenRef01MatchRm0["machine_id"] = v
		} else {
			sshTokenRef01MatchRm0["machine_id"] = setup.idmap["machine01"]
		}
		_, err = sshTokenRef01Ent.Remove(sshTokenRef01MatchRm0, nil)
		if err != nil {
			t.Fatalf("remove failed: %v", err)
		}

		if setup.live {
			livePace()
		}
		// LIST
		sshTokenRef01MatchRt0 := map[string]any{
			"machine_id": setup.idmap["machine01"],
		}

		sshTokenRef01ListRt0Result, err := sshTokenRef01Ent.List(sshTokenRef01MatchRt0, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		sshTokenRef01ListRt0, sshTokenRef01ListRt0Ok := sshTokenRef01ListRt0Result.([]any)
		if !sshTokenRef01ListRt0Ok {
			t.Fatalf("expected list result to be an array, got %T", sshTokenRef01ListRt0Result)
		}

		notFoundItem := vs.Select(entityListToData(sshTokenRef01ListRt0), map[string]any{"id": sshTokenRef01Data["id"]})
		if !vs.IsEmpty(notFoundItem) {
			t.Fatal("expected removed entity to not be in list")
		}

	})
}

func ssh_tokenBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "ssh_token", "SshTokenTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read ssh_token test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse ssh_token test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"ssh_token01", "ssh_token02", "ssh_token03", "machine01", "machine02", "machine03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_SSH_TOKEN_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_SSH_TOKEN_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_SSH_TOKEN_ENTID"])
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
