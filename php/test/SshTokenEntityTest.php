<?php
declare(strict_types=1);

// SshToken entity test

require_once __DIR__ . '/../instabox_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class SshTokenEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = InstaboxSDK::test(null, null);
        $ent = $testsdk->SshToken(null);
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
            $client->SshToken(null)->list(["machine_id" => 1], null);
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
        foreach ([[$client->SshToken(["machine_id" => 'route101']), []], [$client->SshToken(null), ["machine_id" => 'route101']],
            [$dflt->SshToken(null), []]] as [$ent, $data]) {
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
            ->prepare(["path" => '/v1/machines/{id}/ssh-tokens', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = ssh_token_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create", "list", "remove"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "ssh_token." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"ssh_token.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /v1/machines/{id}/ssh-tokens"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"ssh_token.remove.2","state":"excluded","attempted":false,"reason":"GET-only live run: needs DELETE /v1/machines/{id}/ssh-tokens/{tokenID}"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"ssh_token.list.3","state":"excluded","attempted":false,"reason":"GET-only live run: checks a removal this run does not make"}' . "\n");
        if (!empty($setup["live"])) {
            foreach (["machine01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via INSTABOX_TEST_SSH_TOKEN_ENTID");
                }
            }
        }
        $client = $setup["client"];

        // Bootstrap entity data from existing test data.
        $ssh_token_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.ssh_token")));
        $ssh_token_ref01_data = null;
        if (count($ssh_token_ref01_data_raw) > 0) {
            $ssh_token_ref01_data = Helpers::to_map($ssh_token_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $ssh_token_ref01_ent = $client->SshToken(null);
        $ssh_token_ref01_match = [
            "machine_id" => $setup["idmap"]["machine01"],
        ];

        $ssh_token_ref01_list_result = $ssh_token_ref01_ent->list($ssh_token_ref01_match, null);
        $this->assertIsArray($ssh_token_ref01_list_result);

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["machine01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via INSTABOX_TEST_SSH_TOKEN_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $ssh_token_ref01_ent = $client->SshToken(null);
        $ssh_token_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.ssh_token"), "ssh_token_ref01"));
        $ssh_token_ref01_data["machine_id"] = $setup["idmap"]["machine01"];

        $ssh_token_ref01_data_result = $ssh_token_ref01_ent->create($ssh_token_ref01_data, null);
        $ssh_token_ref01_data = Helpers::to_map(is_object($ssh_token_ref01_data_result) && method_exists($ssh_token_ref01_data_result, 'data_get') ? $ssh_token_ref01_data_result->data_get() : $ssh_token_ref01_data_result);
        $this->assertNotNull($ssh_token_ref01_data);
        $this->assertNotNull($ssh_token_ref01_data["id"]);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $ssh_token_ref01_match = [
            "machine_id" => $setup["idmap"]["machine01"],
        ];

        $ssh_token_ref01_list_result = $ssh_token_ref01_ent->list($ssh_token_ref01_match, null);
        $this->assertIsArray($ssh_token_ref01_list_result);

        $found_item = sdk_select(
            Runner::entity_list_to_data($ssh_token_ref01_list_result),
            ["id" => $ssh_token_ref01_data["id"]]);
        $this->assertNotEmpty($found_item);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // REMOVE
        $ssh_token_ref01_match_rm0 = [
            "id" => $ssh_token_ref01_data["id"],
        ];
        $ssh_token_ref01_match_rm0["machine_id"] = $setup["idmap"]["machine_id"] ?? $setup["idmap"]["machine01"] ?? null;
        $ssh_token_ref01_ent->remove($ssh_token_ref01_match_rm0, null);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $ssh_token_ref01_match_rt0 = [
            "machine_id" => $setup["idmap"]["machine01"],
        ];

        $ssh_token_ref01_list_rt0_result = $ssh_token_ref01_ent->list($ssh_token_ref01_match_rt0, null);
        $this->assertIsArray($ssh_token_ref01_list_rt0_result);

        $not_found_item = sdk_select(
            Runner::entity_list_to_data($ssh_token_ref01_list_rt0_result),
            ["id" => $ssh_token_ref01_data["id"]]);
        $this->assertEmpty($not_found_item);

    }
}

function ssh_token_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/ssh_token/SshTokenTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = InstaboxSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["ssh_token01", "ssh_token02", "ssh_token03", "machine01", "machine02", "machine03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("INSTABOX_TEST_SSH_TOKEN_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "INSTABOX_TEST_SSH_TOKEN_ENTID" => $idmap,
        "INSTABOX_TEST_LIVE" => "FALSE",
        "INSTABOX_TEST_EXPLAIN" => "FALSE",
        "INSTABOX_APIKEY" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["INSTABOX_TEST_SSH_TOKEN_ENTID"]);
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
