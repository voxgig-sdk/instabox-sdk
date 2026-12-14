# Identity entity test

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


class TestIdentityEntity:

    def test_should_create_instance(self):
        testsdk = InstaboxSDK.test(None, None)
        ent = testsdk.Identity(None)
        assert ent is not None

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = InstaboxSDK.test(
            None, runner.at_path({"feature": {"validate": {"active": True}}}))
        with pytest.raises(Exception) as err:
            client.Identity(None).list({"org_id": 1}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_run_basic_flow(self):
        setup = _identity_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["list", "update"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "identity." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            print("LIVE STEP {\"id\":\"identity.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /v1/orgs/{id}/identities/{name}\"}")
            return self._run_get_only_flow(setup)

        if setup["live"]:
            for _live_key in ["org01"]:
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live entity test blocked: needs {_live_key} via INSTABOX_TEST_IDENTITY_ENTID")
        if setup["live"]:
            runner.live_miss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a identity record it did not create")
        client = setup["client"]

        # Bootstrap entity data from existing test data.
        identity_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.identity")))
        identity_ref01_data = None
        if len(identity_ref01_data_raw) > 0:
            identity_ref01_data = helpers.to_map(identity_ref01_data_raw[0][1])

        if setup["live"]:
            runner.live_pace()
        # LIST
        identity_ref01_ent = client.Identity(None)
        identity_ref01_match = {
            "org_id": setup["idmap"]["org01"],
        }

        identity_ref01_list_result = identity_ref01_ent.list(identity_ref01_match, None)
        assert isinstance(identity_ref01_list_result, list)

        if setup["live"]:
            runner.live_pace()
        # UPDATE
        identity_ref01_data_up0_up = {
            "id": identity_ref01_data["id"],
            "org_id": setup["idmap"]["org_id"],
        }

        identity_ref01_markdef_up0_name = "audience"
        identity_ref01_markdef_up0_value = "Mark01-identity_ref01_" + str(setup["now"])
        identity_ref01_data_up0_up[identity_ref01_markdef_up0_name] = identity_ref01_markdef_up0_value

        identity_ref01_resdata_up0 = helpers.to_map(runner.entity_data(identity_ref01_ent.update(identity_ref01_data_up0_up, None)))
        assert identity_ref01_resdata_up0 is not None
        assert runner.live_same_id(identity_ref01_resdata_up0.get("id"), identity_ref01_data_up0_up["id"])
        assert identity_ref01_resdata_up0[identity_ref01_markdef_up0_name] == identity_ref01_markdef_up0_value


    def _run_get_only_flow(self, setup):
        if setup["live"]:
            for _live_key in ["org01"]:
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live entity test blocked: needs {_live_key} via INSTABOX_TEST_IDENTITY_ENTID")
        client = setup["client"]

        # Bootstrap entity data from existing test data.
        identity_ref01_data_raw = vs.items(helpers.to_map(
            vs.getpath(setup["data"], "existing.identity")))
        identity_ref01_data = None
        if len(identity_ref01_data_raw) > 0:
            identity_ref01_data = helpers.to_map(identity_ref01_data_raw[0][1])

        if setup["live"]:
            runner.live_pace()
        # LIST
        identity_ref01_ent = client.Identity(None)
        identity_ref01_match = {
            "org_id": setup["idmap"]["org01"],
        }

        identity_ref01_list_result = identity_ref01_ent.list(identity_ref01_match, None)
        assert isinstance(identity_ref01_list_result, list)



def _identity_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/identity/IdentityTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = InstaboxSDK.test(options, runner.at_path(extra))

    # Generate idmap via transform.
    idmap = vs.transform(
        ["identity01", "identity02", "identity03", "org01", "org02", "org03"],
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
        "INSTABOX_TEST_IDENTITY_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "INSTABOX_TEST_IDENTITY_ENTID": idmap,
        "INSTABOX_TEST_LIVE": "FALSE",
        "INSTABOX_TEST_EXPLAIN": "FALSE",
        "INSTABOX_APIKEY": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("INSTABOX_TEST_IDENTITY_ENTID"))
    if idmap_resolved is None:
        idmap_resolved = helpers.to_map(idmap)
    if idmap_resolved.get("org_id") is None:
        idmap_resolved["org_id"] = idmap_resolved.get("org01")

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
