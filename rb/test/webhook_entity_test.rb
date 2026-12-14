# Webhook entity test

require "minitest/autorun"
require "json"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::WebhookEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.Webhook(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.Webhook(nil).list({ "org_id" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_create_route
    client = InstaboxSDK.test(nil, nil)
    dflt = InstaboxSDK.test(nil, { "params" => { "org_id" => "route101" } })
    [[client.Webhook({ "org_id" => "route101" }), {}], [client.Webhook(nil), { "org_id" => "route101" }],
     [dflt.Webhook(nil), {}]].each do |ent, data|
      explain = {}
      assert_same ent, ent.create(data, { "explain" => explain })
      url = explain["fetchdef"]["url"].to_s
      { "org_id" => "route101" }.each_value { |val| assert_includes url, val.to_s }
    end
  end

  def test_direct_route
    given = { "org_id" => "route101" }
    fetchdef = InstaboxSDK.test(nil, { "params" => given })
      .prepare({ "path" => "/v1/orgs/{id}/webhooks", "method" => "GET" })
    given.each_value { |val| assert_includes fetchdef["url"], val.to_s }
  end

  def test_basic_flow
    setup = webhook_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["create", "list", "update", "load", "remove"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "webhook." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"webhook.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/webhooks/{webhookId}/rotate\"}"
      puts "LIVE STEP {\"id\":\"webhook.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /v1/orgs/{id}/webhooks/{webhookId}\"}"
      puts "LIVE STEP {\"id\":\"webhook.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/orgs/{id}/webhooks/{webhookId}\"}"
      puts "LIVE STEP {\"id\":\"webhook.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}"
    if setup[:live]
      ["org01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_WEBHOOK_ENTID")
        end
      end
    end
    client = setup[:client]
    if setup[:live]
      _live_id = setup[:synthetic_only] ? nil : setup[:idmap]["webhook01"]
      Runner.live_pace
      Runner.live_existing(setup, LIVE_STRICT, "webhook", "id", _live_id) do
        client.Webhook(nil).list({"org_id" => setup[:idmap]["org01"]}, nil)
      end
    end

    # Bootstrap entity data from existing test data.
    webhook_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.webhook")))
    webhook_ref01_data = nil
    if webhook_ref01_data_raw.length > 0
      webhook_ref01_data = Helpers.to_map(webhook_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    webhook_ref01_ent = client.Webhook(nil)
    webhook_ref01_match = {
      "org_id" => setup[:idmap]["org01"],
    }

    webhook_ref01_list_result = webhook_ref01_ent.list(webhook_ref01_match, nil)
    assert webhook_ref01_list_result.is_a?(Array)

    Runner.live_pace if setup[:live]
    # LOAD
    webhook_ref01_match_dt0 = {
      "id" => webhook_ref01_data["id"],
    }
    webhook_ref01_match_dt0["org_id"] = setup[:idmap]["org_id"] || setup[:idmap]["org01"]
    webhook_ref01_data_dt0_loaded = webhook_ref01_ent.load(webhook_ref01_match_dt0, nil)
    webhook_ref01_data_dt0_load_result = Helpers.to_map(webhook_ref01_data_dt0_loaded.respond_to?(:data_get) ? webhook_ref01_data_dt0_loaded.data_get : webhook_ref01_data_dt0_loaded)
    assert !webhook_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(webhook_ref01_data_dt0_load_result["id"], webhook_ref01_data["id"])

      return
    end

    if setup[:live]
      ["org01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_WEBHOOK_ENTID")
        end
      end
    end
    client = setup[:client]

    Runner.live_pace if setup[:live]
    # CREATE
    webhook_ref01_ent = client.Webhook(nil)
    webhook_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.webhook"), "webhook_ref01"))
    webhook_ref01_data["org_id"] = setup[:idmap]["org01"]

    webhook_ref01_data_result = webhook_ref01_ent.create(webhook_ref01_data, nil)
    webhook_ref01_data = Helpers.to_map(webhook_ref01_data_result.respond_to?(:data_get) ? webhook_ref01_data_result.data_get : webhook_ref01_data_result)
    assert !webhook_ref01_data.nil?
    assert !webhook_ref01_data["id"].nil?

    Runner.live_pace if setup[:live]
    # LIST
    webhook_ref01_match = {
      "org_id" => setup[:idmap]["org01"],
    }

    webhook_ref01_list_result = webhook_ref01_ent.list(webhook_ref01_match, nil)
    assert webhook_ref01_list_result.is_a?(Array)

    found_item = Vs.select(
      Runner.entity_list_to_data(webhook_ref01_list_result),
      { "id" => webhook_ref01_data["id"] })
    assert !Vs.isempty(found_item)

    Runner.live_pace if setup[:live]
    # UPDATE
    webhook_ref01_data_up0_up = {
      "id" => webhook_ref01_data["id"],
      "org_id" => setup[:idmap]["org_id"],
    }

    webhook_ref01_markdef_up0_name = "createdAt"
    webhook_ref01_markdef_up0_value = "Mark01-webhook_ref01_#{setup[:now]}"
    webhook_ref01_data_up0_up[webhook_ref01_markdef_up0_name] = webhook_ref01_markdef_up0_value

    webhook_ref01_resdata_up0_result = webhook_ref01_ent.update(webhook_ref01_data_up0_up, nil)
    webhook_ref01_resdata_up0 = Helpers.to_map(webhook_ref01_resdata_up0_result.respond_to?(:data_get) ? webhook_ref01_resdata_up0_result.data_get : webhook_ref01_resdata_up0_result)
    assert !webhook_ref01_resdata_up0.nil?
    assert Runner.live_same_id(webhook_ref01_resdata_up0["id"], webhook_ref01_data_up0_up["id"])
    assert_equal webhook_ref01_resdata_up0[webhook_ref01_markdef_up0_name], webhook_ref01_markdef_up0_value

    Runner.live_pace if setup[:live]
    # LOAD
    webhook_ref01_match_dt0 = {
      "id" => webhook_ref01_data["id"],
    }
    webhook_ref01_match_dt0["org_id"] = setup[:idmap]["org_id"] || setup[:idmap]["org01"]
    webhook_ref01_data_dt0_loaded = webhook_ref01_ent.load(webhook_ref01_match_dt0, nil)
    webhook_ref01_data_dt0_load_result = Helpers.to_map(webhook_ref01_data_dt0_loaded.respond_to?(:data_get) ? webhook_ref01_data_dt0_loaded.data_get : webhook_ref01_data_dt0_loaded)
    assert !webhook_ref01_data_dt0_load_result.nil?
    assert Runner.live_same_id(webhook_ref01_data_dt0_load_result["id"], webhook_ref01_data["id"])

    Runner.live_pace if setup[:live]
    # REMOVE
    webhook_ref01_match_rm0 = {
      "id" => webhook_ref01_data["id"],
    }
    webhook_ref01_match_rm0["org_id"] = setup[:idmap]["org_id"] || setup[:idmap]["org01"]
    webhook_ref01_ent.remove(webhook_ref01_match_rm0, nil)

    Runner.live_pace if setup[:live]
    # LIST
    webhook_ref01_match_rt0 = {
      "org_id" => setup[:idmap]["org01"],
    }

    webhook_ref01_list_rt0_result = webhook_ref01_ent.list(webhook_ref01_match_rt0, nil)
    assert webhook_ref01_list_rt0_result.is_a?(Array)

    not_found_item = Vs.select(
      Runner.entity_list_to_data(webhook_ref01_list_rt0_result),
      { "id" => webhook_ref01_data["id"] })
    assert Vs.isempty(not_found_item)

  end
end

def webhook_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "webhook", "WebhookTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["webhook01", "webhook02", "webhook03", "org01", "org02", "org03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_WEBHOOK_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_WEBHOOK_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_WEBHOOK_ENTID"])
  if idmap_resolved.nil?
    idmap_resolved = Helpers.to_map(idmap)
  end
  if idmap_resolved["org_id"].nil?
    idmap_resolved["org_id"] = idmap_resolved["org01"]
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
