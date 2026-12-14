-- ActivityLease entity test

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


describe("ActivityLeaseEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:ActivityLease(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:ActivityLease(nil):update({ ["id"] = 1, ["machine_id"] = "x" }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = activity_lease_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"update"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "activity_lease." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live and os.getenv("VOXGIG_GETONLY_GUARD") == "TRUE" then
      print("LIVE STEP {\"id\":\"activity_lease.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID}\"}")
      pending("Live coverage incomplete: activity_lease.update.0 excluded (GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID})")
      return
    end

    if setup.live then
      for _, _live_key in ipairs({"machine01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via INSTABOX_TEST_ACTIVITY_LEASE_ENTID")
        end
      end
    end
    if setup.live then
      runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: " .. "the flow updates a activity_lease record it did not create")
    end
    local client = setup.client

    -- Bootstrap entity data from existing test data.
    local activity_lease_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.activity_lease")))
    local activity_lease_ref01_data = nil
    if #activity_lease_ref01_data_raw > 0 then
      activity_lease_ref01_data = helpers.to_map(activity_lease_ref01_data_raw[1][2])
    end

    if setup.live then
      runner.live_pace()
    end
    -- UPDATE
    local activity_lease_ref01_ent = client:ActivityLease(nil)
    local activity_lease_ref01_data_up0_up = {
      id = activity_lease_ref01_data["id"],
      ["machine_id"] = setup.idmap["machine_id"],
    }

    local activity_lease_ref01_markdef_up0_name = "expiresAt"
    local activity_lease_ref01_markdef_up0_value = "Mark01-activity_lease_ref01_" .. tostring(setup.now)
    activity_lease_ref01_data_up0_up[activity_lease_ref01_markdef_up0_name] = activity_lease_ref01_markdef_up0_value

    local activity_lease_ref01_resdata_up0_result, err = activity_lease_ref01_ent:update(activity_lease_ref01_data_up0_up, nil)
    assert.is_nil(err)
    local activity_lease_ref01_resdata_up0 = helpers.to_map(type(activity_lease_ref01_resdata_up0_result) == 'table' and activity_lease_ref01_resdata_up0_result.data_get and activity_lease_ref01_resdata_up0_result:data_get() or activity_lease_ref01_resdata_up0_result)
    assert.is_not_nil(activity_lease_ref01_resdata_up0)
    assert.is_true(runner.live_same_id(activity_lease_ref01_resdata_up0["id"], activity_lease_ref01_data_up0_up["id"]))
    assert.are.equal(activity_lease_ref01_resdata_up0[activity_lease_ref01_markdef_up0_name], activity_lease_ref01_markdef_up0_value)

  end)
end)

function activity_lease_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/activity_lease/ActivityLeaseTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read activity_lease test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "activity_lease01", "activity_lease02", "activity_lease03", "machine01", "machine02", "machine03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("INSTABOX_TEST_ACTIVITY_LEASE_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["INSTABOX_TEST_ACTIVITY_LEASE_ENTID"] = idmap,
    ["INSTABOX_TEST_LIVE"] = "FALSE",
    ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
    ["INSTABOX_APIKEY"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["INSTABOX_TEST_ACTIVITY_LEASE_ENTID"])
  if idmap_resolved == nil then
    idmap_resolved = helpers.to_map(idmap)
  end
  if idmap_resolved["machine_id"] == nil then
    idmap_resolved["machine_id"] = idmap_resolved["machine01"]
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
