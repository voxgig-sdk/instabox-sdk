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
const feedback_reportEntityLiveStrict = true


func TestFeedbackReportEntity(t *testing.T) {
	t.Run("instance", func(t *testing.T) {
		testsdk := sdk.TestSDK(nil, nil)
		ent := testsdk.FeedbackReport(nil)
		if ent == nil {
			t.Fatal("expected non-nil FeedbackReportEntity")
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
		_, err := client.FeedbackReport(nil).Create(map[string]any{"area": 1, "component": "x", "detail": "x", "title": "x", "type": "x"}, nil)
		if sdkerr, ok := err.(*core.InstaboxError); !ok || "validate_failed" != sdkerr.Code {
			t.Fatalf("expected validate_failed, got %v", err)
		}
		if 1 != called {
			t.Fatalf("expected onInvalid once, got %d call(s)", called)
		}
	})

	t.Run("basic", func(tt *testing.T) {
		var t testing.TB = tt
		setup := feedback_reportBasicSetup(nil)
		// Per-op sdk-test-control.json skip — basic test exercises a flow
		// with multiple ops; skipping any op skips the whole flow.
		_mode := "unit"
		if setup.live {
			_mode = "live"
		}
		for _, _op := range []string{"create"} {
			if _shouldSkip, _reason := isControlSkipped("entityOp", "feedback_report." + _op, _mode); _shouldSkip {
				if _reason == "" {
					_reason = "skipped via sdk-test-control.json"
				}
				t.Skip(_reason)
				return
			}
		}
		if setup.live && os.Getenv("VOXGIG_GETONLY_GUARD") == "TRUE" {
			t.Log("LIVE STEP {\"id\":\"feedback_report.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/feedback\"}")
			t.Skip("Live coverage incomplete: feedback_report.create.0 excluded (GET-only live run: needs POST /v1/feedback)")
			return
		}

		client := setup.client
		_ = client

		if setup.live {
			livePace()
		}
		// CREATE
		feedbackReportRef01Ent := client.FeedbackReport(nil)
		feedbackReportRef01Data := core.ToMapAny(vs.GetProp(
			vs.GetPath(setup.data, []any{"new", "feedback_report"}), "feedback_report_ref01"))

		feedbackReportRef01DataResult, err := feedbackReportRef01Ent.Create(feedbackReportRef01Data, nil)
		if err != nil {
			t.Fatalf("create failed: %v", err)
		}
		feedbackReportRef01Data = core.ToMapAny(entityData(feedbackReportRef01DataResult))
		if feedbackReportRef01Data == nil {
			t.Fatal("expected create result to be a map")
		}
		if feedbackReportRef01Data["id"] == nil {
			t.Fatal("expected created entity to have an id")
		}

	})
}

func feedback_reportBasicSetup(extra map[string]any) *entityTestSetup {
	loadEnvLocal()

	_, filename, _, _ := runtime.Caller(0)
	dir := filepath.Dir(filename)

	entityDataFile := filepath.Join(dir, "..", "..", ".sdk", "test", "entity", "feedback_report", "FeedbackReportTestData.json")

	entityDataSource, err := os.ReadFile(entityDataFile)
	if err != nil {
		panic("failed to read feedback_report test data: " + err.Error())
	}

	var entityData map[string]any
	if err := json.Unmarshal(entityDataSource, &entityData); err != nil {
		panic("failed to parse feedback_report test data: " + err.Error())
	}

	options := map[string]any{}
	options["entity"] = entityData["existing"]

	client := sdk.TestSDK(options, atPath(extra))

	// Generate idmap via transform, matching TS pattern.
	idmap, _ := vs.Transform(
		[]any{"feedback_report01", "feedback_report02", "feedback_report03"},
		map[string]any{
			"`$PACK`": []any{"", map[string]any{
				"`$KEY`": "`$COPY`",
				"`$VAL`": []any{"`$FORMAT`", "upper", "`$COPY`"},
			}},
		},
	)

	// Whether *_ENTID supplied the idmap, read before envOverride consumes it:
	// without it, the ids a live flow binds are the fixture's synthetic ones.
	entidEnvRaw := os.Getenv("INSTABOX_TEST_FEEDBACK_REPORT_ENTID")
	idmapOverridden := entidEnvRaw != "" && strings.HasPrefix(strings.TrimSpace(entidEnvRaw), "{")

	env := envOverride(map[string]any{
		"INSTABOX_TEST_FEEDBACK_REPORT_ENTID": idmap,
		"INSTABOX_TEST_LIVE":      "FALSE",
		"INSTABOX_TEST_EXPLAIN":   "FALSE",
		"INSTABOX_APIKEY":         "",
	})

	idmapResolved := core.ToMapAny(env["INSTABOX_TEST_FEEDBACK_REPORT_ENTID"])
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
