-- Identity entity test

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


describe("IdentityEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:Identity(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:Identity(nil):list({ ["org_id"] = 1 }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = identity_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"list", "update"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "identity." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live and os.getenv("VOXGIG_GETONLY_GUARD") == "TRUE" then
      print("LIVE STEP {\"id\":\"identity.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /v1/orgs/{id}/identities/{name}\"}")
    if setup.live then
      for _, _live_key in ipairs({"org01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via INSTABOX_TEST_IDENTITY_ENTID")
        end
      end
    end
    local client = setup.client

    -- Bootstrap entity data from existing test data.
    local identity_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.identity")))
    local identity_ref01_data = nil
    if #identity_ref01_data_raw > 0 then
      identity_ref01_data = helpers.to_map(identity_ref01_data_raw[1][2])
    end

    if setup.live then
      runner.live_pace()
    end
    -- LIST
    local identity_ref01_ent = client:Identity(nil)
    local identity_ref01_match = {
      ["org_id"] = setup.idmap["org01"],
    }

    local identity_ref01_list_result, err = identity_ref01_ent:list(identity_ref01_match, nil)
    assert.is_nil(err)
    assert.is_table(identity_ref01_list_result)

      return
    end

    if setup.live then
      for _, _live_key in ipairs({"org01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via INSTABOX_TEST_IDENTITY_ENTID")
        end
      end
    end
    if setup.live then
      runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: " .. "the flow updates a identity record it did not create")
    end
    local client = setup.client

    -- Bootstrap entity data from existing test data.
    local identity_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.identity")))
    local identity_ref01_data = nil
    if #identity_ref01_data_raw > 0 then
      identity_ref01_data = helpers.to_map(identity_ref01_data_raw[1][2])
    end

    if setup.live then
      runner.live_pace()
    end
    -- LIST
    local identity_ref01_ent = client:Identity(nil)
    local identity_ref01_match = {
      ["org_id"] = setup.idmap["org01"],
    }

    local identity_ref01_list_result, err = identity_ref01_ent:list(identity_ref01_match, nil)
    assert.is_nil(err)
    assert.is_table(identity_ref01_list_result)

    if setup.live then
      runner.live_pace()
    end
    -- UPDATE
    local identity_ref01_data_up0_up = {
      id = identity_ref01_data["id"],
      ["org_id"] = setup.idmap["org_id"],
    }

    local identity_ref01_markdef_up0_name = "audience"
    local identity_ref01_markdef_up0_value = "Mark01-identity_ref01_" .. tostring(setup.now)
    identity_ref01_data_up0_up[identity_ref01_markdef_up0_name] = identity_ref01_markdef_up0_value

    local identity_ref01_resdata_up0_result, err = identity_ref01_ent:update(identity_ref01_data_up0_up, nil)
    assert.is_nil(err)
    local identity_ref01_resdata_up0 = helpers.to_map(type(identity_ref01_resdata_up0_result) == 'table' and identity_ref01_resdata_up0_result.data_get and identity_ref01_resdata_up0_result:data_get() or identity_ref01_resdata_up0_result)
    assert.is_not_nil(identity_ref01_resdata_up0)
    assert.is_true(runner.live_same_id(identity_ref01_resdata_up0["id"], identity_ref01_data_up0_up["id"]))
    assert.are.equal(identity_ref01_resdata_up0[identity_ref01_markdef_up0_name], identity_ref01_markdef_up0_value)

  end)
end)

function identity_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/identity/IdentityTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read identity test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "identity01", "identity02", "identity03", "org01", "org02", "org03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("INSTABOX_TEST_IDENTITY_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["INSTABOX_TEST_IDENTITY_ENTID"] = idmap,
    ["INSTABOX_TEST_LIVE"] = "FALSE",
    ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
    ["INSTABOX_APIKEY"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["INSTABOX_TEST_IDENTITY_ENTID"])
  if idmap_resolved == nil then
    idmap_resolved = helpers.to_map(idmap)
  end
  if idmap_resolved["org_id"] == nil then
    idmap_resolved["org_id"] = idmap_resolved["org01"]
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
