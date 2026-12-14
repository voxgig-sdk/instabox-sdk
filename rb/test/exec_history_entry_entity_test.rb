# ExecHistoryEntry entity test

require "minitest/autorun"
require "json"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::ExecHistoryEntryEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.ExecHistoryEntry(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.ExecHistoryEntry(nil).list({ "machine_id" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_basic_flow
    setup = exec_history_entry_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["list", "load"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "exec_history_entry." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live]
      ["machine01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID")
        end
      end
    end
    client = setup[:client]
    if setup[:live]
      _live_id = setup[:synthetic_only] ? nil : setup[:idmap]["exec_history_entry01"]
      Runner.live_pace
      Runner.live_existing(setup, LIVE_STRICT, "exec_history_entry", "id", _live_id) do
        client.ExecHistoryEntry(nil).list({"machine_id" => setup[:idmap]["machine01"]}, nil)
      end
    end

    # Bootstrap entity data from existing test data.
    exec_history_entry_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.exec_history_entry")))
    exec_history_entry_ref01_data = nil
    if exec_history_entry_ref01_data_raw.length > 0
      exec_history_entry_ref01_data = Helpers.to_map(exec_history_entry_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    exec_history_entry_ref01_ent = client.ExecHistoryEntry(nil)
    exec_history_entry_ref01_match = {
      "machine_id" => setup[:idmap]["machine01"],
    }

    exec_history_entry_ref01_list_result = exec_history_entry_ref01_ent.list(exec_history_entry_ref01_match, nil)
    assert exec_history_entry_ref01_list_result.is_a?(Array)

    Runner.live_pace if setup[:live]
    # LOAD
    exec_history_entry_ref01_match_dt0 = {
      "id" => exec_history_entry_ref01_data["id"],
    }
    exec_history_entry_ref01_match_dt0["machine_id"] = setup[:idmap]["machine_id"] || setup[:idmap]["machine01"]
    exec_history_entry_ref01_data_dt0_loaded = exec_history_entry_ref01_ent.load(exec_history_entry_ref01_match_dt0, nil)
    exec_history_entry_ref01_data_dt0_load_result = Helpers.to_map(exec_history_entry_ref01_data_dt0_loaded.respond_to?(:data_get) ? exec_history_entry_ref01_data_dt0_loaded.data_get : exec_history_entry_ref01_data_dt0_loaded)
    assert !exec_history_entry_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(exec_history_entry_ref01_data_dt0_load_result["id"], exec_history_entry_ref01_data["id"])

  end
end

def exec_history_entry_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "exec_history_entry", "ExecHistoryEntryTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["exec_history_entry01", "exec_history_entry02", "exec_history_entry03", "machine01", "machine02", "machine03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID"])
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
