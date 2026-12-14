<?php
declare(strict_types=1);

// ActivityLease entity test

require_once __DIR__ . '/../instabox_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class ActivityLeaseEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = InstaboxSDK::test(null, null);
        $ent = $testsdk->ActivityLease(null);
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
            $client->ActivityLease(null)->update(["id" => 1, "machine_id" => 'x'], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_basic_flow(): void
    {
        $setup = activity_lease_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["update"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "activity_lease." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"activity_lease.update.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID}"}' . "\n");
            $this->markTestSkipped('Live coverage incomplete: activity_lease.update.0 excluded (GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID})');
        }

        if (!empty($setup["live"])) {
            foreach (["machine01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via INSTABOX_TEST_ACTIVITY_LEASE_ENTID");
                }
            }
        }
        if (!empty($setup["live"])) {
            Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: " . "the flow updates a activity_lease record it did not create");
        }
        $client = $setup["client"];

        // Bootstrap entity data from existing test data.
        $activity_lease_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.activity_lease")));
        $activity_lease_ref01_data = null;
        if (count($activity_lease_ref01_data_raw) > 0) {
            $activity_lease_ref01_data = Helpers::to_map($activity_lease_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // UPDATE
        $activity_lease_ref01_ent = $client->ActivityLease(null);
        $activity_lease_ref01_data_up0_up = [
            "id" => $activity_lease_ref01_data["id"],
            "machine_id" => $setup["idmap"]["machine_id"],
        ];

        $activity_lease_ref01_markdef_up0_name = "expiresAt";
        $activity_lease_ref01_markdef_up0_value = "Mark01-activity_lease_ref01_" . $setup["now"];
        $activity_lease_ref01_data_up0_up[$activity_lease_ref01_markdef_up0_name] = $activity_lease_ref01_markdef_up0_value;

        $activity_lease_ref01_resdata_up0_result = $activity_lease_ref01_ent->update($activity_lease_ref01_data_up0_up, null);
        $activity_lease_ref01_resdata_up0 = Helpers::to_map(is_object($activity_lease_ref01_resdata_up0_result) && method_exists($activity_lease_ref01_resdata_up0_result, 'data_get') ? $activity_lease_ref01_resdata_up0_result->data_get() : $activity_lease_ref01_resdata_up0_result);
        $this->assertNotNull($activity_lease_ref01_resdata_up0);
        $this->assertTrue(Runner::live_same_id($activity_lease_ref01_resdata_up0["id"] ?? null, $activity_lease_ref01_data_up0_up["id"]));
        $this->assertEquals($activity_lease_ref01_resdata_up0[$activity_lease_ref01_markdef_up0_name], $activity_lease_ref01_markdef_up0_value);

    }
}

function activity_lease_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/activity_lease/ActivityLeaseTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = InstaboxSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["activity_lease01", "activity_lease02", "activity_lease03", "machine01", "machine02", "machine03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("INSTABOX_TEST_ACTIVITY_LEASE_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "INSTABOX_TEST_ACTIVITY_LEASE_ENTID" => $idmap,
        "INSTABOX_TEST_LIVE" => "FALSE",
        "INSTABOX_TEST_EXPLAIN" => "FALSE",
        "INSTABOX_APIKEY" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["INSTABOX_TEST_ACTIVITY_LEASE_ENTID"]);
    if ($idmap_resolved === null) {
        $idmap_resolved = Helpers::to_map($idmap);
    }
    if (!isset($idmap_resolved["machine_id"])) {
        $idmap_resolved["machine_id"] = $idmap_resolved["machine01"];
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
