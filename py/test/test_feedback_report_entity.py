# FeedbackReport entity test

import json
import os
import time

import pytest

from instabox_sdk.utility.voxgig_struct import voxgig_struct as vs
from instabox_sdk import InstaboxSDK
from instabox_sdk.core import helpers
from instabox_sdk.config import shared_config
from instabox_sdk.feature.base_feature import InstaboxBaseFeature

_TEST_DIR = os.path.dirname(os.path.abspath(__file__))
from test import runner



# main.kit.test.live.strict is true (the default is true): a live
# request that fails, or a live test missing an input it needs,
# fails the test.
# An account with no record for a test to read skips it either way.
LIVE_STRICT = True


class TestFeedbackReportEntity:

    def test_should_create_instance(self):
        testsdk = InstaboxSDK.test(None, None)
        ent = testsdk.FeedbackReport(None)
        assert ent is not None

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = InstaboxSDK.test(
            None, runner.at_path({"feature": {"validate": {"active": True}}}))
        with pytest.raises(Exception) as err:
            client.FeedbackReport(None).create({"area": 1, "component": "x", "detail": "x", "title": "x", "type": "x"}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_run_basic_flow(self):
        setup = _feedback_report_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["create"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "feedback_report." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            print("LIVE STEP {\"id\":\"feedback_report.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/feedback\"}")
            pytest.skip("Live coverage incomplete: feedback_report.create.0 excluded (GET-only live run: needs POST /v1/feedback)")

        client = setup["client"]

        if setup["live"]:
            runner.live_pace()
        # CREATE
        feedback_report_ref01_ent = client.FeedbackReport(None)
        feedback_report_ref01_data = helpers.to_map(vs.getprop(
            vs.getpath(setup["data"], "new.feedback_report"), "feedback_report_ref01"))

        feedback_report_ref01_data = helpers.to_map(runner.entity_data(feedback_report_ref01_ent.create(feedback_report_ref01_data, None)))
        assert feedback_report_ref01_data is not None
        assert feedback_report_ref01_data["id"] is not None



def _feedback_report_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/feedback_report/FeedbackReportTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = InstaboxSDK.test(options, runner.at_path(extra))

    # Generate idmap via transform.
    idmap = vs.transform(
        ["feedback_report01", "feedback_report02", "feedback_report03"],
        {
            "`$PACK`": ["", {
                "`$KEY`": "`$COPY`",
                "`$VAL`": ["`$FORMAT`", "upper", "`$COPY`"],
            }],
        }
    )

    # Whether *_ENTID supplied the idmap, read before env_override consumes
    # it: without it, the ids a live flow binds are the fixture's synthetic ones.
    _entid_env_raw = os.environ.get(
        "INSTABOX_TEST_FEEDBACK_REPORT_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "INSTABOX_TEST_FEEDBACK_REPORT_ENTID": idmap,
        "INSTABOX_TEST_LIVE": "FALSE",
        "INSTABOX_TEST_EXPLAIN": "FALSE",
        "INSTABOX_APIKEY": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("INSTABOX_TEST_FEEDBACK_REPORT_ENTID"))
    if idmap_resolved is None:
        idmap_resolved = helpers.to_map(idmap)

    if env.get("INSTABOX_TEST_LIVE") == "TRUE":
        merged_opts = vs.merge([
            # FIRST, so the generated fields below win: sdk-test-control.json's
            # test.client.options adds to the live client, it does not
            # redirect it.
            runner.live_client_options(),
            {
                "apikey": env.get("INSTABOX_APIKEY"),
            },
            extra or {},
        ])
        client = InstaboxSDK(runner.at_path(helpers.to_map(merged_opts)))

    _live = env.get("INSTABOX_TEST_LIVE") == "TRUE"
    return {
        "client": client,
        "data": entity_data,
        "idmap": idmap_resolved,
        "env": env,
        "explain": env.get("INSTABOX_TEST_EXPLAIN") == "TRUE",
        "live": _live,
        "synthetic_only": _live and not _idmap_overridden,
        "now": int(time.time() * 1000),
    }
