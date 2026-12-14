<?php
declare(strict_types=1);

// SecretImport entity test

require_once __DIR__ . '/../instabox_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class SecretImportEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = InstaboxSDK::test(null, null);
        $ent = $testsdk->SecretImport(null);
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
            $client->SecretImport(null)->create(["org_id" => 1, "delivery" => 'x', "values" => 'x'], null);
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
        $dflt = new InstaboxSDK(array_merge($opts, ["params" => ["org_id" => 'route101']]));
        foreach ([[$client->SecretImport(["org_id" => 'route101']), []], [$client->SecretImport(null), ["org_id" => 'route101']],
            [$dflt->SecretImport(null), []]] as [$ent, $data]) {
            $this->assertSame($ent, $ent->create($data, ["explain" => ["on" => true]]));
            $url = (string) ($watcher->last?->ctrl->explain["fetchdef"]["url"] ?? "");
            foreach (["org_id" => 'route101'] as $val) {
                $this->assertStringContainsString((string) $val, $url);
            }
        }
    }

    public function test_direct_route(): void
    {
        $given = ["org_id" => 'route101'];
        $fetchdef = InstaboxSDK::test(null, ["params" => $given])
            ->prepare(["path" => '/v1/orgs/{id}/secrets/import', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = secret_import_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "secret_import." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"secret_import.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /v1/orgs/{id}/secrets/import"}' . "\n");
            $this->markTestSkipped('Live coverage incomplete: secret_import.create.0 excluded (GET-only live run: needs POST /v1/orgs/{id}/secrets/import)');
        }

        if (!empty($setup["live"])) {
            foreach (["org01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via INSTABOX_TEST_SECRET_IMPORT_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $secret_import_ref01_ent = $client->SecretImport(null);
        $secret_import_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.secret_import"), "secret_import_ref01"));
        $secret_import_ref01_data["org_id"] = $setup["idmap"]["org01"];

        $secret_import_ref01_data_result = $secret_import_ref01_ent->create($secret_import_ref01_data, null);
        $secret_import_ref01_data = Helpers::to_map(is_object($secret_import_ref01_data_result) && method_exists($secret_import_ref01_data_result, 'data_get') ? $secret_import_ref01_data_result->data_get() : $secret_import_ref01_data_result);
        $this->assertNotNull($secret_import_ref01_data);

    }
}

function secret_import_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/secret_import/SecretImportTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = InstaboxSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["secret_import01", "secret_import02", "secret_import03", "org01", "org02", "org03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("INSTABOX_TEST_SECRET_IMPORT_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "INSTABOX_TEST_SECRET_IMPORT_ENTID" => $idmap,
        "INSTABOX_TEST_LIVE" => "FALSE",
        "INSTABOX_TEST_EXPLAIN" => "FALSE",
        "INSTABOX_APIKEY" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["INSTABOX_TEST_SECRET_IMPORT_ENTID"]);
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
