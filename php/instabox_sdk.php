<?php
declare(strict_types=1);

// Instabox SDK

require_once __DIR__ . '/utility/struct/Struct.php';
require_once __DIR__ . '/core/UtilityType.php';
require_once __DIR__ . '/core/Spec.php';
require_once __DIR__ . '/core/Helpers.php';

// Load utility registration
require_once __DIR__ . '/utility/Register.php';
require_once __DIR__ . '/utility/Binary.php';

// Load config and features
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/feature/BaseFeature.php';
require_once __DIR__ . '/features.php';

use Voxgig\Struct\Struct;

// Features record diagnostic state on the client as dynamic properties
// (_retry, _cache, _metrics, ...); allow them explicitly (PHP 8.2+
// deprecates implicit dynamic properties).
#[\AllowDynamicProperties]
class InstaboxSDK implements \JsonSerializable
{
    public string $mode;
    public array $features;
    public ?array $options;

    private $_utility;

    // The active binary feature, set by its init; null without it.
    public mixed $_binary = null;
    private ?InstaboxBinaryMaker $_binaryMaker = null;
    private $_rootctx;

    public function __construct(array $options = [])
    {
        $this->mode = "live";
        $this->features = [];
        $this->options = null;

        $utility = new InstaboxUtility();
        $this->_utility = $utility;

        $config = InstaboxConfig::shared_config();

        $this->_rootctx = ($utility->make_context)([
            "client" => $this,
            "utility" => $utility,
            "config" => $config,
            "options" => $options ?? [],
            "shared" => [],
        ], null);

        $this->options = ($utility->make_options)($this->_rootctx);

        if (Struct::getpath($this->options, "feature.test.active") === true) {
            $this->mode = "test";
        }

        $this->_rootctx->options = $this->options;

        // Feature INSTANCES supplied at construction (the station adopt
        // path) are read from the RAW construction options - extend is
        // consumed exactly once, here; make_options strips it from the
        // processed map so options_map() stays clean data.
        $extend_val = is_array($options["extend"] ?? null) ? $options["extend"] : [];

        // Add features in the resolved order (make_options puts an explicit
        // list order first, else defaults to test-first). Ordering matters: the
        // `test` feature installs the base mock transport and the features
        // whose model declares `transport: 'wrap'` wrap whatever is
        // current, so `test` must be added before them to sit at the base.
        $feature_opts = InstaboxHelpers::to_map(Struct::getprop($this->options, "feature"));
        $placed = [];
        if ($feature_opts) {
            $featureorder = Struct::getpath($this->options, "__derived__.featureorder");
            if (is_array($featureorder)) {
                foreach ($featureorder as $fname) {
                    $fopts = InstaboxHelpers::to_map($feature_opts[$fname] ?? null);
                    if ($fopts && isset($fopts["active"]) && $fopts["active"] === true) {
                        // An active name with no generated feature class is
                        // legal when an extend-supplied instance carries that
                        // name (station's adopt path): the instance takes the
                        // slot the order gives its name.
                        if (!InstaboxFeatures::has_feature($fname)) {
                            foreach ($extend_val as $ef) {
                                if (is_object($ef) && method_exists($ef, 'get_name')
                                    && $fname === $ef->get_name()) {
                                    $placed[] = $ef;
                                    ($utility->feature_add)($this->_rootctx, $ef);
                                    continue 2;
                                }
                            }
                        }
                        ($utility->feature_add)($this->_rootctx, InstaboxFeatures::make_feature($fname));
                    }
                }
            }
        }

        // An extend feature is active by its option, else by its own flag.
        foreach ($extend_val as $f) {
            if (!is_object($f) || !method_exists($f, 'get_name') || in_array($f, $placed, true)) {
                continue;
            }
            $fopts = InstaboxHelpers::to_map($feature_opts[$f->get_name()] ?? null);
            $fa = $fopts ? ($fopts["active"] ?? null) : null;
            $own = method_exists($f, 'get_active') ? $f->get_active() : ($f->active ?? null);
            if (true === $fa || (null === $fa && true === $own)) {
                ($utility->feature_add)($this->_rootctx, $f);
            }
        }

        // A signer wraps the base transport wherever it sits in the order: it
        // inits after the last base feature and before every wrapping one.
        $role = fn ($f) => method_exists($f, 'get_name')
            ? Struct::getpath($config, ['feature', $f->get_name(), 'transport']) : null;
        $signers = array_values(array_filter($this->features, fn ($f) => 'sign' === $role($f)));
        $rest = array_values(array_filter($this->features, fn ($f) => 'sign' !== $role($f)));
        $at = 0;
        foreach ($rest as $i => $f) {
            if ('base' === $role($f)) {
                $at = $i + 1;
            }
        }
        array_splice($rest, $at, 0, $signers);
        foreach ($rest as $f) {
            ($utility->feature_init)($this->_rootctx, $f);
        }

        ($utility->feature_hook)($this->_rootctx, "PostConstruct");
    }

