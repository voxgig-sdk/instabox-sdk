<?php
declare(strict_types=1);

// Snapshot entity test

require_once __DIR__ . '/../instabox_sdk.php';
require_once __DIR__ . '/Runner.php';

use PHPUnit\Framework\TestCase;
use Voxgig\Struct\Struct as Vs;

class SnapshotEntityTestFailHook extends InstaboxBaseFeature
{
    public int $unexpected = 0;

    public function __construct()
    {
        parent::__construct();
        $this->name = 'failhook';
    }

    public function init(InstaboxContext $ctx, array $options): void
    {
    }

    public function PreSpec(InstaboxContext $ctx): void
    {
        throw new \RuntimeException('snapshot hook failed');
    }

    public function PreUnexpected(InstaboxContext $ctx): void
    {
        $this->unexpected++;
    }
}

class SnapshotEntityTest extends TestCase
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const LIVE_STRICT = true;

    public function test_create_instance(): void
    {
        $testsdk = InstaboxSDK::test(null, null);
        $ent = $testsdk->Snapshot(null);
        $this->assertNotNull($ent);
    }

    // The entity stream(action, ...) method runs the op pipeline
    // and yields result items. With the streaming feature active it yields the
    // feature's incremental output; otherwise it falls back to the materialised
    // list so stream always yields.
    public function test_stream(): void
    {
        $seed = [
            "entity" => [
                "snapshot" => [
                    "s1" => ["id" => "s1"],
                    "s2" => ["id" => "s2"],
                    "s3" => ["id" => "s3"],
                ],
            ],
        ];

        // Fallback: streaming inactive -> yields the materialised list items.
        $base = InstaboxSDK::test($seed, null);
        $seen = iterator_to_array($base->Snapshot(null)->stream("list", null, null), false);
        $this->assertCount(3, $seen);

        // Inbound: streaming active -> yields each item from the feature.
        $cfg = InstaboxConfig::shared_config();
        if (isset($cfg["feature"]) && is_array($cfg["feature"]) && isset($cfg["feature"]["streaming"])) {
            $sdk = InstaboxSDK::test($seed, ["feature" => ["streaming" => ["active" => true]]]);
            $got = [];
            foreach ($sdk->Snapshot(null)->stream("list", null, null) as $item) {
                if (is_array($item) && array_is_list($item)) {
                    foreach ($item as $sub) {
                        $got[] = $sub;
                    }
                } else {
                    $got[] = $item;
                }
            }
            $this->assertCount(3, $got);
        }
    }

    public function test_stream_error(): void
    {
        $offline = ["net" => ["offline" => true]];
        $streamerr = null;
        try {
            iterator_to_array(InstaboxSDK::test($offline, null)->Snapshot(null)
                ->stream("list", null, null), false);
        } catch (\Throwable $e) {
            $streamerr = $e;
        }
        $this->assertNotNull($streamerr, 'the stream should raise the transport failure');
        $this->assertStringContainsString('offline', $streamerr->getMessage());

        iterator_to_array(InstaboxSDK::test($offline, null)->Snapshot(null)
            ->stream("list", null, ["ctrl" => ["throw" => false]]), false);

        $cfg = InstaboxConfig::shared_config();
        if (isset($cfg["feature"]["rbac"])) {
            $denied = InstaboxSDK::test(null, ["feature" => ["rbac" => ["active" => true, "deny" => true]]]);
            $denyerr = null;
            try {
                iterator_to_array($denied->Snapshot(null)->stream("list", null, null), false);
            } catch (\Throwable $e) {
                $denyerr = $e;
            }
            $this->assertSame('rbac_denied', $denyerr->sdk_code ?? null);
        }
    }

    public function test_stream_ctrl(): void
    {
        $ctrl = ["explain" => []];
        iterator_to_array(InstaboxSDK::test(null, null)->Snapshot(null)
            ->stream("list", null, ["ctrl" => $ctrl]), false);
        $this->assertSame(["explain"], array_keys($ctrl));
    }

    public function test_unexpected(): void
    {
        $hook = new SnapshotEntityTestFailHook();
        $client = new InstaboxSDK(["feature" => ["test" => ["active" => true]], "extend" => [$hook]]);

        $err = null;
        try {
            $client->Snapshot(null)->list(null, null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertNotNull($err, 'the throwing hook should fail the operation');
        $this->assertStringContainsString('hook failed', $err->getMessage());
        $this->assertGreaterThan(0, $hook->unexpected, 'PreUnexpected did not fire');

        $fired = $hook->unexpected;
        $this->assertNull($client->Snapshot(null)->list(null, ["throw" => false]));
        $this->assertGreaterThan($fired, $hook->unexpected, 'PreUnexpected did not fire');
    }

    public function test_cost_commits_a_throwing_transport(): void
    {
        $cfg = InstaboxConfig::shared_config();
        if (!isset($cfg["feature"]["cost"])) {
            $this->markTestSkipped('feature not present in this SDK: cost');
        }
        $client = new InstaboxSDK([
            "test" => ["active" => true],
            "feature" => ["cost" => ["active" => true, "unit" => 1]],
            "utility" => ["fetcher" => function ($ctx, $url, $fetchdef) {
                throw new \RuntimeException('snapshot transport failed');
            }],
        ]);

        $err = null;
        try {
            $client->Snapshot(null)->list(null, null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertInstanceOf(InstaboxError::class, $err);
        $this->assertStringContainsString('transport failed', $err->getMessage());

        $client->Snapshot(null)->list(null, ["throw" => false]);
        $this->assertSame(2, $client->_cost["total"]["calls"]);
        $this->assertSame(2, $client->_cost["total"]["attempts"]);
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
            $client->Snapshot(null)->list(["createdAt" => 1], null);
        } catch (\Throwable $e) {
            $err = $e;
        }
        $this->assertSame('validate_failed', $err->sdk_code ?? null);
    }

    public function test_validate_bare_list(): void
    {
        $cfg = InstaboxConfig::shared_config();
        if (!isset($cfg["feature"]["validate"])) {
            $this->markTestSkipped('feature not present in this SDK: validate');
        }
        $client = InstaboxSDK::test(null, ["feature" => ["validate" => ["active" => true]]]);
        $this->assertIsArray($client->Snapshot(null)->list(null, null));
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
        foreach ([[$client->Snapshot(["machine_id" => 'route101']), []], [$client->Snapshot(null), ["machine_id" => 'route101']],
            [$dflt->Snapshot(null), []]] as [$ent, $data]) {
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
            ->prepare(["path" => '/v1/machines/{id}/snapshots', "method" => "GET"]);
        foreach ($given as $val) {
            $this->assertStringContainsString((string) $val, $fetchdef["url"]);
        }
    }

    public function test_basic_flow(): void
    {
        $setup = snapshot_basic_setup(null);
        // Per-op sdk-test-control.json skip.
        $_live = !empty($setup["live"]);
        foreach (["create", "list", "load", "remove"] as $_op) {
            [$_shouldSkip, $_reason] = Runner::is_control_skipped("entityOp", "snapshot." . $_op, $_live ? "live" : "unit");
            if ($_shouldSkip) {
                $this->markTestSkipped($_reason ?? "skipped via sdk-test-control.json");
                return;
            }
        }
        if (!empty($setup["live"]) && getenv('VOXGIG_GETONLY_GUARD') === "TRUE") {
            fwrite(STDOUT, 'LIVE STEP {"id":"snapshot.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /v1/machines/{id}/snapshots"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"snapshot.remove.3","state":"excluded","attempted":false,"reason":"GET-only live run: needs DELETE /v1/snapshots/{id}"}' . "\n");
            fwrite(STDOUT, 'LIVE STEP {"id":"snapshot.list.4","state":"excluded","attempted":false,"reason":"GET-only live run: checks a removal this run does not make"}' . "\n");
        $client = $setup["client"];
        if (!empty($setup["live"])) {
            $_liveId = empty($setup["synthetic_only"]) ? ($setup["idmap"]["snapshot01"] ?? null) : null;
            Runner::live_pace();
            Runner::live_existing($setup, self::LIVE_STRICT, "snapshot",
                fn() => $client->Snapshot(null)->list([], null), "id", $_liveId);
        }

        // Bootstrap entity data from existing test data.
        $snapshot_ref01_data_raw = Vs::items(Helpers::to_map(
            Vs::getpath($setup["data"], "existing.snapshot")));
        $snapshot_ref01_data = null;
        if (count($snapshot_ref01_data_raw) > 0) {
            $snapshot_ref01_data = Helpers::to_map($snapshot_ref01_data_raw[0][1]);
        }

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $snapshot_ref01_ent = $client->Snapshot(null);
        $snapshot_ref01_match = [];

        $snapshot_ref01_list_result = $snapshot_ref01_ent->list($snapshot_ref01_match, null);
        $this->assertIsArray($snapshot_ref01_list_result);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $snapshot_ref01_match_dt0 = [
            "id" => $snapshot_ref01_data["id"],
        ];
        $snapshot_ref01_data_dt0_loaded = $snapshot_ref01_ent->load($snapshot_ref01_match_dt0, null);
        $snapshot_ref01_data_dt0_load_result = Helpers::to_map(is_object($snapshot_ref01_data_dt0_loaded) && method_exists($snapshot_ref01_data_dt0_loaded, 'data_get') ? $snapshot_ref01_data_dt0_loaded->data_get() : $snapshot_ref01_data_dt0_loaded);
        $this->assertNotNull($snapshot_ref01_data_dt0_load_result);
        $this->assertTrue(Runner::live_same_id($snapshot_ref01_data_dt0_load_result["id"] ?? null, $snapshot_ref01_data["id"]));

            return;
        }

        if (!empty($setup["live"])) {
            foreach (["machine01"] as $_liveKey) {
                if (!empty($setup["synthetic_only"]) || null === ($setup["idmap"][$_liveKey] ?? null)) {
                    Runner::live_miss(self::LIVE_STRICT, "Live entity test blocked: needs " . $_liveKey . " via INSTABOX_TEST_SNAPSHOT_ENTID");
                }
            }
        }
        $client = $setup["client"];

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // CREATE
        $snapshot_ref01_ent = $client->Snapshot(null);
        $snapshot_ref01_data = Helpers::to_map(Vs::getprop(
            Vs::getpath($setup["data"], "new.snapshot"), "snapshot_ref01"));
        $snapshot_ref01_data["machine_id"] = $setup["idmap"]["machine01"];

        $snapshot_ref01_data_result = $snapshot_ref01_ent->create($snapshot_ref01_data, null);
        $snapshot_ref01_data = Helpers::to_map(is_object($snapshot_ref01_data_result) && method_exists($snapshot_ref01_data_result, 'data_get') ? $snapshot_ref01_data_result->data_get() : $snapshot_ref01_data_result);
        $this->assertNotNull($snapshot_ref01_data);
        $this->assertNotNull($snapshot_ref01_data["id"]);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $snapshot_ref01_match = [];

        $snapshot_ref01_list_result = $snapshot_ref01_ent->list($snapshot_ref01_match, null);
        $this->assertIsArray($snapshot_ref01_list_result);

        $found_item = sdk_select(
            Runner::entity_list_to_data($snapshot_ref01_list_result),
            ["id" => $snapshot_ref01_data["id"]]);
        $this->assertNotEmpty($found_item);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LOAD
        $snapshot_ref01_match_dt0 = [
            "id" => $snapshot_ref01_data["id"],
        ];
        $snapshot_ref01_data_dt0_loaded = $snapshot_ref01_ent->load($snapshot_ref01_match_dt0, null);
        $snapshot_ref01_data_dt0_load_result = Helpers::to_map(is_object($snapshot_ref01_data_dt0_loaded) && method_exists($snapshot_ref01_data_dt0_loaded, 'data_get') ? $snapshot_ref01_data_dt0_loaded->data_get() : $snapshot_ref01_data_dt0_loaded);
        $this->assertNotNull($snapshot_ref01_data_dt0_load_result);
        $this->assertTrue(Runner::live_same_id($snapshot_ref01_data_dt0_load_result["id"] ?? null, $snapshot_ref01_data["id"]));

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // REMOVE
        $snapshot_ref01_match_rm0 = [
            "id" => $snapshot_ref01_data["id"],
        ];
        $snapshot_ref01_ent->remove($snapshot_ref01_match_rm0, null);

        if (!empty($setup["live"])) {
            Runner::live_pace();
        }
        // LIST
        $snapshot_ref01_match_rt0 = [];

        $snapshot_ref01_list_rt0_result = $snapshot_ref01_ent->list($snapshot_ref01_match_rt0, null);
        $this->assertIsArray($snapshot_ref01_list_rt0_result);

        $not_found_item = sdk_select(
            Runner::entity_list_to_data($snapshot_ref01_list_rt0_result),
            ["id" => $snapshot_ref01_data["id"]]);
        $this->assertEmpty($not_found_item);

    }
}

function snapshot_basic_setup($extra)
{
    Runner::load_env_local();

    $entity_data_file = __DIR__ . '/../../.sdk/test/entity/snapshot/SnapshotTestData.json';
    $entity_data_source = file_get_contents($entity_data_file);
    $entity_data = json_decode($entity_data_source, true);

    $options = [];
    $options["entity"] = $entity_data["existing"];

    $client = InstaboxSDK::test($options, $extra);

    // Generate idmap.
    $idmap = [];
    foreach (["snapshot01", "snapshot02", "snapshot03", "machine01", "machine02", "machine03"] as $k) {
        $idmap[$k] = strtoupper($k);
    }

    // Whether *_ENTID supplied the idmap, read before env_override consumes
    // it: without it, the ids a live flow binds are the fixture's synthetic ones.
    $entid_env_raw = getenv("INSTABOX_TEST_SNAPSHOT_ENTID");
    $idmap_overridden = $entid_env_raw !== false && str_starts_with(trim($entid_env_raw), "{");

    $env = Runner::env_override([
        "INSTABOX_TEST_SNAPSHOT_ENTID" => $idmap,
        "INSTABOX_TEST_LIVE" => "FALSE",
        "INSTABOX_TEST_EXPLAIN" => "FALSE",
        "INSTABOX_APIKEY" => "",
    ]);

    $idmap_resolved = Helpers::to_map(
        $env["INSTABOX_TEST_SNAPSHOT_ENTID"]);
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
