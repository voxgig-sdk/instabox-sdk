# Org entity test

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


class _FailHook(InstaboxBaseFeature):
    def __init__(self):
        super().__init__()
        self.name = "failhook"
        self.unexpected = 0

    def init(self, ctx, options):
        pass

    def PreSpec(self, ctx):
        raise RuntimeError("org hook failed")

    def PreUnexpected(self, ctx):
        self.unexpected += 1



# main.kit.test.live.strict is true (the default is true): a live
# request that fails, or a live test missing an input it needs,
# fails the test.
# An account with no record for a test to read skips it either way.
LIVE_STRICT = True


class TestOrgEntity:

    def test_should_create_instance(self):
        testsdk = InstaboxSDK.test(None, None)
        ent = testsdk.Org(None)
        assert ent is not None

    def test_should_stream(self):
        # The entity stream(action, ...) method runs the op
        # pipeline and yields result items. With the streaming feature active
        # it yields the feature's incremental output; otherwise it falls back
        # to the materialised list so stream always yields.
        seed = {
            "entity": {
                "org": {
                    "s1": {"id": "s1"},
                    "s2": {"id": "s2"},
                    "s3": {"id": "s3"},
                }
            }
        }

        # Fallback: streaming inactive -> yields the materialised list items.
        base = InstaboxSDK.test(seed, None)
        seen = list(base.Org(None).stream("list", None, None))
        assert len(seen) == 3

        # Inbound: streaming active -> yields each item from the feature.
        from instabox_sdk.config import shared_config
        cfg = shared_config()
        if isinstance(cfg.get("feature"), dict) and "streaming" in cfg["feature"]:
            sdk = InstaboxSDK.test(
                seed, runner.at_path({"feature": {"streaming": {"active": True}}}))
            got = []
            for item in sdk.Org(None).stream("list", None, None):
                if isinstance(item, list):
                    got.extend(item)
                else:
                    got.append(item)
            assert len(got) == 3

    def test_should_report_a_failed_stream(self):
        offline = {"net": {"offline": True}}
        with pytest.raises(Exception, match="offline"):
            list(InstaboxSDK.test(offline, None).Org(None).stream("list", None, None))

        quiet = {"ctrl": {"throw": False}}
        list(InstaboxSDK.test(offline, None).Org(None).stream("list", None, quiet))

        if "rbac" in (shared_config().get("feature") or {}):
            denied = InstaboxSDK.test(
                None, runner.at_path({"feature": {"rbac": {"active": True, "deny": True}}}))
            with pytest.raises(Exception) as err:
                list(denied.Org(None).stream("list", None, None))
            assert "rbac_denied" == getattr(err.value, "code", None)

    def test_should_leave_the_callers_ctrl(self):
        explain = {}
        ctrl = {"explain": explain}
        list(InstaboxSDK.test(None, None).Org(None).stream("list", None, {"ctrl": ctrl}))
        assert ["explain"] == list(ctrl.keys())
        assert explain is ctrl["explain"] and 0 < len(explain)

    def test_should_fire_pre_unexpected(self):
        hook = _FailHook()
        client = runner.extended_client({"feature": {"test": {"active": True}}, "extend": [hook]})
        with pytest.raises(Exception, match="hook failed"):
            client.Org(None).list(None, None)
        assert 0 < hook.unexpected

        fired = hook.unexpected
        assert client.Org(None).list(None, {"throw": False}) is None
        assert fired < hook.unexpected

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = InstaboxSDK.test(
            None, runner.at_path({"feature": {"validate": {"active": True}}}))
        with pytest.raises(Exception) as err:
            client.Org(None).list({"cardMissingAt": 1}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_run_basic_flow(self):
        setup = _org_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["list", "update", "load"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "org." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            print("LIVE STEP {\"id\":\"org.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /v1/orgs/{id}\"}")
            return self._run_get_only_flow(setup)

        if setup["live"]:
            runner.live_miss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a org record it did not create")
        client = setup["client"]

        # Bootstrap entity data from existing test data.
        org_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.org")))
        org_ref01_data = None
        if len(org_ref01_data_raw) > 0:
            org_ref01_data = helpers.to_map(org_ref01_data_raw[0][1])

        if setup["live"]:
            runner.live_pace()
        # LIST
        org_ref01_ent = client.Org(None)
        org_ref01_match = {}

        org_ref01_list_result = org_ref01_ent.list(org_ref01_match, None)
        assert isinstance(org_ref01_list_result, list)

        if setup["live"]:
            runner.live_pace()
        # UPDATE
        org_ref01_data_up0_up = {
            "id": org_ref01_data["id"],
        }

        org_ref01_markdef_up0_name = "cardMissingAt"
        org_ref01_markdef_up0_value = "Mark01-org_ref01_" + str(setup["now"])
        org_ref01_data_up0_up[org_ref01_markdef_up0_name] = org_ref01_markdef_up0_value

        org_ref01_resdata_up0 = helpers.to_map(runner.entity_data(org_ref01_ent.update(org_ref01_data_up0_up, None)))
        assert org_ref01_resdata_up0 is not None
        assert runner.live_same_id(org_ref01_resdata_up0.get("id"), org_ref01_data_up0_up["id"])
        assert org_ref01_resdata_up0[org_ref01_markdef_up0_name] == org_ref01_markdef_up0_value

        if setup["live"]:
            runner.live_pace()
        # LOAD
        org_ref01_match_dt0 = {
            "id": org_ref01_data["id"],
        }
        org_ref01_data_dt0_loaded = org_ref01_ent.load(org_ref01_match_dt0, None)
        org_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(org_ref01_data_dt0_loaded))
        assert org_ref01_data_dt0_load_result is not None
        assert runner.live_same_id(org_ref01_data_dt0_load_result.get("id"), org_ref01_data["id"])


    def _run_get_only_flow(self, setup):
        client = setup["client"]
        if setup["live"]:
            _live_id = None if setup.get("synthetic_only") else setup["idmap"].get("org01")
            runner.live_pace()
            runner.live_existing(setup, LIVE_STRICT, "org",
                                 lambda: client.Org(None).list({}, None),
                                 "id", _live_id)

        # Bootstrap entity data from existing test data.
        org_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.org")))
        org_ref01_data = None
        if len(org_ref01_data_raw) > 0:
            org_ref01_data = helpers.to_map(org_ref01_data_raw[0][1])

        if setup["live"]:
            runner.live_pace()
        # LIST
        org_ref01_ent = client.Org(None)
        org_ref01_match = {}

        org_ref01_list_result = org_ref01_ent.list(org_ref01_match, None)
        assert isinstance(org_ref01_list_result, list)

        if setup["live"]:
            runner.live_pace()
        # LOAD
        org_ref01_match_dt0 = {
            "id": org_ref01_data["id"],
        }
        org_ref01_data_dt0_loaded = org_ref01_ent.load(org_ref01_match_dt0, None)
        org_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(org_ref01_data_dt0_loaded))
        assert org_ref01_data_dt0_load_result is not None
        assert runner.live_same_id(org_ref01_data_dt0_load_result.get("id"), org_ref01_data["id"])



def _org_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/org/OrgTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = InstaboxSDK.test(options, runner.at_path(extra))

    # Generate idmap via transform.
    idmap = vs.transform(
        ["org01", "org02", "org03"],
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
        "INSTABOX_TEST_ORG_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "INSTABOX_TEST_ORG_ENTID": idmap,
        "INSTABOX_TEST_LIVE": "FALSE",
        "INSTABOX_TEST_EXPLAIN": "FALSE",
        "INSTABOX_APIKEY": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("INSTABOX_TEST_ORG_ENTID"))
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
