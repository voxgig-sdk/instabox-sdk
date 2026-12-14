<?php
declare(strict_types=1);

// MachineSecret entity test

require_once __DIR__ . '/../instabox_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class MachineSecretEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = InstaboxSDK::test(null, null);
        $ent = $testsdk->MachineSecret(null);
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
            $client->MachineSecret(null)->load(["machine_id" => 1], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_create_route(): void
    {
        // explain is copied into the call, so the record is read off its context.
        $watcher = new class () extends InstaboxBaseFeature {
            public ?InstaboxContext $last = null;

            public function __construct()
            {
                parent::__construct();
                $this->name = 'watcher';
            }

            public function PrePoint(InstaboxContext $ctx): void
            {
                $this->last = $ctx;
            }
        };
        $opts = ["feature" => ["test" => ["active" => true]], "extend" => [$watcher]];
        $client = new InstaboxSDK($opts);
        $dflt = new InstaboxSDK(array_merge($opts, ["params" => ["machine_id" => 'route101']]));
        foreach ([[$client->MachineSecret(["machine_id" => 'route101']), []], [$client->MachineSecret(null), ["machine_id" => 'route101']],
            [$dflt->MachineSecret(null), []]] as [$ent, $data]) {
            $this->assertSame($ent, $ent->create($data, ["explain" => ["on" => true]]));
            $url = (string) ($watcher->last?->ctrl->explain["fetchdef"]["url"] ?? "");
            foreach (["machine_id" => 'route101'] as $val) {
                $this->assertStringContainsString((string) $val, $url);
            }
        }
    }

    public function test_direct_route(): void
    {
        $given = ["machine_id" => 'route101'];
        $fetchdef = InstaboxSDK::test(null, ["params" => $given])
            ->prepare(["path" => '/v1/machines/{id}/secrets', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = machine_secret_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create", "update", "load"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "machine_secret." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"machine_secret.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /v1/machines/{id}/secrets"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"machine_secret.update.1","state":"excluded","attempted":false,"reason":"GET-only live run: needs PATCH /v1/machines/{id}/secrets"}' . "\n");
        $client = $setup["client"];

        // Bootstrap entity data from existing test data.
        $machine_secret_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.machine_secret")));
        $machine_secret_ref01_data = null;
        if (count($machine_secret_ref01_data_raw) > 0) {
            $machine_secret_ref01_data = Helpers::to_map($machine_secret_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $machine_secret_ref01_ent = $client->MachineSecret(null);
        $machine_secret_ref01_match_dt0 = [];
        $machine_secret_ref01_data_dt0_loaded = $machine_secret_ref01_ent->load($machine_secret_ref01_match_dt0, null);
        $this->assertNotNull($machine_secret_ref01_data_dt0_loaded);

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["machine01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via INSTABOX_TEST_MACHINE_SECRET_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $machine_secret_ref01_ent = $client->MachineSecret(null);
        $machine_secret_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.machine_secret"), "machine_secret_ref01"));
        $machine_secret_ref01_data["machine_id"] = $setup["idmap"]["machine01"];

        $machine_secret_ref01_data_result = $machine_secret_ref01_ent->create($machine_secret_ref01_data, null);
        $machine_secret_ref01_data = Helpers::to_map(is_object($machine_secret_ref01_data_result) && method_exists($machine_secret_ref01_data_result, 'data_get') ? $machine_secret_ref01_data_result->data_get() : $machine_secret_ref01_data_result);
        $this->assertNotNull($machine_secret_ref01_data);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // UPDATE
        $machine_secret_ref01_data_up0_up = [
        ];

        $machine_secret_ref01_resdata_up0_result = $machine_secret_ref01_ent->update($machine_secret_ref01_data_up0_up, null);
        $machine_secret_ref01_resdata_up0 = Helpers::to_map(is_object($machine_secret_ref01_resdata_up0_result) && method_exists($machine_secret_ref01_resdata_up0_result, 'data_get') ? $machine_secret_ref01_resdata_up0_result->data_get() : $machine_secret_ref01_resdata_up0_result);
        $this->assertNotNull($machine_secret_ref01_resdata_up0);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $machine_secret_ref01_match_dt0 = [];
        $machine_secret_ref01_data_dt0_loaded = $machine_secret_ref01_ent->load($machine_secret_ref01_match_dt0, null);
        $this->assertNotNull($machine_secret_ref01_data_dt0_loaded);

    }
}

function machine_secret_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/machine_secret/MachineSecretTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = InstaboxSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["machine_secret01", "machine_secret02", "machine_secret03", "machine01", "machine02", "machine03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("INSTABOX_TEST_MACHINE_SECRET_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "INSTABOX_TEST_MACHINE_SECRET_ENTID" => $idmap,
        "INSTABOX_TEST_LIVE" => "FALSE",
        "INSTABOX_TEST_EXPLAIN" => "FALSE",
        "INSTABOX_APIKEY" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["INSTABOX_TEST_MACHINE_SECRET_ENTID"]);
    if ($idmap_resolved === null) {
        $idmap_resolved = Helpers::to_map($idmap);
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
