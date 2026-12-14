// InstaboxSDK client (generated — mirrors the go/rust Main fragment).

const std = @import("std");
const vs = @import("voxgig-struct");
const h = @import("helpers.zig");
const errmod = @import("error.zig");
const types = @import("types.zig");
const ctxmod = @import("context.zig");
const utility_mod = @import("utility.zig");
const spec_mod = @import("spec.zig");
const config = @import("config.zig");
const binary = @import("binary.zig");

const Value = h.Value;
const E = errmod.E;
const Context = ctxmod.Context;
const CtxSpec = ctxmod.CtxSpec;
const Utility = utility_mod.Utility;
const Feature = types.Feature;
const OpResult = types.OpResult;
const Spec = spec_mod.Spec;

// A client, or the error that refused its options: an error union carries no
// payload, so the error travels here, as an operation's does in OpResult.
pub const NewResult = union(enum) {
    ok: *InstaboxSDK,
    err: *errmod.InstaboxError,
};

pub const InstaboxSDK = struct {
    mode: []const u8 = "live",
    options: Value = .{ .null = {} },
    // NOT named `utility`, and NOT a name `zigVarName` can produce.
    //
    // Entity accessors are generated as methods on this same struct
    // (MainEntity_zig), so an API with an entity called `utility` collided
    // twice: Zig rejects a local binding that shadows the declaration, and
    // `sdk.utility` resolves to the FIELD, which made the generated accessor
    // unreachable.
    //
    // `zigVarName` lowercases every name it is given, so a field spelling with
    // an uppercase letter is one no entity name can ever reach - which is why
    // this is `sdkUtility` and not, say, `util_rt`, a name an entity called
    // `util-rt` would map straight onto. The public reader is `get_utility()`,
    // so this field is internal and free to be spelled this way.
    sdkUtility: *Utility,
    features: std.ArrayList(Feature),
    rootctx: ?*Context = null,
    // The active binary feature, set by its init: an uppercase letter, so no
    // entity accessor can be spelled this way.
    binaryExt: ?*const binary.BinaryExt = null,
    // The hmac feature's signer, set by its init, for a redirect hop the SDK
    // follows itself.
    hopSigner: ?types.Fetcher = null,

    pub fn new(options: Value) NewResult {
        return new_with(options, &.{});
    }

    // The `extend` seam, in zig's spelling. go/ts/py read live Feature
    // objects off `options.extend`; a zig Value is a CLOSED data union that
    // cannot carry a Feature, so the extension list is a second argument
    // instead - same meaning, same position in construction (added after the
    // config-driven features, before any init runs).
    //
    // DELIBERATE DIVERGENCE: an extension whose NAME the config already
    // installed is skipped. go adds it regardless and the kotlin/java suites
    // work around the resulting double install (two transport wraps, two
    // purchases) by probing the config first; here the seam itself keeps the
    // set to one feature per name, so a suite can always hand in the feature
    // it needs and hold in any generated tree.
    pub fn new_with(options: Value, extend: []const Feature) NewResult {
        const sdk = h.A().create(InstaboxSDK) catch unreachable;
        sdk.* = .{
            .mode = "live",
            .options = h.vnull(),
            .sdkUtility = Utility.new(),
            .features = .empty,
            .rootctx = null,
        };

        // The process-wide config (sdkgen rung L2): read-only on the request
        // path, so every client shares one rather than rebuilding it.
        const cfg = config.shared_config();

        const rootctx = sdk.sdkUtility.make_context(CtxSpec{
            .client = sdk,
            .utility = sdk.sdkUtility,
            .config = cfg,
            .options = options,
            .shared = h.omap(),
        }, null);

        // make_options refuses an active feature the config lacks unless an
        // extension carries its name, so it reads the names from here.
        const extended = h.omap();
        for (extend) |f| h.setp(extended, f.name(), h.vbool(true));
        h.setp(rootctx.shared, "extend$", extended);

        const opts = sdk.sdkUtility.make_options(rootctx) catch return .{ .err = rootctx.take_err().? };
        sdk.options = opts;

        if (h.veq(h.getpath(&.{ "feature", "test", "active" }, opts), h.vbool(true))) {
            sdk.mode = "test";
        }

        rootctx.options = opts;
        sdk.rootctx = rootctx;

        // Add features in the resolved order (make_options puts an explicit
        // list order first, else defaults to test-first). Ordering matters:
        // the `test` feature installs the base mock transport and the
        // features whose model declares `transport: 'wrap'` wrap whatever is
        // current, so `test` must be added before them to sit at the base of
        // the transport wrapper chain.
        const feature_opts = h.to_map(h.getp(opts, "feature"));
        const feature_order = h.getpath(&.{ "__derived__", "featureorder" }, opts);
        var placed: std.ArrayList([]const u8) = .empty;
        if (feature_opts == .object and feature_order == .array) {
            for (feature_order.array.data.items) |fname_v| {
                if (fname_v != .string) continue;
                const fname = fname_v.string;
                if (!featureActive(feature_opts, fname)) continue;
                const gen = config.make_feature(fname);
                // An active name with no generated class is legal when an
                // extend-supplied instance carries that name (station's adopt
                // path): the instance takes the slot the order gives its name.
                var carried: ?Feature = null;
                if (!std.mem.eql(u8, gen.name(), fname)) {
                    for (extend) |f| {
                        if (std.mem.eql(u8, f.name(), fname)) {
                            carried = f;
                            break;
                        }
                    }
                }
                if (carried) |f| {
                    placed.append(h.A(), fname) catch {};
                    sdk.sdkUtility.feature_add(rootctx, f);
                } else {
                    sdk.sdkUtility.feature_add(rootctx, gen);
                }
            }
        }

        // Add extension features (see new_with). An extend feature is
        // active by its option, else by its own flag.
        for (extend) |f| {
            var present = false;
            for (placed.items) |name| {
                if (std.mem.eql(u8, name, f.name())) present = true;
            }
            for (sdk.features.items) |have| {
                if (std.mem.eql(u8, have.name(), f.name())) present = true;
            }
            if (!present and extActive(feature_opts, f)) sdk.sdkUtility.feature_add(rootctx, f);
        }

        // A signer wraps the base transport wherever it sits in the order: it
        // inits after the last base feature and before every wrapping one.
        var snap: std.ArrayList(Feature) = .empty;
        var signers: std.ArrayList(Feature) = .empty;
        var at: usize = 0;
        for (sdk.features.items) |f| {
            const role = h.getpath(&.{ "feature", f.name(), "transport" }, cfg);
            if (role == .string and std.mem.eql(u8, role.string, "sign")) {
                signers.append(h.A(), f) catch {};
                continue;
            }
            snap.append(h.A(), f) catch {};
            if (role == .string and std.mem.eql(u8, role.string, "base")) at = snap.items.len;
        }
        snap.insertSlice(h.A(), at, signers.items) catch {};
        for (snap.items) |f| sdk.sdkUtility.feature_init(rootctx, f);

        sdk.sdkUtility.feature_hook(rootctx, "PostConstruct");

        return .{ .ok = sdk };
    }

    fn featureActive(feature_opts: Value, fname: []const u8) bool {
        if (feature_opts != .object) return false;
        const fopts = h.getp(feature_opts, fname);
        return fopts == .object and (h.get_bool(fopts, "active") orelse false);
    }

    fn extActive(feature_opts: Value, f: Feature) bool {
        if (feature_opts == .object) {
            const fopts = h.getp(feature_opts, f.name());
            if (fopts == .object) {
                if (h.get_bool(fopts, "active")) |b| return b;
            }
        }
        return f.active();
    }

    pub fn options_map(self: *InstaboxSDK) Value {
        return h.clone(self.options);
    }

    // The client's source constructors: `client.Binary().stream(...)` and
    // `.path(...)` while the binary feature's plugins are; bytes are
    // `BinarySource.bytes`.
    pub fn Binary(self: *InstaboxSDK) binary.Binary {
        return .{ .ext = self.binaryExt };
    }

    pub fn get_utility(self: *InstaboxSDK) *Utility {
        return Utility.copy(self.sdkUtility);
    }

    pub fn get_root_ctx(self: *InstaboxSDK) *Context {
        return self.rootctx orelse unreachable;
    }

    pub fn prepare(self: *InstaboxSDK, fetchargs_in: Value) E!Value {
        const fetchargs: Value = switch (fetchargs_in) {
            .object => fetchargs_in,
            else => h.omap(),
        };

        const ctrl: Value = switch (h.to_map(h.getp(fetchargs, "ctrl"))) {
            .object => h.to_map(h.getp(fetchargs, "ctrl")),
            else => h.omap(),
        };

        const ctx = self.sdkUtility.make_context(CtxSpec{
            .opname = "prepare",
            .ctrl = ctrl,
        }, self.get_root_ctx());

        const options = self.options;

        const path = h.get_str(fetchargs, "path") orelse "";
        const method: []const u8 = blk: {
            const m = h.get_str(fetchargs, "method");
            const given = if (m) |mm| (if (mm.len == 0) "GET" else mm) else "GET";
            break :blk std.ascii.allocUpperString(h.A(), given) catch given;
        };

        // The root context holds the failure, where direct() reads it.
        const allow_method = h.getpath(&.{ "allow", "method" }, options);
        if (!h.allow_list_has(allow_method, method)) {
            const shown: []const u8 = switch (allow_method) {
                .string => |text| text,
                else => "",
            };
            return self.get_root_ctx().fail("spec_method_allow", std.fmt.allocPrint(h.A(), "Method \"{s}\" not allowed by SDK option allow.method value: \"{s}\"", .{ method, shown }) catch "");
        }

        const params: Value = utility_mod.direct_params(ctx, path, h.to_map(h.getp(fetchargs, "params")));
        const query: Value = switch (h.to_map(h.getp(fetchargs, "query"))) {
            .object => h.to_map(h.getp(fetchargs, "query")),
            else => h.omap(),
        };

        const headers = self.sdkUtility.prepare_headers(ctx);

        const specmap = h.jo(&.{
            .{ "base", h.getp(options, "base") },
            .{ "prefix", h.getp(options, "prefix") },
            .{ "suffix", h.getp(options, "suffix") },
            .{ "path", h.vstr(path) },
            .{ "method", h.vstr(method) },
            .{ "params", params },
            .{ "query", query },
            .{ "headers", headers },
            .{ "body", h.getp(fetchargs, "body") },
            .{ "step", h.vstr("start") },
        });
        const spec = Spec.make(specmap);
        ctx.spec = spec;

        // Merge user-provided headers.
        if (h.getp(fetchargs, "headers") == .object) {
            const uh = h.getp(fetchargs, "headers");
            var it = uh.object.iterator();
            while (it.next()) |kv| h.setp(spec.headers, kv.key_ptr.*, kv.value_ptr.*);
        }

        // A raw request has no point to declare its response type, so it
        // asks for the JSON it reads: an API that negotiates on Accept
        // otherwise answers in its own default format. A caller's own accept
        // wins.
        if (spec.headers == .object) {
            var has_accept = false;
            var hit = spec.headers.object.iterator();
            while (hit.next()) |kv| {
                if (std.ascii.eqlIgnoreCase(kv.key_ptr.*, "accept")) {
                    has_accept = true;
                    break;
                }
            }
            if (!has_accept) h.setp(spec.headers, "accept", h.vstr("application/json"));
        }

        _ = try self.sdkUtility.prepare_auth(ctx);

        return self.sdkUtility.make_fetch_def(ctx);
    }

    // Raw endpoint access is operator-controllable, like every entity op.
    // Blocking it means denying BOTH the 'direct' and 'graphql' tokens,
    // since either one reaches the same endpoint.
    pub fn direct(self: *InstaboxSDK, fetchargs_in: Value) Value {
        if (!self.op_allowed("direct")) return self.op_denied("direct");

        return self.raw_request(fetchargs_in);
    }

    // Is this raw-access op permitted by the SDK's allow.op option?
    fn op_allowed(self: *InstaboxSDK, op: []const u8) bool {
        return h.allow_list_has(h.getpath(&.{ "allow", "op" }, self.options), op);
    }

    fn op_denied(self: *InstaboxSDK, op: []const u8) Value {
        const allow: []const u8 = switch (h.getpath(&.{ "allow", "op" }, self.options)) {
            .string => |s| s,
            else => "",
        };
        const msg = std.fmt.allocPrint(h.A(), "InstaboxSDK: {s}: operation not allowed by" ++
            " SDK option allow.op value: \"{s}\"", .{ op, allow }) catch "";
        return h.jo(&.{
            .{ "ok", h.vbool(false) },
            .{ "err", h.vstr(msg) },
        });
    }

    // Ungated request path shared by direct and graphql, each of which checks
    // its own allow.op token first. Private, rather than a flag on fetchargs:
    // a caller-supplied marker would let anyone opt straight back out of the
    // gate by passing it.
    fn raw_request(self: *InstaboxSDK, fetchargs_in: Value) Value {
        const fetchdef = self.prepare(fetchargs_in) catch {
            return h.jo(&.{
                .{ "ok", h.vbool(false) },
                .{ "err", h.vstr(if (self.rootctx.?.pending_err) |e| e.msg else "prepare failed") },
            });
        };

        const fetchargs: Value = switch (fetchargs_in) {
            .object => fetchargs_in,
            else => h.omap(),
        };
        const ctrl: Value = switch (h.to_map(h.getp(fetchargs, "ctrl"))) {
            .object => h.to_map(h.getp(fetchargs, "ctrl")),
            else => h.omap(),
        };

        const ctx = self.sdkUtility.make_context(CtxSpec{
            .opname = "direct",
            .ctrl = ctrl,
        }, self.get_root_ctx());

        const url = h.get_str(fetchdef, "url") orelse "";
        const fetched = self.sdkUtility.fetch(ctx, url, fetchdef) catch {
            return h.jo(&.{
                .{ "ok", h.vbool(false) },
                .{ "err", h.vstr(if (ctx.pending_err) |e| self.sdkUtility.clean_str(ctx, e.msg) else "fetch failed") },
            });
        };

        if (h.is_noval(fetched)) {
            return h.jo(&.{
                .{ "ok", h.vbool(false) },
                .{ "err", h.vstr("response: undefined") },
            });
        }

        if (fetched == .object) {
            const status = h.to_int(h.getp(fetched, "status"));
            const headers = h.getp(fetched, "headers");

            const content_length: []const u8 = switch (h.getp(headers, "content-length")) {
                .string => |s| s,
                .integer => |n| std.fmt.allocPrint(h.A(), "{d}", .{n}) catch "",
                else => "",
            };
            const no_body = status == 204 or status == 304 or std.mem.eql(u8, content_length, "0");

            const json_data: Value = if (no_body) h.vnull() else blk: {
                const jf = h.getp(fetched, "json");
                break :blk if (jf == .function) h.call_json(jf) else h.vnull();
            };

            // Bytes are not text: decoding them would invent characters.
            const rawbody = h.getp(fetched, "body");
            const rawtext: ?Value = if (utility_mod.is_binary_response(h.vnull(), utility_mod.body_header(headers, "content-type")))
                null
            else if (no_body)
                h.vstr("")
            else if (rawbody == .string)
                rawbody
            else
                null;

            if (!no_body and (h.get_bool(fetched, "unreadable") orelse false)) {
                const failed: ?*errmod.InstaboxError = if (200 <= status and status < 300) null else ctx.make_error(
                    "request_status",
                    std.fmt.allocPrint(h.A(), "request: {d}: {s}", .{ status, h.get_str(fetched, "statusText") orelse "" }) catch "",
                );
                const body_err = utility_mod.unreadable_body(ctx, status, headers, rawbody, h.getp(fetchdef, "headers"), failed);
                const unread = h.jo(&.{
                    .{ "ok", h.vbool(false) },
                    .{ "status", h.vnum(status) },
                    .{ "headers", headers },
                    .{ "data", json_data },
                    .{ "err", h.vstr(self.sdkUtility.clean_str(ctx, body_err.msg)) },
                });
                if (rawtext) |t| h.setp(unread, "text", t);
                return unread;
            }

            const answer = h.jo(&.{
                .{ "ok", h.vbool(200 <= status and status < 300) },
                .{ "status", h.vnum(status) },
                .{ "headers", headers },
                .{ "data", json_data },
            });
            if (rawtext) |t| h.setp(answer, "text", t);
            return answer;
        }

        return h.jo(&.{
            .{ "ok", h.vbool(false) },
            .{ "err", h.vstr("invalid response type") },
        });
    }

    // Raw GraphQL access: the pressure valve that makes the generated
    // surface's deliberate omissions (per-call selection sets, typed filter
    // builders, batching, subscriptions) livable — the whole schema stays
    // reachable.
    //
    // Thin wrapper over the same prepare/fetch path direct uses, with the one
    // thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP
    // 200 as a top-level `errors` array, so status alone would report a
    // failed query as ok.
    //
    // NOTE: like direct, this bypasses the feature pipeline: no feature
    // hook runs on this path.
    pub fn graphql(
        self: *InstaboxSDK,
        query: []const u8,
        variables: Value,
        ctrl: Value,
    ) Value {
        if (!self.op_allowed("graphql")) return self.op_denied("graphql");

        const vars: Value = switch (variables) {
            .object => variables,
            else => h.omap(),
        };
        const ctl: Value = switch (ctrl) {
            .object => ctrl,
            else => h.omap(),
        };

        const res = self.raw_request(h.jo(&.{
            .{ "method", h.vstr("POST") },
            .{ "headers", h.jo(&.{.{ "content-type", h.vstr(utility_mod.GRAPHQL_CONTENT_TYPE) }}) },
            .{ "body", h.jo(&.{ .{ "query", h.vstr(query) }, .{ "variables", vars } }) },
            .{ "ctrl", ctl },
        }));

        if (res != .object) return res;

        // Errors are read BEFORE any status check: a GraphQL parse or
        // validation failure comes back as HTTP 400 carrying the standard
        // { errors: [...] } body, and the raw path represents a non-2xx as
        // ok:false with no err — so returning early on status would discard
        // the server's own diagnostics, which are the only useful part of
        // that response.
        const errors = h.getp(h.getp(res, "data"), "errors");

        if (errors == .array and 0 < errors.array.data.items.len) {
            const first = errors.array.data.items[0];
            const m: []const u8 = switch (h.getp(first, "message")) {
                .string => |x| if (x.len == 0) "graphql error" else x,
                else => "graphql error",
            };
            const msg = std.fmt.allocPrint(h.A(), "InstaboxSDK: graphql: {s}", .{m}) catch "";
            h.setp(res, "ok", h.vbool(false));
            h.setp(res, "err", h.vstr(msg));
            h.setp(res, "graphql", errors);
        }

        return res;
    }

    /// ActivityLease entity bound to this client.
    pub fn activity_lease(self: *@This(), entopts: Value) *@import("../entity/activity_lease.zig").ActivityLeaseEntity {
        return @import("../entity/activity_lease.zig").ActivityLeaseEntity.new(self, entopts);
    }

    /// App entity bound to this client.
    pub fn app(self: *@This(), entopts: Value) *@import("../entity/app.zig").AppEntity {
        return @import("../entity/app.zig").AppEntity.new(self, entopts);
    }

    /// AppTemplate entity bound to this client.
    pub fn app_template(self: *@This(), entopts: Value) *@import("../entity/app_template.zig").AppTemplateEntity {
        return @import("../entity/app_template.zig").AppTemplateEntity.new(self, entopts);
    }

    /// Delivery entity bound to this client.
    pub fn delivery(self: *@This(), entopts: Value) *@import("../entity/delivery.zig").DeliveryEntity {
        return @import("../entity/delivery.zig").DeliveryEntity.new(self, entopts);
    }

    /// ExecHistoryEntry entity bound to this client.
    pub fn exec_history_entry(self: *@This(), entopts: Value) *@import("../entity/exec_history_entry.zig").ExecHistoryEntryEntity {
        return @import("../entity/exec_history_entry.zig").ExecHistoryEntryEntity.new(self, entopts);
    }

    /// Export entity bound to this client.
    pub fn export_(self: *@This(), entopts: Value) *@import("../entity/export_.zig").ExportEntity {
        return @import("../entity/export_.zig").ExportEntity.new(self, entopts);
    }

    /// ExportSource entity bound to this client.
    pub fn export_source(self: *@This(), entopts: Value) *@import("../entity/export_source.zig").ExportSourceEntity {
        return @import("../entity/export_source.zig").ExportSourceEntity.new(self, entopts);
    }

    /// FeedbackReport entity bound to this client.
    pub fn feedback_report(self: *@This(), entopts: Value) *@import("../entity/feedback_report.zig").FeedbackReportEntity {
        return @import("../entity/feedback_report.zig").FeedbackReportEntity.new(self, entopts);
    }

    /// File entity bound to this client.
    pub fn file(self: *@This(), entopts: Value) *@import("../entity/file.zig").FileEntity {
        return @import("../entity/file.zig").FileEntity.new(self, entopts);
    }

    /// GithubJob entity bound to this client.
    pub fn github_job(self: *@This(), entopts: Value) *@import("../entity/github_job.zig").GithubJobEntity {
        return @import("../entity/github_job.zig").GithubJobEntity.new(self, entopts);
    }

    /// GithubJobStat entity bound to this client.
    pub fn github_job_stat(self: *@This(), entopts: Value) *@import("../entity/github_job_stat.zig").GithubJobStatEntity {
        return @import("../entity/github_job_stat.zig").GithubJobStatEntity.new(self, entopts);
    }

    /// GpuQueue entity bound to this client.
    pub fn gpu_queue(self: *@This(), entopts: Value) *@import("../entity/gpu_queue.zig").GpuQueueEntity {
        return @import("../entity/gpu_queue.zig").GpuQueueEntity.new(self, entopts);
    }

    /// Identity entity bound to this client.
    pub fn identity(self: *@This(), entopts: Value) *@import("../entity/identity.zig").IdentityEntity {
        return @import("../entity/identity.zig").IdentityEntity.new(self, entopts);
    }

    /// Invite entity bound to this client.
    pub fn invite(self: *@This(), entopts: Value) *@import("../entity/invite.zig").InviteEntity {
        return @import("../entity/invite.zig").InviteEntity.new(self, entopts);
    }

    /// InviteCode entity bound to this client.
    pub fn invite_code(self: *@This(), entopts: Value) *@import("../entity/invite_code.zig").InviteCodeEntity {
        return @import("../entity/invite_code.zig").InviteCodeEntity.new(self, entopts);
    }

    /// MacQueue entity bound to this client.
    pub fn mac_queue(self: *@This(), entopts: Value) *@import("../entity/mac_queue.zig").MacQueueEntity {
        return @import("../entity/mac_queue.zig").MacQueueEntity.new(self, entopts);
    }

    /// Machine entity bound to this client.
    pub fn machine(self: *@This(), entopts: Value) *@import("../entity/machine.zig").MachineEntity {
        return @import("../entity/machine.zig").MachineEntity.new(self, entopts);
    }

    /// MachineIdentity entity bound to this client.
    pub fn machine_identity(self: *@This(), entopts: Value) *@import("../entity/machine_identity.zig").MachineIdentityEntity {
        return @import("../entity/machine_identity.zig").MachineIdentityEntity.new(self, entopts);
    }

    /// MachineLog entity bound to this client.
    pub fn machine_log(self: *@This(), entopts: Value) *@import("../entity/machine_log.zig").MachineLogEntity {
        return @import("../entity/machine_log.zig").MachineLogEntity.new(self, entopts);
    }

    /// MachineMetric entity bound to this client.
    pub fn machine_metric(self: *@This(), entopts: Value) *@import("../entity/machine_metric.zig").MachineMetricEntity {
        return @import("../entity/machine_metric.zig").MachineMetricEntity.new(self, entopts);
    }

    /// MachineSecret entity bound to this client.
    pub fn machine_secret(self: *@This(), entopts: Value) *@import("../entity/machine_secret.zig").MachineSecretEntity {
        return @import("../entity/machine_secret.zig").MachineSecretEntity.new(self, entopts);
    }

    /// MachineVault entity bound to this client.
    pub fn machine_vault(self: *@This(), entopts: Value) *@import("../entity/machine_vault.zig").MachineVaultEntity {
        return @import("../entity/machine_vault.zig").MachineVaultEntity.new(self, entopts);
    }

    /// Me entity bound to this client.
    pub fn me(self: *@This(), entopts: Value) *@import("../entity/me.zig").MeEntity {
        return @import("../entity/me.zig").MeEntity.new(self, entopts);
    }

    /// Member entity bound to this client.
    pub fn member(self: *@This(), entopts: Value) *@import("../entity/member.zig").MemberEntity {
        return @import("../entity/member.zig").MemberEntity.new(self, entopts);
    }

    /// OomClaim entity bound to this client.
    pub fn oom_claim(self: *@This(), entopts: Value) *@import("../entity/oom_claim.zig").OomClaimEntity {
        return @import("../entity/oom_claim.zig").OomClaimEntity.new(self, entopts);
    }

    /// Operation entity bound to this client.
    pub fn operation(self: *@This(), entopts: Value) *@import("../entity/operation.zig").OperationEntity {
        return @import("../entity/operation.zig").OperationEntity.new(self, entopts);
    }

    /// Org entity bound to this client.
    pub fn org(self: *@This(), entopts: Value) *@import("../entity/org.zig").OrgEntity {
        return @import("../entity/org.zig").OrgEntity.new(self, entopts);
    }

    /// Port entity bound to this client.
    pub fn port(self: *@This(), entopts: Value) *@import("../entity/port.zig").PortEntity {
        return @import("../entity/port.zig").PortEntity.new(self, entopts);
    }

    /// Process entity bound to this client.
    pub fn process(self: *@This(), entopts: Value) *@import("../entity/process.zig").ProcessEntity {
        return @import("../entity/process.zig").ProcessEntity.new(self, entopts);
    }

    /// Secret entity bound to this client.
    pub fn secret(self: *@This(), entopts: Value) *@import("../entity/secret.zig").SecretEntity {
        return @import("../entity/secret.zig").SecretEntity.new(self, entopts);
    }

    /// SecretImport entity bound to this client.
    pub fn secret_import(self: *@This(), entopts: Value) *@import("../entity/secret_import.zig").SecretImportEntity {
        return @import("../entity/secret_import.zig").SecretImportEntity.new(self, entopts);
    }

    /// Snapshot entity bound to this client.
    pub fn snapshot(self: *@This(), entopts: Value) *@import("../entity/snapshot.zig").SnapshotEntity {
        return @import("../entity/snapshot.zig").SnapshotEntity.new(self, entopts);
    }

    /// SshToken entity bound to this client.
    pub fn ssh_token(self: *@This(), entopts: Value) *@import("../entity/ssh_token.zig").SshTokenEntity {
        return @import("../entity/ssh_token.zig").SshTokenEntity.new(self, entopts);
    }

    /// Template entity bound to this client.
    pub fn template(self: *@This(), entopts: Value) *@import("../entity/template.zig").TemplateEntity {
        return @import("../entity/template.zig").TemplateEntity.new(self, entopts);
    }

    /// UploadUrl entity bound to this client.
    pub fn upload_url(self: *@This(), entopts: Value) *@import("../entity/upload_url.zig").UploadUrlEntity {
        return @import("../entity/upload_url.zig").UploadUrlEntity.new(self, entopts);
    }

    /// Usage entity bound to this client.
    pub fn usage(self: *@This(), entopts: Value) *@import("../entity/usage.zig").UsageEntity {
        return @import("../entity/usage.zig").UsageEntity.new(self, entopts);
    }

    /// UsageMachine entity bound to this client.
    pub fn usage_machine(self: *@This(), entopts: Value) *@import("../entity/usage_machine.zig").UsageMachineEntity {
        return @import("../entity/usage_machine.zig").UsageMachineEntity.new(self, entopts);
    }

    /// Webhook entity bound to this client.
    pub fn webhook(self: *@This(), entopts: Value) *@import("../entity/webhook.zig").WebhookEntity {
        return @import("../entity/webhook.zig").WebhookEntity.new(self, entopts);
    }
};

pub fn test_sdk(testopts_in: Value, sdkopts_in: Value) *InstaboxSDK {
    const sdkopts: Value = switch (sdkopts_in) {
        .object => h.clone(sdkopts_in),
        else => h.omap(),
    };

    const testopts: Value = switch (testopts_in) {
        .object => h.clone(testopts_in),
        else => h.omap(),
    };
    h.setp(testopts, "active", h.vbool(true));

    // set_path mutates `sdkopts` in place; keep the ROOT (do not rebind to
    // the return of setpath).
    h.setpath(sdkopts, &.{ "feature", "test" }, testopts);

    // Test mode fills every server variable, so construction cannot refuse.
    const sdk = switch (InstaboxSDK.new(sdkopts)) {
        .ok => |client| client,
        .err => |e| std.debug.panic("{s}", .{e.msg}),
    };
    sdk.mode = "test";

    return sdk;
}