    public function options_map(): array
    {
        $out = Struct::clone($this->options);
        return is_array($out) ? $out : [];
    }

    // The options hold the credential, so the default print and json form
    // name the client and nothing more; options_map() is the way to read
    // them back.
    public function jsonSerialize(): array
    {
        return ['name' => 'Instabox'];
    }

    public function __debugInfo(): array
    {
        return $this->jsonSerialize();
    }

    public function get_utility()
    {
        return InstaboxUtility::copy($this->_utility);
    }

    public function get_root_ctx()
    {
        return $this->_rootctx;
    }

    // Builds the file sources a binary field or a raw body takes.
    public function binary(): InstaboxBinaryMaker
    {
        return $this->_binaryMaker ??= new InstaboxBinaryMaker($this);
    }

    public function prepare(array $fetchargs = []): mixed
    {
        $utility = $this->_utility;
        $fetchargs = $fetchargs ?? [];

        $ctrl = InstaboxHelpers::to_map(Struct::getprop($fetchargs, "ctrl")) ?? [];

        $ctx = ($utility->make_context)([
            "opname" => "prepare",
            "ctrl" => $ctrl,
        ], $this->_rootctx);

        $opts = $this->options;
        $path = Struct::getprop($fetchargs, "path") ?? "";
        $path = is_string($path) ? $path : "";
        $method_val = Struct::getprop($fetchargs, "method") ?? "GET";
        $method_val = strtoupper(is_string($method_val) && '' !== $method_val ? $method_val : "GET");
        $allow_method = Struct::getpath($opts, "allow.method");
        if (!InstaboxPrepareMethod::allowed($allow_method, $method_val)) {
            return ($utility->make_error)($ctx, $ctx->make_error("spec_method_allow",
                "Method \"" . $method_val . "\" not allowed by SDK option allow.method value: \"" .
                (is_string($allow_method) ? $allow_method : "") . "\""));
        }
        $params = InstaboxParam::directParams($ctx, $path,
            InstaboxHelpers::to_map(Struct::getprop($fetchargs, "params")));
        $query = InstaboxHelpers::to_map(Struct::getprop($fetchargs, "query")) ?? [];
        $headers = ($utility->prepare_headers)($ctx);

        $base = Struct::getprop($opts, "base") ?? "";
        $base = is_string($base) ? $base : "";
        $prefix = Struct::getprop($opts, "prefix") ?? "";
        $prefix = is_string($prefix) ? $prefix : "";
        $suffix = Struct::getprop($opts, "suffix") ?? "";
        $suffix = is_string($suffix) ? $suffix : "";

        $ctx->spec = new InstaboxSpec([
            "base" => $base, "prefix" => $prefix, "suffix" => $suffix,
            "path" => $path, "method" => $method_val,
            "params" => $params, "query" => $query, "headers" => $headers,
            "body" => Struct::getprop($fetchargs, "body"),
            "step" => "start",
        ]);

        // Merge user-provided headers.
        $uh = Struct::getprop($fetchargs, "headers");
        if (is_array($uh)) {
            foreach ($uh as $k => $v) {
                $ctx->spec->headers[$k] = $v;
            }
        }

        // A raw request has no point to declare its response type, so it asks
        // for the JSON it reads: an API that negotiates on Accept otherwise
        // answers in its own default format. A caller's own accept wins.
        $has_accept = false;
        foreach (array_keys($ctx->spec->headers) as $k) {
            if (strtolower((string)$k) === 'accept') {
                $has_accept = true;
                break;
            }
        }
        if (!$has_accept) {
            $ctx->spec->headers['accept'] = 'application/json';
        }

        [$_, $err] = ($utility->prepare_auth)($ctx);
        if ($err) {
            return ($utility->make_error)($ctx, $err);
        }

        [$fetchdef, $fd_err] = ($utility->make_fetch_def)($ctx);
        if ($fd_err) {
            return ($utility->make_error)($ctx, $fd_err);
        }
        return $fetchdef;
    }

