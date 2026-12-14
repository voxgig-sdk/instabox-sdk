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
const deliveryEntityLiveStrict = true


func TestDeliveryEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.Delivery(nil)
		if ent == nil {
			t.Fatal("expected non-nil DeliveryEntity")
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
		_, err := client.Delivery(nil).List(map[string]any{"org_id": 1, "webhook_id": "x"}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := deliveryBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"list"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "delivery." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"delivery.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry\"}")
		if setup.live {
			for _, _liveKey := range []string{"org01", "webhook01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, deliveryEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_DELIVERY_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		deliveryRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.delivery")))
		var deliveryRef01Data map[string]any
		if len(deliveryRef01DataRaw) > 0 {
			deliveryRef01Data = core.ToMapAny(deliveryRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = deliveryRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		deliveryRef01Ent := client.Delivery(nil)
		deliveryRef01Match := map[string]any{
			"org_id": setup.idmap["org01"],
			"webhook_id": setup.idmap["webhook01"],
		}

		deliveryRef01ListResult, err := deliveryRef01Ent.List(deliveryRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, deliveryRef01ListOk := deliveryRef01ListResult.([]any)
		if !deliveryRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", deliveryRef01ListResult)
		}

		return
		}

		if setup.live {
			for _, _liveKey := range []string{"org01", "webhook01"} {
				if setup.syntheticOnly || setup.idmap[_liveKey] == nil {
					liveMiss(t, deliveryEntityLiveStrict, "Live entity test blocked: needs %s via INSTABOX_TEST_DELIVERY_ENTID", _liveKey)
				}
			}
		}
		client := setup.client
		_ = client

		// Bootstrap entity data from existing test data (no create step in flow).
		deliveryRef01DataRaw := vs.Items(core.ToMapAny(vs.GetPath(setup.data, "existing.delivery")))
		var deliveryRef01Data map[string]any
		if len(deliveryRef01DataRaw) > 0 {
			deliveryRef01Data = core.ToMapAny(deliveryRef01DataRaw[0][1])
		}
		// Discard guards against Go's unused-var check when the flow's steps
		// happen not to consume the bootstrap data (e.g. list-only flows).
		_ = deliveryRef01Data

		if setup.live {
			livePace()
		}
		// LIST
		deliveryRef01Ent := client.Delivery(nil)
		deliveryRef01Match := map[string]any{
			"org_id": setup.idmap["org01"],
			"webhook_id": setup.idmap["webhook01"],
		}

		deliveryRef01ListResult, err := deliveryRef01Ent.List(deliveryRef01Match, nil)
		if err != nil {
			t.Fatalf("list failed: %v", err)
		}
		_, deliveryRef01ListOk := deliveryRef01ListResult.([]any)
		if !deliveryRef01ListOk {
			t.Fatalf("expected list result to be an array, got %T", deliveryRef01ListResult)
		}

	})
}

func deliveryBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "delivery", "DeliveryTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read delivery test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse delivery test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"delivery01", "delivery02", "delivery03", "org01", "org02", "org03", "webhook01", "webhook02", "webhook03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_DELIVERY_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_DELIVERY_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_DELIVERY_ENTID"])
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
