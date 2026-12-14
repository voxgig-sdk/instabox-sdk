-- File entity test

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


describe("FileEntity", function()
  it("should create instance", function()
    local testsdk = sdk.test(nil, nil)
    local ent = testsdk:File(nil)
    assert.is_not_nil(ent)
  end)

  it("should refuse an invalid request", function()
    local config = require("config_shared")()
    if type(config.feature) ~= "table" or config.feature.validate == nil then
      pending("feature not present in this SDK: validate")
      return
    end
    local client = sdk.test(nil, { feature = { validate = { active = true } } })
    local _, err = client:File(nil):list({ ["machine_id"] = 1 }, nil)
    assert.are.equal("validate_failed", type(err) == "table" and err.code or nil)
  end)

  it("should run basic flow", function()
    local setup = file_basic_setup(nil)
    -- Per-op sdk-test-control.json skip.
    local _live = setup.live or false
    for _, _op in ipairs({"list"}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "file." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
    end
    if setup.live then
      for _, _live_key in ipairs({"snapshot01"}) do
        if setup.synthetic_only or setup.idmap[_live_key] == nil then
          runner.live_miss(pending, LIVE_STRICT, "Live entity test blocked: needs " .. _live_key .. " via INSTABOX_TEST_FILE_ENTID")
        end
      end
    end
    local client = setup.client

    -- Bootstrap entity data from existing test data.
    local file_ref01_data_raw = vs.items(helpers.to_map(
      vs.getpath(setup.data, "existing.file")))
    local file_ref01_data = nil
    if #file_ref01_data_raw > 0 then
      file_ref01_data = helpers.to_map(file_ref01_data_raw[1][2])
    end

    if setup.live then
      runner.live_pace()
    end
    -- LIST
    local file_ref01_ent = client:File(nil)
    local file_ref01_match = {
      ["snapshot_id"] = setup.idmap["snapshot01"],
    }

    local file_ref01_list_result, err = file_ref01_ent:list(file_ref01_match, nil)
    assert.is_nil(err)
    assert.is_table(file_ref01_list_result)

  end)

  it("file", function()
    local setup = file_basic_setup(nil)
    local _live = setup.live or false
    for _, _op in ipairs({}) do
      local _should_skip, _reason = runner.is_control_skipped("entityOp", "file." .. _op, _live and "live" or "unit")
      if _should_skip then
        pending(_reason or "skipped via sdk-test-control.json")
        return
      end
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
      local ent = client:File(nil)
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
        (vs.keysof(vs.getpath(setup.data, "existing.file"))[1] or "")
      for _, f in ipairs(client.features or {}) do
        if f.name == "test" then
          f:_seed_slots({ ["file"] = { [sid] = {
            [slot == "" and "$body" or slot] = runner.file_content("bytes", 64, 0) } } })
        end
      end
    end


    print("file: FileFileFlow moved " .. moved .. " transfer(s), " .. offline .. " left to a live run")
  end)
end)

function file_basic_setup(extra)
  runner.load_env_local()

  local entity_data_file = _test_dir .. "../../.sdk/test/entity/file/FileTestData.json"
  local f = io.open(entity_data_file, "r")
  if f == nil then
    error("failed to read file test data: " .. entity_data_file)
  end
  local entity_data_source = f:read("*a")
  f:close()

  local entity_data = json.decode(entity_data_source)

  local options = {}
  options["entity"] = entity_data["existing"]

  local client = sdk.test(options, extra)

  -- Generate idmap via transform.
  local idmap = vs.transform(
    { "file01", "file02", "file03", "machine01", "machine02", "machine03", "snapshot01", "snapshot02", "snapshot03" },
    {
      ["`$PACK`"] = { "", {
        ["`$KEY`"] = "`$COPY`",
        ["`$VAL`"] = { "`$FORMAT`", "upper", "`$COPY`" },
      }},
    }
  )

  -- Whether *_ENTID supplied the idmap, read before env_override consumes
  -- it: without it, the ids a live flow binds are the fixture's synthetic ones.
  local entid_env_raw = os.getenv("INSTABOX_TEST_FILE_ENTID")
  local idmap_overridden = entid_env_raw ~= nil and entid_env_raw:match("^%s*{") ~= nil

  local env = runner.env_override({
    ["INSTABOX_TEST_FILE_ENTID"] = idmap,
    ["INSTABOX_TEST_LIVE"] = "FALSE",
    ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
    ["INSTABOX_APIKEY"] = "",
  })

  local idmap_resolved = helpers.to_map(
    env["INSTABOX_TEST_FILE_ENTID"])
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