    // Raw endpoint access is operator-controllable, like every entity op.
    // Blocking it means denying BOTH the 'direct' and 'graphql' tokens,
    // since either one reaches the same endpoint.
    public function direct(array $fetchargs = []): mixed
    {
        if (!$this->op_allowed("direct")) {
            return $this->op_denied("direct");
        }

        return $this->raw_request($fetchargs);
    }

    // Is this raw-access op permitted by the SDK's allow.op option?
    private function op_allowed(string $op): bool
    {
        return InstaboxPrepareMethod::allowed(Struct::getpath($this->options, "allow.op"), $op);
    }

    private function op_denied(string $op): array
    {
        $allow_op = Struct::getpath($this->options, "allow.op");
        return [
            "ok" => false,
            "err" => new InstaboxError($op . "_allow",
                "InstaboxSDK: " . $op . ": operation not allowed by" .
                " SDK option allow.op value: \"" . (string)$allow_op . "\""),
        ];
    }

    // Ungated request path shared by direct and graphql, each of which
    // checks its own allow.op token first. Private, rather than a flag on
    // fetchargs: a caller-supplied marker would let anyone opt straight back
    // out of the gate by passing it.
    private function raw_request(array $fetchargs = []): mixed
    {
        $utility = $this->_utility;

        // direct() is the raw-HTTP escape hatch: it never throws, it returns
        // an {ok, err, ...} dict. prepare() now raises on error, so catch it
        // and surface the failure through the dict instead.
        try {
            $fetchdef = $this->prepare($fetchargs);
        } catch (\Throwable $err) {
            return ["ok" => false, "err" => $err];
        }

        $fetchargs = $fetchargs ?? [];
        $ctrl = InstaboxHelpers::to_map(Struct::getprop($fetchargs, "ctrl")) ?? [];

        $ctx = ($utility->make_context)([
            "opname" => "direct",
            "ctrl" => $ctrl,
        ], $this->_rootctx);

        $url = $fetchdef["url"] ?? "";
        [$fetched, $fetch_err] = ($utility->fetcher)($ctx, $url, $fetchdef);

        if ($fetch_err) {
            return ["ok" => false, "err" => ($utility->clean)($ctx, $fetch_err)];
        }

        if ($fetched === null) {
            return [
                "ok" => false,
                "err" => $ctx->make_error("direct_no_response", "response: undefined"),
            ];
        }

        if (is_array($fetched)) {
            $status = InstaboxHelpers::to_int(Struct::getprop($fetched, "status"));
            $headers = Struct::getprop($fetched, "headers") ?? [];

            // No-body responses (204, 304) and explicit zero content-length
            // must skip JSON parsing — calling json() on an empty body errors.
            $content_length = is_array($headers) ? ($headers["content-length"] ?? null) : null;
            $no_body = $status === 204 || $status === 304 || (string)$content_length === "0";

            $json_data = null;
            $body_err = null;
            if (!$no_body) {
                $jf = Struct::getprop($fetched, "json");
                if (is_callable($jf)) {
                    try {
                        $json_data = $jf();
                    } catch (\Throwable $e) {
                        // Non-JSON body — leave data null but keep status/ok.
                        $json_data = null;
                    }
                }
                if (true === Struct::getprop($fetched, "unreadable")) {
                    $failed = ($status >= 200 && $status < 300) ? null : $ctx->make_error(
                        "request_status",
                        "request: {$status}: " . (string)Struct::getprop($fetched, "statusText"));
                    $sent = $fetchdef["headers"] ?? [];
                    if (InstaboxFetcher::usesDefault($ctx)) {
                        $sent = InstaboxFetcher::sentHeaders($sent);
                    }
                    $body_err = InstaboxResultBody::unreadable($ctx, $status, $headers,
                        Struct::getprop($fetched, "body"), $sent, $failed);
                }
            }

            $out = [
                "ok" => null === $body_err && $status >= 200 && $status < 300,
                "status" => $status,
                "headers" => Struct::getprop($fetched, "headers"),
                "data" => $json_data,
            ];
            // Bytes are not text: decoding them would invent characters.
            $text = $no_body ? "" : Struct::getprop($fetched, "body");
            if (is_string($text) && !InstaboxMedia::isBinaryResponse(null,
                InstaboxMedia::headerValue($headers, "content-type"))) {
                $out["text"] = $text;
            }
            if (null !== $body_err) {
                $out["err"] = ($utility->clean)($ctx, $body_err);
            }
            return $out;
        }

        return [
            "ok" => false,
            "err" => $ctx->make_error("direct_invalid", "invalid response type"),
        ];
    }

