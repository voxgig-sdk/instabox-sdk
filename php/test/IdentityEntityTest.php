<?php
declare(strict_types=1);

// Identity entity test

require_once __DIR__ . '/../instabox_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class IdentityEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = InstaboxSDK::test(null, null);
        $ent = $testsdk->Identity(null);
        $this->assertNotNull($ent);
    }

    public function test_validate(): void
    {
        $cfg = InstaboxConfig::shared_config();
        if (!isset($cfg["feature"]["validate"])) {
            $this->markTestSkipped('feature not present in this SDK: validate');
        }
        $client = InstaboxSDK::test(null, ["feature" => ["validate" => ["active" => true]]]);
        $err = null;
        try {
            $client->Identity(null)->list(["org_id" => 1], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_basic_flow(): void
    {
        $setup = identity_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["list", "update"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "identity." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"identity.update.1","state":"excluded","attempted":false,"reason":"GET-only live run: needs PUT /v1/orgs/{id}/identities/{name}"}' . "\n");
        if (!empty($setup["live"])) {
            foreach (["org01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via INSTABOX_TEST_IDENTITY_ENTID");
                }
            }
        }
        $client = $setup["client"];

        // Bootstrap entity data from existing test data.
        $identity_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.identity")));
        $identity_ref01_data = null;
        if (count($identity_ref01_data_raw) > 0) {
            $identity_ref01_data = Helpers::to_map($identity_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $identity_ref01_ent = $client->Identity(null);
        $identity_ref01_match = [
            "org_id" => $setup["idmap"]["org01"],
        ];

        $identity_ref01_list_result = $identity_ref01_ent->list($identity_ref01_match, null);
        $this->assertIsArray($identity_ref01_list_result);

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["org01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via INSTABOX_TEST_IDENTITY_ENTID");
                }
            }
        }
        if (!empty($setup["live"])) {
            Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: " . "the flow updates a identity record it did not create");
        }
        $client = $setup["client"];

        // Bootstrap entity data from existing test data.
        $identity_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.identity")));
        $identity_ref01_data = null;
        if (count($identity_ref01_data_raw) > 0) {
            $identity_ref01_data = Helpers::to_map($identity_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $identity_ref01_ent = $client->Identity(null);
        $identity_ref01_match = [
            "org_id" => $setup["idmap"]["org01"],
        ];

        $identity_ref01_list_result = $identity_ref01_ent->list($identity_ref01_match, null);
        $this->assertIsArray($identity_ref01_list_result);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // UPDATE
        $identity_ref01_data_up0_up = [
            "id" => $identity_ref01_data["id"],
            "org_id" => $setup["idmap"]["org_id"],
        ];

        $identity_ref01_markdef_up0_name = "audience";
        $identity_ref01_markdef_up0_value = "Mark01-identity_ref01_" . $setup["now"];
        $identity_ref01_data_up0_up[$identity_ref01_markdef_up0_name] = $identity_ref01_markdef_up0_value;

        $identity_ref01_resdata_up0_result = $identity_ref01_ent->update($identity_ref01_data_up0_up, null);
        $identity_ref01_resdata_up0 = Helpers::to_map(is_object($identity_ref01_resdata_up0_result) && method_exists($identity_ref01_resdata_up0_result, 'data_get') ? $identity_ref01_resdata_up0_result->data_get() : $identity_ref01_resdata_up0_result);
        $this->assertNotNull($identity_ref01_resdata_up0);
        $this->assertTrue(Runner::live_same_id($identity_ref01_resdata_up0["id"] ?? null, $identity_ref01_data_up0_up["id"]));
        $this->assertEquals($identity_ref01_resdata_up0[$identity_ref01_markdef_up0_name], $identity_ref01_markdef_up0_value);

    }
}

function identity_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/identity/IdentityTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = InstaboxSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["identity01", "identity02", "identity03", "org01", "org02", "org03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("INSTABOX_TEST_IDENTITY_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "INSTABOX_TEST_IDENTITY_ENTID" => $idmap,
        "INSTABOX_TEST_LIVE" => "FALSE",
        "INSTABOX_TEST_EXPLAIN" => "FALSE",
        "INSTABOX_APIKEY" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["INSTABOX_TEST_IDENTITY_ENTID"]);
    if ($idmap_resolved === null) {
        $idmap_resolved = Helpers::to_map($idmap);
    }
    if (!isset($idmap_resolved["org_id"])) {
        $idmap_resolved["org_id"] = $idmap_resolved["org01"];
    }

    if ($env["INSTABOX_TEST_LIVE"] === "TRUE") {
        $merged_opts = Vs::merge([
            // FIRST, so the generated fields below win: sdk-test-control.json's
            // test.client.options adds to the live client, it does not redirect it.
            Runner::live_client_options(),
            [
                "apikey" => $env["INSTABOX_APIKEY"],
            ],
            // ismap, not a plain "?? []" default: an empty PHP array is a
            // LIST, and a non-map later entry REPLACES the accumulated map in
            // merge - so the no-extras call discarded live_client_options()
            // and the apikey/server map above it.
            Vs::ismap($extra) ? $extra : new \stdClass(),
        ]);
        // "?? []" because merge legitimately answers with a stdClass when every
        // contributing entry is an EMPTY map - an SDK with no apikey and no
        // server variables generates an empty middle entry, so that is the
        // common case, not the edge one. to_map returns null for a non-array by
        // design, and the constructor takes a non-nullable array, so without the
        // fallback every such SDK died on "must be of type array, null given"
        // the moment live mode was switched on. Offline mode never reaches this
        // branch, which is why the offline suite stayed green.
        $client = new InstaboxSDK(Helpers::to_map($merged_opts) ?? []);
    }

    $live = $env["INSTABOX_TEST_LIVE"] === "TRUE";
    return [
        "client" => $client,
        "data" => $entity_data,
        "idmap" => $idmap_resolved,
        "env" => $env,
        "explain" => $env["INSTABOX_TEST_EXPLAIN"] === "TRUE",
        "live" => $live,
        "synthetic_only" => $live && !$idmap_overridden,
        "now" => (int)(microtime(true) * 1000),
    ];
}
