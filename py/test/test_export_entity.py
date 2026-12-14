# Export entity test

import json
import os
import time
import hashlib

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


class TestExportEntity:

    def test_should_create_instance(self):
        testsdk = InstaboxSDK.test(None, None)
        ent = testsdk.Export(None)
        assert ent is not None

    def test_should_refuse_an_invalid_request(self):
        if "validate" not in (shared_config().get("feature") or {}):
            pytest.skip("feature not present in this SDK: validate")
        client = InstaboxSDK.test(
            None, runner.at_path({"feature": {"validate": {"active": True}}}))
        with pytest.raises(Exception) as err:
            client.Export(None).load({"id": 1}, None)
        assert "validate_failed" == getattr(err.value, "code", None)

    def test_should_take_create_route_params(self):
        client = InstaboxSDK.test(None, None)
        dflt = InstaboxSDK.test(None, runner.at_path({"params": {"org_id": "route101"}}))
        for ent, data in [(client.Export({"org_id": "route101"}), {}), (client.Export(None), {"org_id": "route101"}),
                          (dflt.Export(None), {})]:
            explain = {}
            assert ent.create(data, {"explain": explain}) is ent
            for val in {"org_id": "route101"}.values():
                assert str(val) in explain["fetchdef"]["url"], explain["fetchdef"]["url"]

    def test_should_take_direct_route_params(self):
        given = {"org_id": "route101"}
        fetchdef = InstaboxSDK.test(None, runner.at_path({"params": given})).prepare(
            {"path": "/v1/orgs/{id}/exports", "method": "GET"})
        for val in given.values():
            assert str(val) in fetchdef["url"], fetchdef["url"]


    def test_file_flow(self):
        live = os.environ.get("INSTABOX_TEST_LIVE") == "TRUE"
        if not live:
            for _op in ["create","load"]:
                _skip, _reason = runner.is_control_skipped("entityOp", "export." + _op, "unit")
                if _skip:
                    pytest.skip(_reason or "skipped via sdk-test-control.json")
        if live and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            pytest.skip("GET-only live run: the FileExportFlow flow writes")
        setup = _export_basic_setup(None)
        client = setup["client"]
        record = {}
        moved = 0
        offline = 0

        # A step's identity: from the created record, else the setup's id map.
        def id_of(value, key):
            found = setup["idmap"].get(value)
            return found if found is not None else setup["idmap"].get(key)

        # Each step addresses its record afresh: a read of text replaces an entity's data.
        def at(match):
            ent = client.Export(None)
            ent.data_set({**record, **match})
            ent.match_set(match)
            return ent

        # Offline, a read of content the flow did not write reads what the mock is
        # seeded with, under the record it names, or with no id the first by key.
        def seed(match, slot):
            keys = vs.keysof(vs.getpath(setup["data"], "existing.export"))
            sid = str(match["id"]) if match.get("id") is not None else (keys[0] if keys else "")
            for feature in client.features:
                if callable(getattr(feature, "seed_slots", None)):
                    feature.seed_slots({"export": {sid: {
                        slot or "$body": runner.file_content("bytes", 64, 0)}}})

        # CREATE
        create = dict(vs.getpath(setup["data"], ["new", "export", "export_ref01"]) or {})
        create["org_id"] = setup["idmap"].get("org01")
        record = client.Export(None).create(create).data_get()
        assert record.get("id") is not None
        moved += 0

        # LOAD: slot download get
        if not setup["live"]:
            seed({"id": record.get("id")}, "download")
        got_tf0 = at({"id": record.get("id")}).binary("download").bytes()
        assert 0 < len(got_tf0)
        moved += 1

        print("file: FileExportFlow moved " + str(moved) + " transfer(s), " + str(offline) +
              " left to a live run")

    def test_should_run_basic_flow(self):
        setup = _export_basic_setup(None)
        # Per-op sdk-test-control.json skip — basic test exercises a flow with
        # multiple ops; skipping any one skips the whole flow (steps depend
        # on each other).
        _live = setup.get("live", False)
        for _op in ["create", "load"]:
            _skip, _reason = runner.is_control_skipped("entityOp", "export." + _op, "live" if _live else "unit")
            if _skip:
                pytest.skip(_reason or "skipped via sdk-test-control.json")
                return
        if setup["live"] and os.environ.get("VOXGIG_GETONLY_GUARD") == "TRUE":
            print("LIVE STEP {\"id\":\"export.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/exports\"}")
            print("LIVE STEP {\"id\":\"export.load.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: reads a record only export.create.0 gives\"}")
            pytest.skip("Live coverage incomplete: export.create.0 excluded (GET-only live run: needs POST /v1/orgs/{id}/exports); export.load.1 excluded (GET-only live run: reads a record only export.create.0 gives)")

        if setup["live"]:
            for _live_key in ["org01"]:
                if setup.get("synthetic_only") or setup["idmap"].get(_live_key) is None:
                    runner.live_miss(LIVE_STRICT, f"Live entity test blocked: needs {_live_key} via INSTABOX_TEST_EXPORT_ENTID")
        client = setup["client"]

        if setup["live"]:
            runner.live_pace()
        # CREATE
        export_ref01_ent = client.Export(None)
        export_ref01_data = helpers.to_map(vs.getprop(
            vs.getpath(setup["data"], "new.export"), "export_ref01"))
        export_ref01_data["org_id"] = setup["idmap"]["org01"]

        export_ref01_data = helpers.to_map(runner.entity_data(export_ref01_ent.create(export_ref01_data, None)))
        assert export_ref01_data is not None
        assert export_ref01_data["id"] is not None

        if setup["live"]:
            runner.live_pace()
        # LOAD
        export_ref01_match_dt0 = {
            "id": export_ref01_data["id"],
        }
        export_ref01_data_dt0_loaded = export_ref01_ent.load(export_ref01_match_dt0, None)
        export_ref01_data_dt0_load_result = helpers.to_map(runner.entity_data(export_ref01_data_dt0_loaded))
        assert export_ref01_data_dt0_load_result is not None
        assert runner.live_same_id(export_ref01_data_dt0_load_result.get("id"), export_ref01_data["id"])



def _export_basic_setup(extra):
    runner.load_env_local()

    entity_data_file = os.path.join(_TEST_DIR, "../../.sdk/test/entity/export/ExportTestData.json")
    with open(entity_data_file, "r", encoding="utf-8") as f:
        entity_data_source = f.read()

    entity_data = json.loads(entity_data_source)

    options = {}
    options["entity"] = entity_data.get("existing")

    client = InstaboxSDK.test(options, runner.at_path(extra))

    # Generate idmap via transform.
    idmap = vs.transform(
        ["export01", "export02", "export03", "org01", "org02", "org03"],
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
        "INSTABOX_TEST_EXPORT_ENTID")
    _idmap_overridden = _entid_env_raw is not None and _entid_env_raw.strip().startswith("{")

    env = runner.env_override({
        "INSTABOX_TEST_EXPORT_ENTID": idmap,
        "INSTABOX_TEST_LIVE": "FALSE",
        "INSTABOX_TEST_EXPLAIN": "FALSE",
        "INSTABOX_APIKEY": "",
    })

    idmap_resolved = helpers.to_map(
        env.get("INSTABOX_TEST_EXPORT_ENTID"))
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
