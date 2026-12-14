# Org entity test

require "minitest/autorun"
require "json"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::OrgEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.Org(nil)
    assert !ent.nil?
  end

  def test_list_entities
    seed = {
      "entity" => {
        "org" => {
          "l1" => { "id" => "l1" },
          "l2" => { "id" => "l2" },
        },
      },
    }
    items = InstaboxSDK.test(seed, nil).Org(nil).list(nil, nil)
    # list resolves to one entity per record; data_get reads the record.
    assert_equal 2, items.length
    items.each do |item|
      assert item.respond_to?(:data_get)
      assert item.data_get.is_a?(Hash)
    end
  end

  # The entity stream(action, ...) method runs the op pipeline and
  # returns an Enumerator over result items. With the streaming feature active
  # it yields the feature's incremental output; otherwise it falls back to the
  # materialised list so stream always yields.
  def test_stream
    seed = {
      "entity" => {
        "org" => {
          "s1" => { "id" => "s1" },
          "s2" => { "id" => "s2" },
          "s3" => { "id" => "s3" },
        },
      },
    }

    # Fallback: streaming inactive -> yields the materialised list items.
    base = InstaboxSDK.test(seed, nil)
    seen = base.Org(nil).stream("list", nil, nil).to_a
    assert_equal 3, seen.length

    # Inbound: streaming active -> yields each item from the feature.
    cfg = InstaboxConfig.shared_config
    if cfg["feature"].is_a?(Hash) && cfg["feature"].key?("streaming")
      sdk = InstaboxSDK.test(seed, { "feature" => { "streaming" => { "active" => true } } })
      got = []
      sdk.Org(nil).stream("list", nil, nil).each do |item|
        if item.is_a?(Array)
          got.concat(item)
        else
          got << item
        end
      end
      assert_equal 3, got.length
    end
  end

  class FailHook < InstaboxBaseFeature
    attr_reader :unexpected

    def initialize
      super()
      @name = "failhook"
      @unexpected = 0
    end

    def PreSpec(ctx)
      raise "org hook failed"
    end

    def PreUnexpected(ctx)
      @unexpected += 1
    end
  end

  def test_stream_error
    offline = { "net" => { "offline" => true } }
    err = assert_raises(StandardError) do
      InstaboxSDK.test(offline, nil).Org(nil).stream("list", nil, nil).to_a
    end
    assert_match(/offline/, err.message)

    InstaboxSDK.test(offline, nil).Org(nil)
      .stream("list", nil, { "ctrl" => { "throw" => false } }).to_a

    cfg = InstaboxConfig.shared_config
    if cfg["feature"].is_a?(Hash) && cfg["feature"].key?("rbac")
      denied = InstaboxSDK.test(nil, { "feature" => { "rbac" => { "active" => true, "deny" => true } } })
      err = assert_raises(StandardError) do
        denied.Org(nil).stream("list", nil, nil).to_a
      end
      assert_equal "rbac_denied", err.code
    end
  end

  def test_stream_ctrl
    explain = {}
    ctrl = { "explain" => explain }
    InstaboxSDK.test(nil, nil).Org(nil).stream("list", nil, { "ctrl" => ctrl }).to_a
    assert_equal ["explain"], ctrl.keys
    assert_same explain, ctrl["explain"]
    refute_empty explain
  end

  def test_unexpected
    hook = FailHook.new
    client = InstaboxSDK.new({ "feature" => { "test" => { "active" => true } }, "extend" => [hook] })

    err = assert_raises(StandardError) do
      client.Org(nil).list(nil, nil)
    end
    assert_match(/hook failed/, err.message)
    assert_operator hook.unexpected, :>, 0

    fired = hook.unexpected
    assert_nil client.Org(nil).list(nil, { "throw" => false })
    assert_operator hook.unexpected, :>, fired
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.Org(nil).list({ "cardMissingAt" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_basic_flow
    setup = org_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["list", "update", "load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "org." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"org.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /v1/orgs/{id}\"}"
    client = setup[:client]
    if setup[:live]
      _live_id = setup[:synthetic_only] ? nil : setup[:idmap]["org01"]
      Runner.live_pace
      Runner.live_existing(setup, LIVE_STRICT, "org", "id", _live_id) do
        client.Org(nil).list({}, nil)
      end
    end

    # Bootstrap entity data from existing test data.
    org_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.org")))
    org_ref01_data = nil
    if org_ref01_data_raw.length > 0
      org_ref01_data = Helpers.to_map(org_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    org_ref01_ent = client.Org(nil)
    org_ref01_match = {}

    org_ref01_list_result = org_ref01_ent.list(org_ref01_match, nil)
    assert org_ref01_list_result.is_a?(Array)

    Runner.live_pace if setup[:live]
    # LOAD
    org_ref01_match_dt0 = {
      "id" => org_ref01_data["id"],
    }
    org_ref01_data_dt0_loaded = org_ref01_ent.load(org_ref01_match_dt0, nil)
    org_ref01_data_dt0_load_result = Helpers.to_map(org_ref01_data_dt0_loaded.respond_to?(:data_get) ? org_ref01_data_dt0_loaded.data_get : org_ref01_data_dt0_loaded)
    assert !org_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(org_ref01_data_dt0_load_result["id"], org_ref01_data["id"])

      return
    end

    if setup[:live]
      Runner.live_miss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a org record it did not create")
    end
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    org_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.org")))
    org_ref01_data = nil
    if org_ref01_data_raw.length > 0
      org_ref01_data = Helpers.to_map(org_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    org_ref01_ent = client.Org(nil)
    org_ref01_match = {}

    org_ref01_list_result = org_ref01_ent.list(org_ref01_match, nil)
    assert org_ref01_list_result.is_a?(Array)

    Runner.live_pace if setup[:live]
    # UPDATE
    org_ref01_data_up0_up = {
      "id" => org_ref01_data["id"],
    }

    org_ref01_markdef_up0_name = "cardMissingAt"
    org_ref01_markdef_up0_value = "Mark01-org_ref01_#{setup[:now]}"
    org_ref01_data_up0_up[org_ref01_markdef_up0_name] = org_ref01_markdef_up0_value

    org_ref01_resdata_up0_result = org_ref01_ent.update(org_ref01_data_up0_up, nil)
    org_ref01_resdata_up0 = Helpers.to_map(org_ref01_resdata_up0_result.respond_to?(:data_get) ? org_ref01_resdata_up0_result.data_get : org_ref01_resdata_up0_result)
    assert !org_ref01_resdata_up0.nil?
    assert Runner.live_same_id(org_ref01_resdata_up0["id"], org_ref01_data_up0_up["id"])
    assert_equal org_ref01_resdata_up0[org_ref01_markdef_up0_name], org_ref01_markdef_up0_value

    Runner.live_pace if setup[:live]
    # LOAD
    org_ref01_match_dt0 = {
      "id" => org_ref01_data["id"],
    }
    org_ref01_data_dt0_loaded = org_ref01_ent.load(org_ref01_match_dt0, nil)
    org_ref01_data_dt0_load_result = Helpers.to_map(org_ref01_data_dt0_loaded.respond_to?(:data_get) ? org_ref01_data_dt0_loaded.data_get : org_ref01_data_dt0_loaded)
    assert !org_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(org_ref01_data_dt0_load_result["id"], org_ref01_data["id"])

  end
end

def org_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "org", "OrgTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["org01", "org02", "org03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_ORG_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_ORG_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_ORG_ENTID"])
  if idmap_resolved.nil?
    idmap_resolved = Helpers.to_map(idmap)
  end

  if env["INSTABOX_TEST_LIVE"] == "TRUE"
    merged_opts = Vs.merge([
      # FIRST, so the generated fields below win: sdk-test-control.json's
      # test.client.options adds to the live client, it does not redirect it.
      Runner.live_client_options,
      {
        "apikey" => env["INSTABOX_APIKEY"],
      },
      extra || {},
    ])
    client = InstaboxSDK.new(Helpers.to_map(merged_opts))
  end

  live = env["INSTABOX_TEST_LIVE"] == "TRUE"
  {
    client: client,
    data: entity_data,
    idmap: idmap_resolved,
    env: env,
    explain: env["INSTABOX_TEST_EXPLAIN"] == "TRUE",
    live: live,
    synthetic_only: live && !idmap_overridden,
    now: (Time.now.to_f * 1000).to_i,
  }
end
