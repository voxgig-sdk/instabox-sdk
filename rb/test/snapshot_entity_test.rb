# Snapshot entity test

require "minitest/autorun"
require "json"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::SnapshotEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.Snapshot(nil)
    assert !ent.nil?
  end

  def test_list_entities
    seed = {
      "entity" => {
        "snapshot" => {
          "l1" => { "id" => "l1" },
          "l2" => { "id" => "l2" },
        },
      },
    }
    items = InstaboxSDK.test(seed, nil).Snapshot(nil).list(nil, nil)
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
        "snapshot" => {
          "s1" => { "id" => "s1" },
          "s2" => { "id" => "s2" },
          "s3" => { "id" => "s3" },
        },
      },
    }

    # Fallback: streaming inactive -> yields the materialised list items.
    base = InstaboxSDK.test(seed, nil)
    seen = base.Snapshot(nil).stream("list", nil, nil).to_a
    assert_equal 3, seen.length

    # Inbound: streaming active -> yields each item from the feature.
    cfg = InstaboxConfig.shared_config
    if cfg["feature"].is_a?(Hash) && cfg["feature"].key?("streaming")
      sdk = InstaboxSDK.test(seed, { "feature" => { "streaming" => { "active" => true } } })
      got = []
      sdk.Snapshot(nil).stream("list", nil, nil).each do |item|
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
      raise "snapshot hook failed"
    end

    def PreUnexpected(ctx)
      @unexpected += 1
    end
  end

  def test_stream_error
    offline = { "net" => { "offline" => true } }
    err = assert_raises(StandardError) do
      InstaboxSDK.test(offline, nil).Snapshot(nil).stream("list", nil, nil).to_a
    end
    assert_match(/offline/, err.message)

    InstaboxSDK.test(offline, nil).Snapshot(nil)
      .stream("list", nil, { "ctrl" => { "throw" => false } }).to_a

    cfg = InstaboxConfig.shared_config
    if cfg["feature"].is_a?(Hash) && cfg["feature"].key?("rbac")
      denied = InstaboxSDK.test(nil, { "feature" => { "rbac" => { "active" => true, "deny" => true } } })
      err = assert_raises(StandardError) do
        denied.Snapshot(nil).stream("list", nil, nil).to_a
      end
      assert_equal "rbac_denied", err.code
    end
  end

  def test_stream_ctrl
    explain = {}
    ctrl = { "explain" => explain }
    InstaboxSDK.test(nil, nil).Snapshot(nil).stream("list", nil, { "ctrl" => ctrl }).to_a
    assert_equal ["explain"], ctrl.keys
    assert_same explain, ctrl["explain"]
    refute_empty explain
  end

  def test_unexpected
    hook = FailHook.new
    client = InstaboxSDK.new({ "feature" => { "test" => { "active" => true } }, "extend" => [hook] })

    err = assert_raises(StandardError) do
      client.Snapshot(nil).list(nil, nil)
    end
    assert_match(/hook failed/, err.message)
    assert_operator hook.unexpected, :>, 0

    fired = hook.unexpected
    assert_nil client.Snapshot(nil).list(nil, { "throw" => false })
    assert_operator hook.unexpected, :>, fired
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.Snapshot(nil).list({ "createdAt" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_create_route
    client = InstaboxSDK.test(nil, nil)
    dflt = InstaboxSDK.test(nil, { "params" => { "machine_id" => "route101" } })
    [[client.Snapshot({ "machine_id" => "route101" }), {}], [client.Snapshot(nil), { "machine_id" => "route101" }],
     [dflt.Snapshot(nil), {}]].each do |ent, data|
      explain = {}
      assert_same ent, ent.create(data, { "explain" => explain })
      url = explain["fetchdef"]["url"].to_s
      { "machine_id" => "route101" }.each_value { |val| assert_includes url, val.to_s }
    end
  end

  def test_direct_route
    given = { "machine_id" => "route101" }
    fetchdef = InstaboxSDK.test(nil, { "params" => given })
      .prepare({ "path" => "/v1/machines/{id}/snapshots", "method" => "GET" })
    given.each_value { |val| assert_includes fetchdef["url"], val.to_s }
  end

  def test_basic_flow
    setup = snapshot_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["create", "list", "load", "remove"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "snapshot." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"snapshot.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/machines/{id}/snapshots\"}"
      puts "LIVE STEP {\"id\":\"snapshot.remove.3\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/snapshots/{id}\"}"
      puts "LIVE STEP {\"id\":\"snapshot.list.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}"
    client = setup[:client]
    if setup[:live]
      _live_id = setup[:synthetic_only] ? nil : setup[:idmap]["snapshot01"]
      Runner.live_pace
      Runner.live_existing(setup, LIVE_STRICT, "snapshot", "id", _live_id) do
        client.Snapshot(nil).list({}, nil)
      end
    end

    # Bootstrap entity data from existing test data.
    snapshot_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.snapshot")))
    snapshot_ref01_data = nil
    if snapshot_ref01_data_raw.length > 0
      snapshot_ref01_data = Helpers.to_map(snapshot_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    snapshot_ref01_ent = client.Snapshot(nil)
    snapshot_ref01_match = {}

    snapshot_ref01_list_result = snapshot_ref01_ent.list(snapshot_ref01_match, nil)
    assert snapshot_ref01_list_result.is_a?(Array)

    Runner.live_pace if setup[:live]
    # LOAD
    snapshot_ref01_match_dt0 = {
      "id" => snapshot_ref01_data["id"],
    }
    snapshot_ref01_data_dt0_loaded = snapshot_ref01_ent.load(snapshot_ref01_match_dt0, nil)
    snapshot_ref01_data_dt0_load_result = Helpers.to_map(snapshot_ref01_data_dt0_loaded.respond_to?(:data_get) ? snapshot_ref01_data_dt0_loaded.data_get : snapshot_ref01_data_dt0_loaded)
    assert !snapshot_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(snapshot_ref01_data_dt0_load_result["id"], snapshot_ref01_data["id"])

      return
    end

    if setup[:live]
      ["machine01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_SNAPSHOT_ENTID")
        end
      end
    end
    client = setup[:client]

    Runner.live_pace if setup[:live]
    # CREATE
    snapshot_ref01_ent = client.Snapshot(nil)
    snapshot_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.snapshot"), "snapshot_ref01"))
    snapshot_ref01_data["machine_id"] = setup[:idmap]["machine01"]

    snapshot_ref01_data_result = snapshot_ref01_ent.create(snapshot_ref01_data, nil)
    snapshot_ref01_data = Helpers.to_map(snapshot_ref01_data_result.respond_to?(:data_get) ? snapshot_ref01_data_result.data_get : snapshot_ref01_data_result)
    assert !snapshot_ref01_data.nil?
    assert !snapshot_ref01_data["id"].nil?

    Runner.live_pace if setup[:live]
    # LIST
    snapshot_ref01_match = {}

    snapshot_ref01_list_result = snapshot_ref01_ent.list(snapshot_ref01_match, nil)
    assert snapshot_ref01_list_result.is_a?(Array)

    found_item = Vs.select(
      Runner.entity_list_to_data(snapshot_ref01_list_result),
      { "id" => snapshot_ref01_data["id"] })
    assert !Vs.isempty(found_item)

    Runner.live_pace if setup[:live]
    # LOAD
    snapshot_ref01_match_dt0 = {
      "id" => snapshot_ref01_data["id"],
    }
    snapshot_ref01_data_dt0_loaded = snapshot_ref01_ent.load(snapshot_ref01_match_dt0, nil)
    snapshot_ref01_data_dt0_load_result = Helpers.to_map(snapshot_ref01_data_dt0_loaded.respond_to?(:data_get) ? snapshot_ref01_data_dt0_loaded.data_get : snapshot_ref01_data_dt0_loaded)
    assert !snapshot_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(snapshot_ref01_data_dt0_load_result["id"], snapshot_ref01_data["id"])

    Runner.live_pace if setup[:live]
    # REMOVE
    snapshot_ref01_match_rm0 = {
      "id" => snapshot_ref01_data["id"],
    }
    snapshot_ref01_ent.remove(snapshot_ref01_match_rm0, nil)

    Runner.live_pace if setup[:live]
    # LIST
    snapshot_ref01_match_rt0 = {}

    snapshot_ref01_list_rt0_result = snapshot_ref01_ent.list(snapshot_ref01_match_rt0, nil)
    assert snapshot_ref01_list_rt0_result.is_a?(Array)

    not_found_item = Vs.select(
      Runner.entity_list_to_data(snapshot_ref01_list_rt0_result),
      { "id" => snapshot_ref01_data["id"] })
    assert Vs.isempty(not_found_item)

  end
end

def snapshot_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "snapshot", "SnapshotTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["snapshot01", "snapshot02", "snapshot03", "machine01", "machine02", "machine03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_SNAPSHOT_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_SNAPSHOT_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_SNAPSHOT_ENTID"])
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
