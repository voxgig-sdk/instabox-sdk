# Invite entity test

require "minitest/autorun"
require "json"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::InviteEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.Invite(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.Invite(nil).list({ "org_id" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_create_route
    client = InstaboxSDK.test(nil, nil)
    dflt = InstaboxSDK.test(nil, { "params" => { "org_id" => "route101" } })
    [[client.Invite({ "org_id" => "route101" }), {}], [client.Invite(nil), { "org_id" => "route101" }],
     [dflt.Invite(nil), {}]].each do |ent, data|
      explain = {}
      assert_same ent, ent.create(data, { "explain" => explain })
      url = explain["fetchdef"]["url"].to_s
      { "org_id" => "route101" }.each_value { |val| assert_includes url, val.to_s }
    end
  end

  def test_direct_route
    given = { "org_id" => "route101" }
    fetchdef = InstaboxSDK.test(nil, { "params" => given })
      .prepare({ "path" => "/v1/orgs/{id}/invites", "method" => "GET" })
    given.each_value { |val| assert_includes fetchdef["url"], val.to_s }
  end

  def test_basic_flow
    setup = invite_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["create", "list", "remove"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "invite." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"invite.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/invites/{inviteId}/resend\"}"
      puts "LIVE STEP {\"id\":\"invite.remove.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/orgs/{id}/invites/{inviteId}\"}"
      puts "LIVE STEP {\"id\":\"invite.list.3\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}"
    if setup[:live]
      ["org01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_INVITE_ENTID")
        end
      end
    end
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    invite_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.invite")))
    invite_ref01_data = nil
    if invite_ref01_data_raw.length > 0
      invite_ref01_data = Helpers.to_map(invite_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    invite_ref01_ent = client.Invite(nil)
    invite_ref01_match = {
      "org_id" => setup[:idmap]["org01"],
    }

    invite_ref01_list_result = invite_ref01_ent.list(invite_ref01_match, nil)
    assert invite_ref01_list_result.is_a?(Array)

      return
    end

    if setup[:live]
      ["org01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_INVITE_ENTID")
        end
      end
    end
    client = setup[:client]

    Runner.live_pace if setup[:live]
    # CREATE
    invite_ref01_ent = client.Invite(nil)
    invite_ref01_data = Helpers.to_map(Vs.getprop(
      Vs.getpath(setup[:data], "new.invite"), "invite_ref01"))
    invite_ref01_data["org_id"] = setup[:idmap]["org01"]

    invite_ref01_data_result = invite_ref01_ent.create(invite_ref01_data, nil)
    invite_ref01_data = Helpers.to_map(invite_ref01_data_result.respond_to?(:data_get) ? invite_ref01_data_result.data_get : invite_ref01_data_result)
    assert !invite_ref01_data.nil?
    assert !invite_ref01_data["id"].nil?

    Runner.live_pace if setup[:live]
    # LIST
    invite_ref01_match = {
      "org_id" => setup[:idmap]["org01"],
    }

    invite_ref01_list_result = invite_ref01_ent.list(invite_ref01_match, nil)
    assert invite_ref01_list_result.is_a?(Array)

    found_item = Vs.select(
      Runner.entity_list_to_data(invite_ref01_list_result),
      { "id" => invite_ref01_data["id"] })
    assert !Vs.isempty(found_item)

    Runner.live_pace if setup[:live]
    # REMOVE
    invite_ref01_match_rm0 = {
      "id" => invite_ref01_data["id"],
    }
    invite_ref01_match_rm0["org_id"] = setup[:idmap]["org_id"] || setup[:idmap]["org01"]
    invite_ref01_ent.remove(invite_ref01_match_rm0, nil)

    Runner.live_pace if setup[:live]
    # LIST
    invite_ref01_match_rt0 = {
      "org_id" => setup[:idmap]["org01"],
    }

    invite_ref01_list_rt0_result = invite_ref01_ent.list(invite_ref01_match_rt0, nil)
    assert invite_ref01_list_rt0_result.is_a?(Array)

    not_found_item = Vs.select(
      Runner.entity_list_to_data(invite_ref01_list_rt0_result),
      { "id" => invite_ref01_data["id"] })
    assert Vs.isempty(not_found_item)

  end
end

def invite_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "invite", "InviteTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["invite01", "invite02", "invite03", "org01", "org02", "org03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_INVITE_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_INVITE_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_INVITE_ENTID"])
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