    // Raw GraphQL access: the pressure valve that makes the generated
    // surface's deliberate omissions (per-call selection sets, typed filter
    // builders, batching, subscriptions) livable — the whole schema stays
    // reachable.
    //
    // Thin wrapper over the same prepare/fetch path direct uses, with the
    // one thing raw direct cannot do for GraphQL: a GraphQL failure rides
    // HTTP 200 as a top-level `errors` array, so status alone would report
    // a failed query as ok.
    //
    // NOTE: like direct, this bypasses the feature pipeline: no feature
    // hook runs on this path.
    public function graphql(string $query, ?array $variables = null, ?array $ctrl = null): mixed
    {
        if (!$this->op_allowed("graphql")) {
            return $this->op_denied("graphql");
        }

        $res = $this->raw_request([
            "method" => "POST",
            "headers" => ["content-type" => "application/json"],
            "body" => ["query" => $query, "variables" => $variables ?? []],
            "ctrl" => $ctrl ?? [],
        ]);

        if (!is_array($res)) {
            return $res;
        }

        // Errors are read BEFORE any status check: a GraphQL parse or
        // validation failure comes back as HTTP 400 carrying the standard
        // { errors: [...] } body, and the raw path represents a non-2xx as
        // ok:false with no err — so returning early on status would discard
        // the server's own diagnostics, which are the only useful part of
        // that response.
        $errors = Struct::getpath($res, "data.errors");

        if (is_array($errors) && 0 < count($errors)) {
            $first = is_array($errors[0]) ? $errors[0] : [];
            $msg = $first["message"] ?? "";
            if (!is_string($msg) || "" === $msg) {
                $msg = "graphql error";
            }
            $res["ok"] = false;
            $res["err"] = new InstaboxError("graphql_error",
                "InstaboxSDK: graphql: " . $msg);
            $res["graphql"] = $errors;
        }

        return $res;
    }


    private $_activity_lease = null;

    // Canonical facade: $client->ActivityLease()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->activity_lease()
    // resolves here too.
    public function ActivityLease($data = null)
    {
        require_once __DIR__ . '/entity/activity_lease_entity.php';
        if ($data === null) {
            if ($this->_activity_lease === null) {
                $this->_activity_lease = new ActivityLeaseEntity($this, null);
            }
            return $this->_activity_lease;
        }
        return new ActivityLeaseEntity($this, $data);
    }


    private $_app = null;

    // Canonical facade: $client->App()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->app()
    // resolves here too.
    public function App($data = null)
    {
        require_once __DIR__ . '/entity/app_entity.php';
        if ($data === null) {
            if ($this->_app === null) {
                $this->_app = new AppEntity($this, null);
            }
            return $this->_app;
        }
        return new AppEntity($this, $data);
    }


    private $_app_template = null;

