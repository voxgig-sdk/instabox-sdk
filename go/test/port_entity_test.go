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
const portEntityLiveStrict = true


type portFailHook struct {
	sdk.BaseFeature
	unexpected int
}

func (f *portFailHook) PreSpec(ctx *sdk.Context) {
	panic("port hook failed")
}

func (f *portFailHook) PreUnexpected(ctx *sdk.Context) {
	f.unexpected++
}

func TestPortEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.Port(nil)
		if ent == nil {
			t.Fatal("expected non-nil PortEntity")
		}
	})

	// The entity Stream(action, ...) method runs the op pipeline and
	// returns a channel over result items. With the streaming feature active it
	// yields the feature's incremental output; otherwise it falls back to the
	// materialised list so Stream always yields.
	t.Run("stream", func(t *testing.T) {
		seed := map[string]any{
			"entity": map[string]any{
				"port": map[string]any{
					"s1": map[string]any{"id": "s1"},
					"s2": map[string]any{"id": "s2"},
					"s3": map[string]any{"id": "s3"},
				},
			},
		}

		// Fallback: streaming inactive -> yields the materialised list items.
		base := sdk.TestSDK(seed, nil)
		var seen []any
		for si := range base.Port(nil).Stream("list", nil, nil) {
			if si.Err != nil {
				t.Fatalf("stream failed: %v", si.Err)
			}
			seen = append(seen, si.Item)
		}
		if len(seen) != 3 {
			t.Fatalf("expected 3 streamed items, got %d", len(seen))
		}

		// Inbound: streaming active -> yields each item from the feature iterator.
		hasStreaming := false
		if fm, ok := core.SharedConfig()["feature"].(map[string]any); ok {
			_, hasStreaming = fm["streaming"]
		}
		if hasStreaming {
			streamSdk := sdk.TestSDK(seed, atPath(map[string]any{
				"feature": map[string]any{"streaming": map[string]any{"active": true}},
			}))
			var got []any
			for si := range streamSdk.Port(nil).Stream("list", nil, nil) {
				if si.Err != nil {
					t.Fatalf("stream failed: %v", si.Err)
				}
				if sub, ok := si.Item.([]any); ok {
					got = append(got, sub...)
				} else {
					got = append(got, si.Item)
				}
			}
			if len(got) != 3 {
				t.Fatalf("expected 3 items via streaming feature, got %d", len(got))
			}
		}
	})

	t.Run("stream-error", func(t *testing.T) {
		offline := map[string]any{"net": map[string]any{"offline": true}}
		var streamerr error
		for si := range sdk.TestSDK(offline, nil).Port(nil).Stream("list", nil, nil) {
			if si.Err != nil {
				streamerr = si.Err
			}
		}
		if nil == streamerr || !strings.Contains(streamerr.Error(), "offline") {
			t.Fatalf("expected the transport failure as a stream value, got %v", streamerr)
		}

		quiet := map[string]any{"ctrl": map[string]any{"throw": false}}
		for si := range sdk.TestSDK(offline, nil).Port(nil).Stream("list", nil, quiet) {
			if si.Err != nil {
				t.Fatalf("throw false: expected no error value, got %v", si.Err)
			}
		}

		if fhHasFeature("rbac") {
			denied := sdk.TestSDK(nil, atPath(map[string]any{
				"feature": map[string]any{"rbac": map[string]any{"active": true, "deny": true}},
			}))
			var denyerr error
			for si := range denied.Port(nil).Stream("list", nil, nil) {
				if si.Err != nil {
					denyerr = si.Err
				}
			}
			if sdkerr, ok := denyerr.(*core.InstaboxError); !ok || "rbac_denied" != sdkerr.Code {
				t.Fatalf("expected the rbac denial as a stream value, got %v", denyerr)
			}
		}
	})

	t.Run("stream-ctrl", func(t *testing.T) {
		explain := map[string]any{}
		ctrl := map[string]any{"explain": explain}
		for range sdk.TestSDK(nil, nil).Port(nil).Stream("list", nil, map[string]any{"ctrl": ctrl}) {
		}
		if _, has := ctrl["stream"]; has || 1 != len(ctrl) {
			t.Fatalf("the stream changed the caller's ctrl")
		}
		if 0 == len(explain) {
			t.Fatalf("the caller's explain record was not filled")
		}
	})

	t.Run("unexpected", func(t *testing.T) {
		hook := &portFailHook{
			BaseFeature: sdk.BaseFeature{Version: "0.0.1", Name: "failhook", Active: true}}
		client, err := extendedClient(map[string]any{
			"feature": map[string]any{"test": map[string]any{"active": true}},
			"extend":  []any{hook},
		})
		if nil != err {
			t.Fatal(err)
		}

		_, err = client.Port(nil).List(nil, nil)
		if nil == err || !strings.Contains(err.Error(), "hook failed") {
			t.Fatalf("expected the hook's failure, got %v", err)
		}
		if 0 == hook.unexpected {
			t.Fatalf("PreUnexpected did not fire")
		}

		fired := hook.unexpected
		if _, err := client.Port(nil).List(nil, map[string]any{"throw": false}); nil != err {
			t.Fatalf("throw false: expected no error, got %v", err)
		}
		if fired == hook.unexpected {
			t.Fatalf("throw false: PreUnexpected did not fire")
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
		_, err := client.Port(nil).List(map[string]any{"access": 1}, nil)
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
		}{{client.Port(given()), map[string]any{}}, {client.Port(nil), given()},
			{dflt.Port(nil), map[string]any{}}} {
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
		fetchdef, err := dflt.Prepare(map[string]any{"path": "/v1/machines/{id}/ports", "method": "GET"})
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
		setup := portBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create", "list", "remove"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "port." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"port.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/machines/{id}/ports\"}")
			t.Log("LIVE STEP {\"id\":\"port.remove.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/machines/{id}/ports/{port}\"}")
			t.Log("LIVE STEP {\"id\":\"port.list.3\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}")
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		portRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.port")))
		var portRef01Data map[string]any
		if len(portRef01DataRaw) > 0 {
			portRef01Data = core.ToMapAny(portRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = portRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		portRef01Ent := client.Port(nil)
		portRef01Match := map[string]any{}

		portRef01ListResult, err := portRef01Ent.List(portRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, portRef01ListOk := portRef01ListResult.([]any)
		if !portRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", portRef01ListResult)
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"machine01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, portEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_PORT_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		if setup.live {
			livePace()
		}
		// CREATE
		portRef01Ent := client.Port(nil)
		portRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "port"}), "port_ref01"))
		portRef01Data["machine_id"] = setup.idmap["machine01"]

		portRef01DataResult, err := portRef01Ent.Create(portRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		portRef01Data = core.ToMapAny(entityData(portRef01DataResult))
		if portRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if portRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

		if setup.live {
			livePace()
		}
		// LIST
		portRef01Match := map[string]any{}

		portRef01ListResult, err := portRef01Ent.List(portRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		portRef01List, portRef01ListOk := portRef01ListResult.([]any)
		if !portRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", portRef01ListResult)
		}

		foundItem := vs.Select(entityListToData(portRef01List), map[string]any{"id": portRef01Data["id"]})
		if vs.IsEmpty(foundItem) {
			t.Fatal("expected to find created entity in list")
		}

		if setup.live {
			livePace()
		}
		// REMOVE
		portRef01MatchRm0 := map[string]any{
			"id": portRef01Data["id"],
		}
		if v := setup.idmap["machine_id"]; v != nil {
			portRef01MatchRm0["machine_id"] = v
		} else {
			portRef01MatchRm0["machine_id"] = setup.idmap["machine01"]
		}
		_, err = portRef01Ent.Remove(portRef01MatchRm0, nil)
		if err != nil {
			t.Fatalf("remove failed: %v", err)
		}

		if setup.live {
			livePace()
		}
		// LIST
		portRef01MatchRt0 := map[string]any{}

		portRef01ListRt0Result, err := portRef01Ent.List(portRef01MatchRt0, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		portRef01ListRt0, portRef01ListRt0Ok := portRef01ListRt0Result.([]any)
		if !portRef01ListRt0Ok {
			t.Fatalf("expected list result to be an array, got %T", portRef01ListRt0Result)
		}

		notFoundItem := vs.Select(entityListToData(portRef01ListRt0), map[string]any{"id": portRef01Data["id"]})
		if !vs.IsEmpty(notFoundItem) {
			t.Fatal("expected removed entity to not be in list")
		}

	})
}

func portBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "port", "PortTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read port test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse port test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"port01", "port02", "port03", "machine01", "machine02", "machine03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_PORT_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_PORT_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_PORT_ENTID"])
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
