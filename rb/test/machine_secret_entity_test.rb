# MachineSecret entity test

require "minitest/autorun"
require "json"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::MachineSecretEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.MachineSecret(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.MachineSecret(nil).load({ "machine_id" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_create_route
    client = InstaboxSDK.test(nil, nil)
    dflt = InstaboxSDK.test(nil, { "params" => { "machine_id" => "route101" } })
    [[client.MachineSecret({ "machine_id" => "route101" }), {}], [client.MachineSecret(nil), { "machine_id" => "route101" }],
     [dflt.MachineSecret(nil), {}]].each do |ent, data|
      explain = {}
      assert_same ent, ent.create(data, { "explain" => explain })
      url = explain["fetchdef"]["url"].to_s
      { "machine_id" => "route101" }.each_value { |val| assert_includes url, val.to_s }
    end
  end

  def test_direct_route
    given = { "machine_id" => "route101" }
    fetchdef = InstaboxSDK.test(nil, { "params" => given })
      .prepare({ "path" => "/v1/machines/{id}/secrets", "method" => "GET" })
    given.each_value { |val| assert_includes fetchdef["url"], val.to_s }
  end

  def test_basic_flow
    setup = machine_secret_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["create", "update", "load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "machine_secret." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"machine_secret.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/machines/{id}/secrets\"}"
      puts "LIVE STEP {\"id\":\"machine_secret.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /v1/machines/{id}/secrets\"}"
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    machine_secret_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.machine_secret")))
    machine_secret_ref01_data = nil
    if machine_secret_ref01_data_raw.length > 0
      machine_secret_ref01_data = Helpers.to_map(machine_secret_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LOAD
    machine_secret_ref01_ent = client.MachineSecret(nil)
    machine_secret_ref01_match_dt0 = {}
    machine_secret_ref01_data_dt0_loaded = machine_secret_ref01_ent.load(machine_secret_ref01_match_dt0, nil)
    assert !machine_secret_ref01_data_dt0_loaded.nil?

      return
    end

    if setup[:live]
      ["machine01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_MACHINE_SECRET_ENTID")
        end
      end
    end
    client = setup[:client]

    Runner.live_pace if setup[:live]
    # CREATE
    machine_secret_ref01_ent = client.MachineSecret(nil)
    machine_secret_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.machine_secret"), "machine_secret_ref01"))
    machine_secret_ref01_data["machine_id"] = setup[:idmap]["machine01"]

    machine_secret_ref01_data_result = machine_secret_ref01_ent.create(machine_secret_ref01_data, nil)
    machine_secret_ref01_data = Helpers.to_map(machine_secret_ref01_data_result.respond_to?(:data_get) ? machine_secret_ref01_data_result.data_get : machine_secret_ref01_data_result)
    assert !machine_secret_ref01_data.nil?

    Runner.live_pace if setup[:live]
    # UPDATE
    machine_secret_ref01_data_up0_up = {
    }

    machine_secret_ref01_resdata_up0_result = machine_secret_ref01_ent.update(machine_secret_ref01_data_up0_up, nil)
    machine_secret_ref01_resdata_up0 = Helpers.to_map(machine_secret_ref01_resdata_up0_result.respond_to?(:data_get) ? machine_secret_ref01_resdata_up0_result.data_get : machine_secret_ref01_resdata_up0_result)
    assert !machine_secret_ref01_resdata_up0.nil?

    Runner.live_pace if setup[:live]
    # LOAD
    machine_secret_ref01_match_dt0 = {}
    machine_secret_ref01_data_dt0_loaded = machine_secret_ref01_ent.load(machine_secret_ref01_match_dt0, nil)
    assert !machine_secret_ref01_data_dt0_loaded.nil?

  end
end

def machine_secret_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "machine_secret", "MachineSecretTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["machine_secret01", "machine_secret02", "machine_secret03", "machine01", "machine02", "machine03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_MACHINE_SECRET_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_MACHINE_SECRET_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_MACHINE_SECRET_ENTID"])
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
