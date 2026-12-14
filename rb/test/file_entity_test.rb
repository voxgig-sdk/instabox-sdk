# File entity test

require "minitest/autorun"
require "json"
require "digest"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::FileEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.File(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.File(nil).list({ "machine_id" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_file
    setup = file_basic_setup(nil)
    _live = setup[:live] || false
    [].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "file." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    client = setup[:client]
    record = {}
    moved = 0
    offline = 0

    # Each step addresses its record afresh: a read of text replaces an entity's data.
    at = lambda do |match|
      ent = client.File(nil)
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
      sid = match["id"].nil? ? Vs.keysof(Vs.getpath(setup[:data], "existing.file")).first.to_s : match["id"].to_s
      mock.seed_slots({ "file" => { sid =>
        { (slot == "" ? "$body" : slot) => Runner.file_content("bytes", 64, 0) } } })
    end


    puts "file: FileFileFlow moved #{moved} transfer(s), #{offline} left to a live run"
  end

  def test_basic_flow
    setup = file_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["list"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "file." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live]
      ["snapshot01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_FILE_ENTID")
        end
      end
    end
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    file_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.file")))
    file_ref01_data = nil
    if file_ref01_data_raw.length > 0
      file_ref01_data = Helpers.to_map(file_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    file_ref01_ent = client.File(nil)
    file_ref01_match = {
      "snapshot_id" => setup[:idmap]["snapshot01"],
    }

    file_ref01_list_result = file_ref01_ent.list(file_ref01_match, nil)
    assert file_ref01_list_result.is_a?(Array)

  end
end

def file_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "file", "FileTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["file01", "file02", "file03", "machine01", "machine02", "machine03", "snapshot01", "snapshot02", "snapshot03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_FILE_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_FILE_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_FILE_ENTID"])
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
