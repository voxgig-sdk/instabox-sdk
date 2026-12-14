# Export entity test

require "minitest/autorun"
require "json"
require "digest"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::ExportEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.Export(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.Export(nil).load({ "id" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_create_route
    client = InstaboxSDK.test(nil, nil)
    dflt = InstaboxSDK.test(nil, { "params" => { "org_id" => "route101" } })
    [[client.Export({ "org_id" => "route101" }), {}], [client.Export(nil), { "org_id" => "route101" }],
     [dflt.Export(nil), {}]].each do |ent, data|
      explain = {}
      assert_same ent, ent.create(data, { "explain" => explain })
      url = explain["fetchdef"]["url"].to_s
      { "org_id" => "route101" }.each_value { |val| assert_includes url, val.to_s }
    end
  end

  def test_direct_route
    given = { "org_id" => "route101" }
    fetchdef = InstaboxSDK.test(nil, { "params" => given })
      .prepare({ "path" => "/v1/orgs/{id}/exports", "method" => "GET" })
    given.each_value { |val| assert_includes fetchdef["url"], val.to_s }
  end

  def test_file
    setup = export_basic_setup(nil)
    _live = setup[:live] || false
    ["create", "load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "export." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if _live && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      skip("GET-only live run: the FileExportFlow flow writes")
    end
    client = setup[:client]
    record = {}
    moved = 0
    offline = 0

    # Each step addresses its record afresh: a read of text replaces an entity's data.
    at = lambda do |match|
      ent = client.Export(nil)
      ent.data_set(record.merge(match))
      ent.match_set(match)
      ent
    end

    # The model's digest of what a read must return, independent of file_content.
    sha256 = ->(data) { Digest::SHA256.hexdigest(data) }

    # Offline, a read of content the flow did not write reads what the mock is
    # seeded with, under the record it names, or with no id the first by key.
    seed = lambda do |match, slot|
      mock = client.features.find { |f| f.get_name == "test" }
      sid = match["id"].nil? ? Vs.keysof(Vs.getpath(setup[:data], "existing.export")).first.to_s : match["id"].to_s
      mock.seed_slots({ "export" => { sid =>
        { (slot == "" ? "$body" : slot) => Runner.file_content("bytes", 64, 0) } } })
    end

    # CREATE
    create = (Helpers.to_map(Vs.getprop(Vs.getpath(setup[:data], "new.export"), "export_ref01")) || {}).dup
    create["org_id"] = setup[:idmap]["org01"]
    record = Helpers.to_map(client.Export(nil).create(create, nil).data_get)
    assert !record["id"].nil?
    moved += 0

    # LOAD: slot download get
    seed.call({ "id" => record["id"] }, "download") unless setup[:live]
    got_tf0 = at.call({ "id" => record["id"] }).binary("download").bytes
    assert got_tf0.bytesize > 0
    moved += 1

    puts "file: FileExportFlow moved #{moved} transfer(s), #{offline} left to a live run"
  end

  def test_basic_flow
    setup = export_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["create", "load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "export." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"export.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/exports\"}"
      puts "LIVE STEP {\"id\":\"export.load.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: reads a record only export.create.0 gives\"}"
      skip("Live coverage incomplete: export.create.0 excluded (GET-only live run: needs POST /v1/orgs/{id}/exports); export.load.1 excluded (GET-only live run: reads a record only export.create.0 gives)")
    end

    if setup[:live]
      ["org01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_EXPORT_ENTID")
        end
      end
    end
    client = setup[:client]

    Runner.live_pace if setup[:live]
    # CREATE
    export_ref01_ent = client.Export(nil)
    export_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.export"), "export_ref01"))
    export_ref01_data["org_id"] = setup[:idmap]["org01"]

    export_ref01_data_result = export_ref01_ent.create(export_ref01_data, nil)
    export_ref01_data = Helpers.to_map(export_ref01_data_result.respond_to?(:data_get) ? export_ref01_data_result.data_get : export_ref01_data_result)
    assert !export_ref01_data.nil?
    assert !export_ref01_data["id"].nil?

    Runner.live_pace if setup[:live]
    # LOAD
    export_ref01_match_dt0 = {
      "id" => export_ref01_data["id"],
    }
    export_ref01_data_dt0_loaded = export_ref01_ent.load(export_ref01_match_dt0, nil)
    export_ref01_data_dt0_load_result = Helpers.to_map(export_ref01_data_dt0_loaded.respond_to?(:data_get) ? export_ref01_data_dt0_loaded.data_get : export_ref01_data_dt0_loaded)
    assert !export_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(export_ref01_data_dt0_load_result["id"], export_ref01_data["id"])

  end
end

def export_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "export", "ExportTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["export01", "export02", "export03", "org01", "org02", "org03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_EXPORT_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_EXPORT_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_EXPORT_ENTID"])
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