    // Canonical facade: $client->AppTemplate()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->app_template()
    // resolves here too.
    public function AppTemplate($data = null)
    {
        require_once __DIR__ . '/entity/app_template_entity.php';
        if ($data === null) {
            if ($this->_app_template === null) {
                $this->_app_template = new AppTemplateEntity($this, null);
            }
            return $this->_app_template;
        }
        return new AppTemplateEntity($this, $data);
    }


    private $_delivery = null;

    // Canonical facade: $client->Delivery()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->delivery()
    // resolves here too.
    public function Delivery($data = null)
    {
        require_once __DIR__ . '/entity/delivery_entity.php';
        if ($data === null) {
            if ($this->_delivery === null) {
                $this->_delivery = new DeliveryEntity($this, null);
            }
            return $this->_delivery;
        }
        return new DeliveryEntity($this, $data);
    }


    private $_exec_history_entry = null;

    // Canonical facade: $client->ExecHistoryEntry()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->exec_history_entry()
    // resolves here too.
    public function ExecHistoryEntry($data = null)
    {
        require_once __DIR__ . '/entity/exec_history_entry_entity.php';
        if ($data === null) {
            if ($this->_exec_history_entry === null) {
                $this->_exec_history_entry = new ExecHistoryEntryEntity($this, null);
            }
            return $this->_exec_history_entry;
        }
        return new ExecHistoryEntryEntity($this, $data);
    }


    private $_export = null;

    // Canonical facade: $client->Export()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->export()
    // resolves here too.
    public function Export($data = null)
    {
        require_once __DIR__ . '/entity/export_entity.php';
        if ($data === null) {
            if ($this->_export === null) {
                $this->_export = new ExportEntity($this, null);
            }
            return $this->_export;
        }
        return new ExportEntity($this, $data);
    }


    private $_export_source = null;

    // Canonical facade: $client->ExportSource()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->export_source()
    // resolves here too.
    public function ExportSource($data = null)
    {
        require_once __DIR__ . '/entity/export_source_entity.php';
        if ($data === null) {
            if ($this->_export_source === null) {
                $this->_export_source = new ExportSourceEntity($this, null);
            }
            return $this->_export_source;
        }
        return new ExportSourceEntity($this, $data);
    }


    private $_feedback_report = null;

    // Canonical facade: $client->FeedbackReport()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->feedback_report()
    // resolves here too.
    public function FeedbackReport($data = null)
    {
        require_once __DIR__ . '/entity/feedback_report_entity.php';
        if ($data === null) {
            if ($this->_feedback_report === null) {
                $this->_feedback_report = new FeedbackReportEntity($this, null);
            }
            return $this->_feedback_report;
        }
        return new FeedbackReportEntity($this, $data);
    }


    private $_file = null;

    // Canonical facade: $client->File()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->file()
    // resolves here too.
    public function File($data = null)
    {
        require_once __DIR__ . '/entity/file_entity.php';
        if ($data === null) {
            if ($this->_file === null) {
                $this->_file = new FileEntity($this, null);
            }
            return $this->_file;
        }
        return new FileEntity($this, $data);
    }


    private $_github_job = null;

    // Canonical facade: $client->GithubJob()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->github_job()
    // resolves here too.
    public function GithubJob($data = null)
    {
        require_once __DIR__ . '/entity/github_job_entity.php';
        if ($data === null) {
            if ($this->_github_job === null) {
                $this->_github_job = new GithubJobEntity($this, null);
            }
            return $this->_github_job;
        }
        return new GithubJobEntity($this, $data);
    }


    private $_github_job_stat = null;

    // Canonical facade: $client->GithubJobStat()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->github_job_stat()
    // resolves here too.
    public function GithubJobStat($data = null)
    {
        require_once __DIR__ . '/entity/github_job_stat_entity.php';
        if ($data === null) {
            if ($this->_github_job_stat === null) {
                $this->_github_job_stat = new GithubJobStatEntity($this, null);
            }
            return $this->_github_job_stat;
        }
        return new GithubJobStatEntity($this, $data);
    }


    private $_gpu_queue = null;

