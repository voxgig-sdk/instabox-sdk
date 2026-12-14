-- Export entity test

local json = require("dkjson")
local vs = require("utility.struct.struct")
local sdk = require("instabox_sdk")
local helpers = require("core.helpers")
local runner = require("test.runner")

local _test_dir = debug.getinfo(1, "S").source:match("^@(.+/)")  or "./"

-- main.kit.test.live.strict is true (the default is true): a live
-- request that fails, or a live test missing an input it needs,
-- fails the test.
-- An account with no record for a test to read skips it either way.
local LIVE_STRICT = true


describe("ExportEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:Export(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:Export(nil):load({ ["id"] = 1 }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = export_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"create", "load"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "export." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live and os.getenv("VOXGIG_GETONLY_GUARD") == "TRUE" then
      print("LIVE STEP {\"id\":\"export.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/exports\"}")
      print("LIVE STEP {\"id\":\"export.load.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: reads a record only export.create.0 gives\"}")
      pending("Live coverage incomplete: export.create.0 excluded (GET-only live run: needs POST /v1/orgs/{id}/exports); export.load.1 excluded (GET-only live run: reads a record only export.create.0 gives)")
      return
    end

    if setup.live then
      for _, _live_key in ipairs({"org01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via INSTABOX_TEST_EXPORT_ENTID")
        end
      end
    end
    local client = setup.client

    if setup.live then
      runner.live_pace()
    end
    -- CREATE
    local export_ref01_ent = client:Export(nil)
    local export_ref01_data = helpers.to_map(vs.getprop(
      vs.getpath(setup.data, "new.export"), "export_ref01"))
    export_ref01_data["org_id"] = setup.idmap["org01"]

    local export_ref01_data_result, err = export_ref01_ent:create(export_ref01_data, nil)
    assert.is_nil(err)
    export_ref01_data = helpers.to_map(type(export_ref01_data_result) == 'table' and export_ref01_data_result.data_get and export_ref01_data_result:data_get() or export_ref01_data_result)
    assert.is_not_nil(export_ref01_data)
    assert.is_not_nil(export_ref01_data["id"])

    if setup.live then
      runner.live_pace()
    end
    -- LOAD
    local export_ref01_match_dt0 = {
      id = export_ref01_data["id"],
    }
    local export_ref01_data_dt0_loaded, err = export_ref01_ent:load(export_ref01_match_dt0, nil)
    assert.is_nil(err)
    local export_ref01_data_dt0_load_result = helpers.to_map(type(export_ref01_data_dt0_loaded) == 'table' and export_ref01_data_dt0_loaded.data_get and export_ref01_data_dt0_loaded:data_get() or export_ref01_data_dt0_loaded)
    assert.is_not_nil(export_ref01_data_dt0_load_result)
    assert.is_true(runner.live_same_id(export_ref01_data_dt0_load_result["id"], export_ref01_data["id"]))

  end)

  it("file", function()
    local setup = export_basic_setup(nil)
    local _live = setup.live or false
    for _, _op in ipairs({"create", "load"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "export." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if _live and os.getenv("VOXGIG_GETONLY_GUARD") == "TRUE" then
      pending("GET-only live run: the FileExportFlow flow writes")
      return
    end
    local client = setup.client
    local record = {}
    local moved, offline = 0, 0

    local function merge(a, b)
      local out = {}
      for k, v in pairs(a) do out[k] = v end
      for k, v in pairs(b) do out[k] = v end
      return out
    end

    -- Each step addresses its record afresh: a read of text replaces an entity's data.
    local function at(match)
      local ent = client:Export(nil)
      ent:data_set(merge(record, match))
      ent:match_set(match)
      return ent
    end

    -- The model's digest of what a read must return, independent of file_content.
    local function sha256(data)
      local sha = require("utility.sha")
      return (sha.sha256(data):gsub(".", function(c) return string.format("%02x", c:byte()) end))
    end

    -- Offline, a read of content the flow did not write reads what the mock is
    -- seeded with, under the record it names, or with no id the first by key.
    local function seed(match, slot)
      local sid = match.id ~= nil and tostring(match.id) or
        (vs.keysof(vs.getpath(setup.data, "existing.export"))[1] or "")
      for _, f in ipairs(client.features or {}) do
        if f.name == "test" then
          f:_seed_slots({ ["export"] = { [sid] = {
            [slot == "" and "$body" or slot] = runner.file_content("bytes", 64, 0) } } })
        end
      end
    end

    -- CREATE
    local create = vs.clone(helpers.to_map(vs.getpath(setup.data,
      "new.export." .. "export_ref01")) or {})
    create["org_id"] = setup.idmap["org01"]
    local made = assert(client:Export(nil):create(create))
    record = made:data_get()
    assert.is_not_nil(record["id"])
    moved = moved + 0

    -- LOAD: slot download get
    if not setup.live then seed({ ["id"] = record["id"] }, "download") end
    local got_tf0 = assert(at({ ["id"] = record["id"] }):binary("download"):bytes())
    assert.is_true(0 < #got_tf0)
    moved = moved + 1

    print("file: FileExportFlow moved " .. moved .. " transfer(s), " .. offline .. " left to a live run")
  end)
end)

function export_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/export/ExportTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read export test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "export01", "export02", "export03", "org01", "org02", "org03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("INSTABOX_TEST_EXPORT_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["INSTABOX_TEST_EXPORT_ENTID"] = idmap,
    ["INSTABOX_TEST_LIVE"] = "FALSE",
    ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
    ["INSTABOX_APIKEY"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["INSTABOX_TEST_EXPORT_ENTID"])
  if idmap_resolved == nil then
    idmap_resolved = helpers.to_map(idmap)
  end

  if env["INSTABOX_TEST_LIVE"] == "TRUE" then
    local merged_opts = vs.merge({
      -- FIRST, so the generated fields below win: sdk-test-control.json's
      -- test.client.options adds to the live client, it does not redirect it.
      runner.live_client_options(),
      {
        apikey = env["INSTABOX_APIKEY"],
      },
      extra or {},
    })
    client = sdk.new(helpers.to_map(merged_opts))
  end

  local live = env["INSTABOX_TEST_LIVE"] == "TRUE"
  return {
    client = client,
    data = entity_data,
    idmap = idmap_resolved,
    env = env,
    explain = env["INSTABOX_TEST_EXPLAIN"] == "TRUE",
    live = live,
    synthetic_only = live and not idmap_overridden,
    now = os.time() * 1000,
  }
end
