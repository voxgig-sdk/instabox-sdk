# Identity entity test

require "minitest/autorun"
require "json"
require_relative "../Instabox_sdk"
require_relative "runner"

class Instabox::IdentityEntityTest < Minitest::Test
  # main.kit.test.live.strict is true (the default is true): a live
  # request that fails, or a live test missing an input it needs,
  # fails the test.
  # An account with no record for a test to read skips it either way.
  LIVE_STRICT = true

  def test_create_instance
    testsdk = InstaboxSDK.test(nil, nil)
    ent = testsdk.Identity(nil)
    assert !ent.nil?
  end

  def test_validate
    cfg = InstaboxConfig.shared_config
    unless cfg["feature"].is_a?(Hash) && cfg["feature"].key?("validate")
      skip("feature not present in this SDK: validate")
    end
    client = InstaboxSDK.test(nil, { "feature" => { "validate" => { "active" => true } } })
    err = assert_raises(StandardError) do
      client.Identity(nil).list({ "org_id" => 1 }, nil)
    end
    assert_equal "validate_failed", err.code
  end

  def test_basic_flow
    setup = identity_basic_setup(nil)
    # Per-op sdk-test-control.json skip.
    _live = setup[:live] || false
    ["list", "update"].each do |_op|
      _should_skip, _reason = Runner.is_control_skipped("entityOp", "identity." + _op, _live ? "live" : "unit")
      if _should_skip
        skip(_reason || "skipped via sdk-test-control.json")
        return
      end
    end
    if setup[:live] && ENV["VOXGIG_GETONLY_GUARD"] == "TRUE"
      puts "LIVE STEP {\"id\":\"identity.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /v1/orgs/{id}/identities/{name}\"}"
    if setup[:live]
      ["org01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_IDENTITY_ENTID")
        end
      end
    end
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    identity_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.identity")))
    identity_ref01_data = nil
    if identity_ref01_data_raw.length > 0
      identity_ref01_data = Helpers.to_map(identity_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    identity_ref01_ent = client.Identity(nil)
    identity_ref01_match = {
      "org_id" => setup[:idmap]["org01"],
    }

    identity_ref01_list_result = identity_ref01_ent.list(identity_ref01_match, nil)
    assert identity_ref01_list_result.is_a?(Array)

      return
    end

    if setup[:live]
      ["org01"].each do |_live_key|
        if setup[:synthetic_only] || setup[:idmap][_live_key].nil?
          Runner.live_miss(LIVE_STRICT, "Live entity test blocked: needs #{_live_key} via INSTABOX_TEST_IDENTITY_ENTID")
        end
      end
    end
    if setup[:live]
      Runner.live_miss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a identity record it did not create")
    end
    client = setup[:client]

    # Bootstrap entity data from existing test data.
    identity_ref01_data_raw = Vs.items(Helpers.to_map(
      Vs.getpath(setup[:data], "existing.identity")))
    identity_ref01_data = nil
    if identity_ref01_data_raw.length > 0
      identity_ref01_data = Helpers.to_map(identity_ref01_data_raw[0][1])
    end

    Runner.live_pace if setup[:live]
    # LIST
    identity_ref01_ent = client.Identity(nil)
    identity_ref01_match = {
      "org_id" => setup[:idmap]["org01"],
    }

    identity_ref01_list_result = identity_ref01_ent.list(identity_ref01_match, nil)
    assert identity_ref01_list_result.is_a?(Array)

    Runner.live_pace if setup[:live]
    # UPDATE
    identity_ref01_data_up0_up = {
      "id" => identity_ref01_data["id"],
      "org_id" => setup[:idmap]["org_id"],
    }

    identity_ref01_markdef_up0_name = "audience"
    identity_ref01_markdef_up0_value = "Mark01-identity_ref01_#{setup[:now]}"
    identity_ref01_data_up0_up[identity_ref01_markdef_up0_name] = identity_ref01_markdef_up0_value

    identity_ref01_resdata_up0_result = identity_ref01_ent.update(identity_ref01_data_up0_up, nil)
    identity_ref01_resdata_up0 = Helpers.to_map(identity_ref01_resdata_up0_result.respond_to?(:data_get) ? identity_ref01_resdata_up0_result.data_get : identity_ref01_resdata_up0_result)
    assert !identity_ref01_resdata_up0.nil?
    assert Runner.live_same_id(identity_ref01_resdata_up0["id"], identity_ref01_data_up0_up["id"])
    assert_equal identity_ref01_resdata_up0[identity_ref01_markdef_up0_name], identity_ref01_markdef_up0_value

  end
end

def identity_basic_setup(extra)
  Runner.load_env_local

  entity_data_file = File.join(__dir__, "..", "..", ".sdk", "test", "entity", "identity", "IdentityTestData.json")
  entity_data_source = File.read(entity_data_file, encoding: "UTF-8")
  entity_data = JSON.parse(entity_data_source)

  options = {}
  options["entity"] = entity_data["existing"]

  client = InstaboxSDK.test(options, extra)

  # Generate idmap via transform.
  idmap = Vs.transform(
    ["identity01", "identity02", "identity03", "org01", "org02", "org03"],
    {
      "`$PACK`" => ["", {
        "`$KEY`" => "`$COPY`",
        "`$VAL`" => ["`$FORMAT`", "upper", "`$COPY`"],
      }],
    }
  )

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  entid_env_raw = ENV["INSTABOX_TEST_IDENTITY_ENTID"]
  idmap_overridden = !entid_env_raw.nil? && entid_env_raw.strip.start_with?("{")

  env = Runner.env_override({
    "INSTABOX_TEST_IDENTITY_ENTID" => idmap,
    "INSTABOX_TEST_LIVE" => "FALSE",
    "INSTABOX_TEST_EXPLAIN" => "FALSE",
    "INSTABOX_APIKEY" => "",
  })

  idmap_resolved = Helpers.to_map(
    env["INSTABOX_TEST_IDENTITY_ENTID"])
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