    // Canonical facade: $client->GpuQueue()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->gpu_queue()
    // resolves here too.
    public function GpuQueue($data = null)
    {
        require_once __DIR__ . '/entity/gpu_queue_entity.php';
        if ($data === null) {
            if ($this->_gpu_queue === null) {
                $this->_gpu_queue = new GpuQueueEntity($this, null);
            }
            return $this->_gpu_queue;
        }
        return new GpuQueueEntity($this, $data);
    }


    private $_identity = null;

    // Canonical facade: $client->Identity()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->identity()
    // resolves here too.
    public function Identity($data = null)
    {
        require_once __DIR__ . '/entity/identity_entity.php';
        if ($data === null) {
            if ($this->_identity === null) {
                $this->_identity = new IdentityEntity($this, null);
            }
            return $this->_identity;
        }
        return new IdentityEntity($this, $data);
    }


    private $_invite = null;

    // Canonical facade: $client->Invite()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->invite()
    // resolves here too.
    public function Invite($data = null)
    {
        require_once __DIR__ . '/entity/invite_entity.php';
        if ($data === null) {
            if ($this->_invite === null) {
                $this->_invite = new InviteEntity($this, null);
            }
            return $this->_invite;
        }
        return new InviteEntity($this, $data);
    }


    private $_invite_code = null;

    // Canonical facade: $client->InviteCode()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->invite_code()
    // resolves here too.
    public function InviteCode($data = null)
    {
        require_once __DIR__ . '/entity/invite_code_entity.php';
        if ($data === null) {
            if ($this->_invite_code === null) {
                $this->_invite_code = new InviteCodeEntity($this, null);
            }
            return $this->_invite_code;
        }
        return new InviteCodeEntity($this, $data);
    }


    private $_mac_queue = null;

    // Canonical facade: $client->MacQueue()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->mac_queue()
    // resolves here too.
    public function MacQueue($data = null)
    {
        require_once __DIR__ . '/entity/mac_queue_entity.php';
        if ($data === null) {
            if ($this->_mac_queue === null) {
                $this->_mac_queue = new MacQueueEntity($this, null);
            }
            return $this->_mac_queue;
        }
        return new MacQueueEntity($this, $data);
    }


    private $_machine = null;

    // Canonical facade: $client->Machine()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->machine()
    // resolves here too.
    public function Machine($data = null)
    {
        require_once __DIR__ . '/entity/machine_entity.php';
        if ($data === null) {
            if ($this->_machine === null) {
                $this->_machine = new MachineEntity($this, null);
            }
            return $this->_machine;
        }
        return new MachineEntity($this, $data);
    }


    private $_machine_identity = null;

    // Canonical facade: $client->MachineIdentity()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->machine_identity()
    // resolves here too.
    public function MachineIdentity($data = null)
    {
        require_once __DIR__ . '/entity/machine_identity_entity.php';
        if ($data === null) {
            if ($this->_machine_identity === null) {
                $this->_machine_identity = new MachineIdentityEntity($this, null);
            }
            return $this->_machine_identity;
        }
        return new MachineIdentityEntity($this, $data);
    }


    private $_machine_log = null;

    // Canonical facade: $client->MachineLog()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->machine_log()
    // resolves here too.
    public function MachineLog($data = null)
    {
        require_once __DIR__ . '/entity/machine_log_entity.php';
        if ($data === null) {
            if ($this->_machine_log === null) {
                $this->_machine_log = new MachineLogEntity($this, null);
            }
            return $this->_machine_log;
        }
        return new MachineLogEntity($this, $data);
    }


    private $_machine_metric = null;

    // Canonical facade: $client->MachineMetric()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->machine_metric()
    // resolves here too.
    public function MachineMetric($data = null)
    {
        require_once __DIR__ . '/entity/machine_metric_entity.php';
        if ($data === null) {
            if ($this->_machine_metric === null) {
                $this->_machine_metric = new MachineMetricEntity($this, null);
            }
            return $this->_machine_metric;
        }
        return new MachineMetricEntity($this, $data);
    }


    private $_machine_secret = null;

    // Canonical facade: $client->MachineSecret()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->machine_secret()
    // resolves here too.
    public function MachineSecret($data = null)
    {
        require_once __DIR__ . '/entity/machine_secret_entity.php';
        if ($data === null) {
            if ($this->_machine_secret === null) {
                $this->_machine_secret = new MachineSecretEntity($this, null);
            }
            return $this->_machine_secret;
        }
        return new MachineSecretEntity($this, $data);
    }


    private $_machine_vault = null;

    // Canonical facade: $client->MachineVault()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->machine_vault()
    // resolves here too.
    public function MachineVault($data = null)
    {
        require_once __DIR__ . '/entity/machine_vault_entity.php';
        if ($data === null) {
            if ($this->_machine_vault === null) {
                $this->_machine_vault = new MachineVaultEntity($this, null);
            }
            return $this->_machine_vault;
        }
        return new MachineVaultEntity($this, $data);
    }


    private $_me = null;

    // Canonical facade: $client->Me()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->me()
    // resolves here too.
    public function Me($data = null)
    {
        require_once __DIR__ . '/entity/me_entity.php';
        if ($data === null) {
            if ($this->_me === null) {
                $this->_me = new MeEntity($this, null);
            }
            return $this->_me;
        }
        return new MeEntity($this, $data);
    }


    private $_member = null;

    // Canonical facade: $client->Member()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->member()
    // resolves here too.
    public function Member($data = null)
    {
        require_once __DIR__ . '/entity/member_entity.php';
        if ($data === null) {
            if ($this->_member === null) {
                $this->_member = new MemberEntity($this, null);
            }
            return $this->_member;
        }
        return new MemberEntity($this, $data);
    }


    private $_oom_claim = null;

    // Canonical facade: $client->OomClaim()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->oom_claim()
    // resolves here too.
    public function OomClaim($data = null)
    {
        require_once __DIR__ . '/entity/oom_claim_entity.php';
        if ($data === null) {
            if ($this->_oom_claim === null) {
                $this->_oom_claim = new OomClaimEntity($this, null);
            }
            return $this->_oom_claim;
        }
        return new OomClaimEntity($this, $data);
    }


    private $_operation = null;

    // Canonical facade: $client->Operation()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->operation()
    // resolves here too.
    public function Operation($data = null)
    {
        require_once __DIR__ . '/entity/operation_entity.php';
        if ($data === null) {
            if ($this->_operation === null) {
                $this->_operation = new OperationEntity($this, null);
            }
            return $this->_operation;
        }
        return new OperationEntity($this, $data);
    }


    private $_org = null;

    // Canonical facade: $client->Org()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->org()
    // resolves here too.
    public function Org($data = null)
    {
        require_once __DIR__ . '/entity/org_entity.php';
        if ($data === null) {
            if ($this->_org === null) {
                $this->_org = new OrgEntity($this, null);
            }
            return $this->_org;
        }
        return new OrgEntity($this, $data);
    }


    private $_port = null;

    // Canonical facade: $client->Port()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->port()
    // resolves here too.
    public function Port($data = null)
    {
        require_once __DIR__ . '/entity/port_entity.php';
        if ($data === null) {
            if ($this->_port === null) {
                $this->_port = new PortEntity($this, null);
            }
            return $this->_port;
        }
        return new PortEntity($this, $data);
    }


    private $_process = null;

    // Canonical facade: $client->Process()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->process()
    // resolves here too.
    public function Process($data = null)
    {
        require_once __DIR__ . '/entity/process_entity.php';
        if ($data === null) {
            if ($this->_process === null) {
                $this->_process = new ProcessEntity($this, null);
            }
            return $this->_process;
        }
        return new ProcessEntity($this, $data);
    }


    private $_secret = null;

    // Canonical facade: $client->Secret()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->secret()
    // resolves here too.
    public function Secret($data = null)
    {
        require_once __DIR__ . '/entity/secret_entity.php';
        if ($data === null) {
            if ($this->_secret === null) {
                $this->_secret = new SecretEntity($this, null);
            }
            return $this->_secret;
        }
        return new SecretEntity($this, $data);
    }


    private $_secret_import = null;

    // Canonical facade: $client->SecretImport()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->secret_import()
    // resolves here too.
    public function SecretImport($data = null)
    {
        require_once __DIR__ . '/entity/secret_import_entity.php';
        if ($data === null) {
            if ($this->_secret_import === null) {
                $this->_secret_import = new SecretImportEntity($this, null);
            }
            return $this->_secret_import;
        }
        return new SecretImportEntity($this, $data);
    }


    private $_snapshot = null;

    // Canonical facade: $client->Snapshot()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->snapshot()
    // resolves here too.
    public function Snapshot($data = null)
    {
        require_once __DIR__ . '/entity/snapshot_entity.php';
        if ($data === null) {
            if ($this->_snapshot === null) {
                $this->_snapshot = new SnapshotEntity($this, null);
            }
            return $this->_snapshot;
        }
        return new SnapshotEntity($this, $data);
    }


    private $_ssh_token = null;

    // Canonical facade: $client->SshToken()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->ssh_token()
    // resolves here too.
    public function SshToken($data = null)
    {
        require_once __DIR__ . '/entity/ssh_token_entity.php';
        if ($data === null) {
            if ($this->_ssh_token === null) {
                $this->_ssh_token = new SshTokenEntity($this, null);
            }
            return $this->_ssh_token;
        }
        return new SshTokenEntity($this, $data);
    }


    private $_template = null;

    // Canonical facade: $client->Template()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->template()
    // resolves here too.
    public function Template($data = null)
    {
        require_once __DIR__ . '/entity/template_entity.php';
        if ($data === null) {
            if ($this->_template === null) {
                $this->_template = new TemplateEntity($this, null);
            }
            return $this->_template;
        }
        return new TemplateEntity($this, $data);
    }


    private $_upload_url = null;

    // Canonical facade: $client->UploadUrl()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->upload_url()
    // resolves here too.
    public function UploadUrl($data = null)
    {
        require_once __DIR__ . '/entity/upload_url_entity.php';
        if ($data === null) {
            if ($this->_upload_url === null) {
                $this->_upload_url = new UploadUrlEntity($this, null);
            }
            return $this->_upload_url;
        }
        return new UploadUrlEntity($this, $data);
    }


    private $_usage = null;

    // Canonical facade: $client->Usage()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->usage()
    // resolves here too.
    public function Usage($data = null)
    {
        require_once __DIR__ . '/entity/usage_entity.php';
        if ($data === null) {
            if ($this->_usage === null) {
                $this->_usage = new UsageEntity($this, null);
            }
            return $this->_usage;
        }
        return new UsageEntity($this, $data);
    }


    private $_usage_machine = null;

    // Canonical facade: $client->UsageMachine()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->usage_machine()
    // resolves here too.
    public function UsageMachine($data = null)
    {
        require_once __DIR__ . '/entity/usage_machine_entity.php';
        if ($data === null) {
            if ($this->_usage_machine === null) {
                $this->_usage_machine = new UsageMachineEntity($this, null);
            }
            return $this->_usage_machine;
        }
        return new UsageMachineEntity($this, $data);
    }


    private $_webhook = null;

    // Canonical facade: $client->Webhook()->list() / ->load(["id" => ...]).
    // PHP method names are case-insensitive, so lowercase $client->webhook()
    // resolves here too.
    public function Webhook($data = null)
    {
        require_once __DIR__ . '/entity/webhook_entity.php';
        if ($data === null) {
            if ($this->_webhook === null) {
                $this->_webhook = new WebhookEntity($this, null);
            }
            return $this->_webhook;
        }
        return new WebhookEntity($this, $data);
    }



    public static function test(?array $testopts = null, ?array $sdkopts = null): self
    {
        $sdkopts = $sdkopts ?? [];
        $sdkopts = Struct::clone($sdkopts);
        $sdkopts = is_array($sdkopts) ? $sdkopts : [];

        $testopts = $testopts ?? [];
        $testopts = Struct::clone($testopts);
        $testopts = is_array($testopts) ? $testopts : [];
        $testopts["active"] = true;

        if (!isset($sdkopts["feature"])) {
            $sdkopts["feature"] = [];
        }
        $sdkopts["feature"]["test"] = $testopts;

        $sdk = new InstaboxSDK($sdkopts);
        $sdk->mode = "test";
        return $sdk;
    }
}
