// The canary sweep: every credential slot holds a distinctive value, every
// diagnostic feature this SDK ships is switched on with a capturing sink, a
// real operation runs through every outcome, and every string that leaves
// is searched for the canaries and their encoded forms; a second sweep does
// the same for a body of bytes. With clean off the canary MUST show.

const std = @import("std");
const sdk = @import("sdk");
const fh = @import("fh.zig");
const h = sdk.h;
const Value = sdk.Value;
const testing = std.testing;

fn vnull() Value {
    return Value{ .null = {} };
}

fn fmt(comptime f: []const u8, args: anytype) []const u8 {
    return std.fmt.allocPrint(h.A(), f, args) catch "";
}

// Generated: the credential's wire placement is fixed when the SDK is built.
const AUTH = .{
    .suppressed = false,
    .where = "header",
    .name = "authorization",
    .basic = false,
};

const CANARY_APIKEY = "CANARY-APIKEY-k9x2m7q4p1";
const CANARY_SECRET = "CANARY-SECRET-w3e8r5t2y6";
const CANARY_HEADER = "CANARY-HEADER-z1x4c7v0b3";
const CANARY_VALUE = "CANARY-VALUE-n5m8b2v9c4";

const MASK = "[redacted]";

// The marker a body of bytes carries.
const CONTENT = "CANARY-CONTENT-b7n3v9x1c5";

// The marker a response of bytes carries, read into text and marked
// unreadable, as a transport answering through the fetch seam hands it on.
const RESPONSE = "CANARY-RESPONSE-k2m8q4w6z0";

fn base64_std(text: []const u8) []const u8 {
    const enc = std.base64.standard.Encoder;
    const buf = h.A().alloc(u8, enc.calcSize(text.len)) catch return "";
    return enc.encode(buf, text);
}

// Every form a canary can travel in.
fn forms() [][]const u8 {
    var out: std.ArrayList([]const u8) = .empty;
    for ([_][]const u8{ CANARY_APIKEY, CANARY_SECRET, CANARY_HEADER, CANARY_VALUE }) |v| {
        out.append(h.A(), v) catch {};
        out.append(h.A(), base64_std(v)) catch {};
        out.append(h.A(), h.esc_url(v)) catch {};
    }
    out.append(h.A(), base64_std(fmt("{s}:{s}", .{ CANARY_APIKEY, CANARY_SECRET }))) catch {};
    return out.toOwnedSlice(h.A()) catch &.{};
}

const Surface = struct { name: []const u8, text: []const u8 };

const Sinks = struct {
    items: std.ArrayList(Surface) = .empty,

    fn push(self: *Sinks, name: []const u8, text: []const u8) void {
        self.items.append(h.A(), .{ .name = name, .text = text }) catch {};
    }

    // A record's JSON, and its stringified form.
    fn value(self: *Sinks, name: []const u8, v: Value) void {
        self.push(fmt("{s}:json", .{name}), h.jsonify_compact(v));
        self.push(fmt("{s}:string", .{name}), h.stringify(v));
    }

    fn err(self: *Sinks, name: []const u8, e: *sdk.h.SdkError) void {
        self.push(fmt("{s}:msg", .{name}), e.msg);
        self.push(fmt("{s}:format", .{name}), fmt("{f}", .{e.*}));
        self.push(fmt("{s}:json", .{name}), e.to_json());
        self.push(fmt("{s}:spec", .{name}), h.jsonify_compact(e.spec));
        self.push(fmt("{s}:result", .{name}), h.jsonify_compact(e.result));
    }

    fn ctx(self: *Sinks, name: []const u8, c: *sdk.Context) void {
        self.push(fmt("{s}:json", .{name}), c.to_json());
        self.push(fmt("{s}:format", .{name}), fmt("{f}", .{c.*}));
    }
};

// A sink callback (audit sink, telemetry exporter, debug onEntry, cost sink)
// that records each record's forms under its name.
const Capture = struct {
    sinks: *Sinks,
    name: []const u8,

    fn call(p: *anyopaque, _: std.mem.Allocator, arg: Value) anyerror!Value {
        const self: *Capture = @ptrCast(@alignCast(p));
        self.sinks.value(self.name, arg);
        return vnull();
    }

    fn make(sinks: *Sinks, name: []const u8) Value {
        const s = h.A().create(Capture) catch unreachable;
        s.* = .{ .sinks = sinks, .name = name };
        return h.callable(@ptrCast(s), call);
    }
};

// Captures the serialised context from inside the pipeline: what a hook
// author would hand to a logger.
const CaptureFeature = struct {
    name: []const u8 = "capture",
    sinks: *Sinks,

    fn make(sinks: *Sinks) sdk.Feature {
        const self = h.A().create(CaptureFeature) catch unreachable;
        self.* = .{ .sinks = sinks };
        return .{ .ptr = @ptrCast(self), .vtable = &vtable };
    }
    fn self_of(p: *anyopaque) *CaptureFeature {
        return @ptrCast(@alignCast(p));
    }
    fn vname(p: *anyopaque) []const u8 {
        return self_of(p).name;
    }
    fn vactive(_: *anyopaque) bool {
        return true;
    }
    fn vaddopts(_: *anyopaque) Value {
        return vnull();
    }
    fn vinit(_: *anyopaque, _: *sdk.Context, _: Value) void {}
    fn vdispatch(p: *anyopaque, hook: []const u8, c: *sdk.Context) void {
        const self = self_of(p);
        if (std.mem.eql(u8, hook, "PreRequest") or
            std.mem.eql(u8, hook, "PreResponse") or
            std.mem.eql(u8, hook, "PreUnexpected"))
        {
            self.sinks.ctx(fmt("ctx@{s}", .{hook}), c);
        }
    }
    const vtable = sdk.Feature.VTable{
        .name = vname,
        .active = vactive,
        .add_options = vaddopts,
        .init = vinit,
        .dispatch = vdispatch,
    };
};

// A feature that fails the operation from inside the pipeline, quoting the
// request it saw. A zig hook has no error return, so it fails the result:
// an error make_error receives from a hook, not from the pipeline. For the
// same reason there is no variant failing in PreUnexpected: make_error has
// built and cleaned the error it returns before that hook runs.
const ThrowFeature = struct {
    var instance: u8 = 0;

    fn make() sdk.Feature {
        return .{ .ptr = @ptrCast(&instance), .vtable = &vtable };
    }
    fn vname(_: *anyopaque) []const u8 {
        return "throwhook";
    }
    fn vactive(_: *anyopaque) bool {
        return true;
    }
    fn vaddopts(_: *anyopaque) Value {
        return vnull();
    }
    fn vinit(_: *anyopaque, _: *sdk.Context, _: Value) void {}
    fn vdispatch(_: *anyopaque, hook: []const u8, c: *sdk.Context) void {
        if (!std.mem.eql(u8, hook, "PreResponse")) return;
        const res = c.result orelse return;
        const spec: Value = if (c.spec) |sp| sp.to_value() else vnull();
        res.err = c.make_error("hook", fmt("hook saw {s}", .{h.jsonify_compact(spec)}));
    }
    const vtable = sdk.Feature.VTable{
        .name = vname,
        .active = vactive,
        .add_options = vaddopts,
        .init = vinit,
        .dispatch = vdispatch,
    };
};

// A stream that succeeds, so the pipeline's terminal step never runs. A zig
// stream producer has no error channel; a stream fails only at a step.
const StreamOkFeature = struct {
    var instance: u8 = 0;

    fn make() sdk.Feature {
        return .{ .ptr = @ptrCast(&instance), .vtable = &vtable };
    }
    fn vname(_: *anyopaque) []const u8 {
        return "streamok";
    }
    fn vactive(_: *anyopaque) bool {
        return true;
    }
    fn vaddopts(_: *anyopaque) Value {
        return vnull();
    }
    fn vinit(_: *anyopaque, _: *sdk.Context, _: Value) void {}
    fn items(p: *anyopaque) []Value {
        const res: *sdk.SdkResult = @ptrCast(@alignCast(p));
        return switch (res.resdata) {
            .array => |l| l.data.items,
            .null => &.{},
            else => blk: {
                const one = h.A().alloc(Value, 1) catch break :blk &.{};
                one[0] = res.resdata;
                break :blk one;
            },
        };
    }
    fn vdispatch(_: *anyopaque, hook: []const u8, c: *sdk.Context) void {
        if (!std.mem.eql(u8, hook, "PreDone")) return;
        const res = c.result orelse return;
        res.stream = .{ .ctx = @ptrCast(res), .call = items };
    }
    const vtable = sdk.Feature.VTable{
        .name = vname,
        .active = vactive,
        .add_options = vaddopts,
        .init = vinit,
        .dispatch = vdispatch,
    };
};

// A feature that refuses the operation with the SDK's own error, as rbac
// does, whose code quotes a registered value; it records the error
// PreUnexpected hands a hook.
const DenyFeature = struct {
    sinks: *Sinks,

    fn make(sinks: *Sinks) sdk.Feature {
        const self = h.A().create(DenyFeature) catch unreachable;
        self.* = .{ .sinks = sinks };
        return .{ .ptr = @ptrCast(self), .vtable = &vtable };
    }
    fn self_of(p: *anyopaque) *DenyFeature {
        return @ptrCast(@alignCast(p));
    }
    fn vname(_: *anyopaque) []const u8 {
        return "denyhook";
    }
    fn vactive(_: *anyopaque) bool {
        return true;
    }
    fn vaddopts(_: *anyopaque) Value {
        return vnull();
    }
    fn vinit(_: *anyopaque, _: *sdk.Context, _: Value) void {}
    fn vdispatch(p: *anyopaque, hook: []const u8, c: *sdk.Context) void {
        if (std.mem.eql(u8, hook, "PrePoint")) {
            const e = c.make_error(fmt("denied:{s}", .{CANARY_VALUE}), "denied");
            c.out_set("point", sdk.OutVal{ .err = e });
        } else if (std.mem.eql(u8, hook, "PreUnexpected")) {
            if (c.ctrl.err) |e| self_of(p).sinks.err("error", e);
        }
    }
    const vtable = sdk.Feature.VTable{
        .name = vname,
        .active = vactive,
        .add_options = vaddopts,
        .init = vinit,
        .dispatch = vdispatch,
    };
};

// ---- scenarios: what the transport answers ------------------------------

// The bytes scenarios answer with a body of bytes at their status.
const Scenario = enum { ok, notfound, server, transport, notjson, bytes200, bytes404, bytes500 };

fn response(status: i64, data: Value, headers: Value) Value {
    const hh = h.omap();
    h.setp(hh, "content-type", h.vstr("application/json"));
    if (headers == .object) {
        var it = headers.object.iterator();
        while (it.next()) |kv| h.setp(hh, kv.key_ptr.*, kv.value_ptr.*);
    }
    return h.jo(&.{
        .{ "status", h.vnum(status) },
        .{ "statusText", h.vstr(if (status < 400) "OK" else "ERR") },
        .{ "headers", hh },
        .{ "json", h.json_thunk(data) },
        .{ "body", h.vstr(h.jsonify_compact(data)) },
    });
}

// A response of bytes under the type it declares.
fn bytesResponse(status: i64, ctype: []const u8) Value {
    return h.jo(&.{
        .{ "status", h.vnum(status) },
        .{ "statusText", h.vstr(if (status < 400) "OK" else "ERR") },
        .{ "headers", h.jo(&.{.{ "content-type", h.vstr(ctype) }}) },
        .{ "json", h.json_thunk(vnull()) },
        .{ "body", h.vstr(RESPONSE) },
        .{ "unreadable", h.vbool(true) },
    });
}

fn notJsonThunk(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return error.NotJson;
}
var notjson_dummy: u8 = 0;

// The body the transport was last handed: where the bytes are meant to
// arrive, whole.
var sent: Value = .{ .null = {} };

// The system.fetch seam: (url, fetchdef) -> transport-shaped response, or a
// map carrying __err__ for a transport failure.
const Transport = struct {
    scenario: Scenario,

    fn call(p: *anyopaque, _: std.mem.Allocator, arg: Value) anyerror!Value {
        const self: *Transport = @ptrCast(@alignCast(p));
        const url = h.scalar_str(h.get_elem(arg, h.vnum(0), vnull()));
        sent = h.getp(h.get_elem(arg, h.vnum(1), vnull()), "body");
        return switch (self.scenario) {
            .ok => response(
                200,
                h.jo(&.{ .{ "id", h.vstr("i1") }, .{ "name", h.vstr("n1") } }),
                h.jo(&.{.{ "x-session-token", h.vstr("RESP-TOKEN-a1b2c3d4e5") }}),
            ),
            .notfound => response(404, h.jo(&.{.{ "error", h.vstr("no such record") }}), vnull()),
            .server => response(500, h.jo(&.{.{ "error", h.vstr("boom") }}), vnull()),
            .transport => h.jo(&.{.{ "__err__", h.vstr(fmt("socket hang up (URL was: \"{s}\")", .{url})) }}),
            .notjson => h.jo(&.{
                .{ "status", h.vnum(200) },
                .{ "statusText", h.vstr("OK") },
                .{ "headers", h.omap() },
                .{ "json", h.callable(@ptrCast(&notjson_dummy), notJsonThunk) },
                .{ "body", h.vstr("<html>") },
            }),
            .bytes200 => bytesResponse(200, "audio/wav"),
            .bytes404 => bytesResponse(404, "audio/wav"),
            .bytes500 => bytesResponse(500, "audio/wav"),
        };
    }

    fn make(scenario: Scenario) Value {
        const s = h.A().create(Transport) catch unreachable;
        s.* = .{ .scenario = scenario };
        return h.callable(@ptrCast(s), call);
    }
};

// Offline, as every generated suite is: the test OPTION resolves a required
// server variable to test-<name>, and installs no transport.
// A signing scheme places no credential in the request: its signature is
// written on the transport's own copy, which no diagnostic reads.
fn signs() bool {
    const client = sdk.SDK.new(offline(h.jo(&.{
        .{ "apikey", h.vstr(CANARY_APIKEY) },
        .{ "secret", h.vstr(CANARY_SECRET) },
    }))).ok;
    const name = h.getpath(&.{ "auth", "scheme" }, client.options_map());
    const schemes = h.getp(client.get_root_ctx().config, "schemes");
    if (name != .string or schemes != .array) return false;
    for (schemes.array.data.items) |s| {
        const sn = h.getp(s, "name");
        const kind = h.getp(s, "kind");
        if (sn == .string and std.mem.eql(u8, sn.string, name.string)) {
            return kind == .string and std.mem.eql(u8, kind.string, "hmac");
        }
    }
    return false;
}

fn offline(options: Value) Value {
    h.setp(options, "test", h.jo(&.{.{ "active", h.vbool(true) }}));
    return options;
}

fn makeSdk(scenario: Scenario, sinks: *Sinks, clean_active: bool, extra: ?sdk.Feature) *sdk.SDK {
    return makeSdkWith(scenario, sinks, clean_active, extra, vnull());
}

// Every diagnostic feature this SDK ships, switched on with a capturing sink.
fn diagnostics(sinks: *Sinks) Value {
    const feature = h.omap();
    if (fh.fh_has_feature("log")) h.setp(feature, "log", h.jo(&.{.{ "active", h.vbool(true) }}));
    if (fh.fh_has_feature("debug")) h.setp(feature, "debug", h.jo(&.{
        .{ "active", h.vbool(true) },
        .{ "onEntry", Capture.make(sinks, "debug") },
        .{ "trace", h.vbool(true) },
    }));
    if (fh.fh_has_feature("audit")) h.setp(feature, "audit", h.jo(&.{
        .{ "active", h.vbool(true) },
        .{ "sink", Capture.make(sinks, "audit") },
    }));
    if (fh.fh_has_feature("telemetry")) h.setp(feature, "telemetry", h.jo(&.{
        .{ "active", h.vbool(true) },
        .{ "exporter", Capture.make(sinks, "telemetry") },
    }));
    if (fh.fh_has_feature("cost")) h.setp(feature, "cost", h.jo(&.{
        .{ "active", h.vbool(true) },
        .{ "sink", Capture.make(sinks, "cost") },
    }));
    if (fh.fh_has_feature("metrics")) h.setp(feature, "metrics", h.jo(&.{.{ "active", h.vbool(true) }}));
    if (fh.fh_has_feature("clienttrack")) h.setp(feature, "clienttrack", h.jo(&.{.{ "active", h.vbool(true) }}));
    return feature;
}

fn makeSdkWith(scenario: Scenario, sinks: *Sinks, clean_active: bool, extra: ?sdk.Feature, auth: Value) *sdk.SDK {
    const feature = diagnostics(sinks);
    const clean = h.jo(&.{.{ "values", h.vstr(CANARY_VALUE) }});
    if (!clean_active) h.setp(clean, "active", h.vbool(false));

    const options = offline(h.jo(&.{
        .{ "apikey", h.vstr(CANARY_APIKEY) },
        .{ "secret", h.vstr(CANARY_SECRET) },
        .{ "headers", h.jo(&.{.{ "X-Custom-Token", h.vstr(CANARY_HEADER) }}) },
        .{ "clean", clean },
        .{ "feature", feature },
        .{ "system", h.jo(&.{.{ "fetch", Transport.make(scenario) }}) },
    }));
    if (auth == .object) h.setp(options, "auth", auth);

    if (extra) |f| return sdk.SDK.new_with(options, &.{ CaptureFeature.make(sinks), f }).ok;
    return sdk.SDK.new_with(options, &.{CaptureFeature.make(sinks)}).ok;
}

// ---- the candidate operations, from the model ---------------------------

const Outcome = struct {
    ok: bool,
    err: ?*sdk.h.SdkError,
    result: Value,
    // The match the entity holds once the operation returns.
    match: Value,
};

const Candidate = *const fn (client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome;
const Streamer = *const fn (client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult;

fn try_activity_lease_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.activity_lease(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_activity_lease_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.activity_lease(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_app_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.app(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_app_template_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.app_template(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_delivery_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.delivery(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_delivery_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.delivery(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_exec_history_entry_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.exec_history_entry(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_exec_history_entry_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.exec_history_entry(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_export__load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.export_(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_export__create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.export_(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_export_source_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.export_source(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_feedback_report_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.feedback_report(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_file_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.file(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_file_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.file(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_file_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.file(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_github_job_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.github_job(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_github_job_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.github_job(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_github_job_stat_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.github_job_stat(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_gpu_queue_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.gpu_queue(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_gpu_queue_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.gpu_queue(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_identity_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.identity(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_identity_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.identity(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_identity_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.identity(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_invite_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.invite(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_invite_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.invite(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_invite_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.invite(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_invite_code_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.invite_code(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_invite_code_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.invite_code(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_mac_queue_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.mac_queue(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_identity_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_identity(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_identity_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_identity(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_log_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_log(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_metric_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_metric(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_secret_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_secret(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_secret_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_secret(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_secret_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_secret(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_vault_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_vault(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_machine_vault_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.machine_vault(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_me_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.me(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_member_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.member(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_member_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.member(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_member_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.member(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_oom_claim_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.oom_claim(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_operation_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.operation(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_org_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.org(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_org_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.org(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_org_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.org(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_port_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.port(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_port_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.port(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_port_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.port(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_process_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.process(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_secret_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.secret(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_secret_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.secret(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_secret_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.secret(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_secret_import_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.secret_import(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_snapshot_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.snapshot(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_snapshot_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.snapshot(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_snapshot_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.snapshot(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_snapshot_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.snapshot(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_ssh_token_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.ssh_token(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_ssh_token_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.ssh_token(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_ssh_token_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.ssh_token(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_template_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.template(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_upload_url_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.upload_url(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_usage_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.usage(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_usage_machine_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.usage_machine(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_webhook_list(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.webhook(vnull());
    switch (ent.list(mtch, ctrl)) {
        .ok => |ents| {
            const records = h.olist();
            for (ents) |e| records.array.append(e.asEntity().data(null)) catch {};
            return .{ .ok = true, .err = null, .result = records, .match = ent.asEntity().matchv(null) };
        },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_webhook_load(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.webhook(vnull());
    switch (ent.load(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_webhook_create(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.webhook(vnull());
    switch (ent.create(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_webhook_remove(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.webhook(vnull());
    switch (ent.remove(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn try_webhook_update(client: *sdk.SDK, mtch: Value, ctrl: Value) Outcome {
    const ent = client.webhook(vnull());
    switch (ent.update(mtch, ctrl)) {
        .ok => |res| return .{ .ok = true, .err = null, .result = res.asEntity().data(null), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .ok = false, .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

fn stream_activity_lease_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.activity_lease(vnull()).stream("remove", mtch, callopts);
}

fn stream_activity_lease_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.activity_lease(vnull()).stream("update", mtch, callopts);
}

fn stream_app_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.app(vnull()).stream("load", mtch, callopts);
}

fn stream_app_template_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.app_template(vnull()).stream("list", mtch, callopts);
}

fn stream_delivery_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.delivery(vnull()).stream("list", mtch, callopts);
}

fn stream_delivery_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.delivery(vnull()).stream("update", mtch, callopts);
}

fn stream_exec_history_entry_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.exec_history_entry(vnull()).stream("list", mtch, callopts);
}

fn stream_exec_history_entry_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.exec_history_entry(vnull()).stream("load", mtch, callopts);
}

fn stream_export__load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.export_(vnull()).stream("load", mtch, callopts);
}

fn stream_export__create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.export_(vnull()).stream("create", mtch, callopts);
}

fn stream_export_source_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.export_source(vnull()).stream("list", mtch, callopts);
}

fn stream_feedback_report_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.feedback_report(vnull()).stream("create", mtch, callopts);
}

fn stream_file_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.file(vnull()).stream("list", mtch, callopts);
}

fn stream_file_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.file(vnull()).stream("load", mtch, callopts);
}

fn stream_file_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.file(vnull()).stream("update", mtch, callopts);
}

fn stream_github_job_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.github_job(vnull()).stream("list", mtch, callopts);
}

fn stream_github_job_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.github_job(vnull()).stream("load", mtch, callopts);
}

fn stream_github_job_stat_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.github_job_stat(vnull()).stream("load", mtch, callopts);
}

fn stream_gpu_queue_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.gpu_queue(vnull()).stream("list", mtch, callopts);
}

fn stream_gpu_queue_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.gpu_queue(vnull()).stream("remove", mtch, callopts);
}

fn stream_identity_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.identity(vnull()).stream("list", mtch, callopts);
}

fn stream_identity_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.identity(vnull()).stream("remove", mtch, callopts);
}

fn stream_identity_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.identity(vnull()).stream("update", mtch, callopts);
}

fn stream_invite_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.invite(vnull()).stream("list", mtch, callopts);
}

fn stream_invite_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.invite(vnull()).stream("create", mtch, callopts);
}

fn stream_invite_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.invite(vnull()).stream("remove", mtch, callopts);
}

fn stream_invite_code_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.invite_code(vnull()).stream("load", mtch, callopts);
}

fn stream_invite_code_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.invite_code(vnull()).stream("update", mtch, callopts);
}

fn stream_mac_queue_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.mac_queue(vnull()).stream("remove", mtch, callopts);
}

fn stream_machine_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine(vnull()).stream("list", mtch, callopts);
}

fn stream_machine_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine(vnull()).stream("load", mtch, callopts);
}

fn stream_machine_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine(vnull()).stream("create", mtch, callopts);
}

fn stream_machine_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine(vnull()).stream("remove", mtch, callopts);
}

fn stream_machine_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine(vnull()).stream("update", mtch, callopts);
}

fn stream_machine_identity_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_identity(vnull()).stream("load", mtch, callopts);
}

fn stream_machine_identity_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_identity(vnull()).stream("update", mtch, callopts);
}

fn stream_machine_log_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_log(vnull()).stream("load", mtch, callopts);
}

fn stream_machine_metric_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_metric(vnull()).stream("list", mtch, callopts);
}

fn stream_machine_secret_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_secret(vnull()).stream("load", mtch, callopts);
}

fn stream_machine_secret_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_secret(vnull()).stream("create", mtch, callopts);
}

fn stream_machine_secret_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_secret(vnull()).stream("update", mtch, callopts);
}

fn stream_machine_vault_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_vault(vnull()).stream("load", mtch, callopts);
}

fn stream_machine_vault_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.machine_vault(vnull()).stream("update", mtch, callopts);
}

fn stream_me_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.me(vnull()).stream("load", mtch, callopts);
}

fn stream_member_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.member(vnull()).stream("list", mtch, callopts);
}

fn stream_member_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.member(vnull()).stream("remove", mtch, callopts);
}

fn stream_member_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.member(vnull()).stream("update", mtch, callopts);
}

fn stream_oom_claim_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.oom_claim(vnull()).stream("create", mtch, callopts);
}

fn stream_operation_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.operation(vnull()).stream("load", mtch, callopts);
}

fn stream_org_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.org(vnull()).stream("list", mtch, callopts);
}

fn stream_org_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.org(vnull()).stream("load", mtch, callopts);
}

fn stream_org_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.org(vnull()).stream("update", mtch, callopts);
}

fn stream_port_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.port(vnull()).stream("list", mtch, callopts);
}

fn stream_port_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.port(vnull()).stream("create", mtch, callopts);
}

fn stream_port_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.port(vnull()).stream("remove", mtch, callopts);
}

fn stream_process_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.process(vnull()).stream("list", mtch, callopts);
}

fn stream_secret_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.secret(vnull()).stream("list", mtch, callopts);
}

fn stream_secret_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.secret(vnull()).stream("remove", mtch, callopts);
}

fn stream_secret_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.secret(vnull()).stream("update", mtch, callopts);
}

fn stream_secret_import_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.secret_import(vnull()).stream("create", mtch, callopts);
}

fn stream_snapshot_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.snapshot(vnull()).stream("list", mtch, callopts);
}

fn stream_snapshot_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.snapshot(vnull()).stream("load", mtch, callopts);
}

fn stream_snapshot_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.snapshot(vnull()).stream("create", mtch, callopts);
}

fn stream_snapshot_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.snapshot(vnull()).stream("remove", mtch, callopts);
}

fn stream_ssh_token_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.ssh_token(vnull()).stream("list", mtch, callopts);
}

fn stream_ssh_token_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.ssh_token(vnull()).stream("create", mtch, callopts);
}

fn stream_ssh_token_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.ssh_token(vnull()).stream("remove", mtch, callopts);
}

fn stream_template_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.template(vnull()).stream("list", mtch, callopts);
}

fn stream_upload_url_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.upload_url(vnull()).stream("create", mtch, callopts);
}

fn stream_usage_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.usage(vnull()).stream("load", mtch, callopts);
}

fn stream_usage_machine_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.usage_machine(vnull()).stream("list", mtch, callopts);
}

fn stream_webhook_list(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.webhook(vnull()).stream("list", mtch, callopts);
}

fn stream_webhook_load(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.webhook(vnull()).stream("load", mtch, callopts);
}

fn stream_webhook_create(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.webhook(vnull()).stream("create", mtch, callopts);
}

fn stream_webhook_remove(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.webhook(vnull()).stream("remove", mtch, callopts);
}

fn stream_webhook_update(client: *sdk.SDK, mtch: Value, callopts: Value) sdk.StreamResult {
    return client.webhook(vnull()).stream("update", mtch, callopts);
}

const CandidateDef = struct { name: []const u8, run: Candidate, stream: Streamer, params: []const []const u8 };

// Generated: every CRUD operation of every active entity, with the path
// parameters its points declare.
const CANDIDATES = [_]CandidateDef{
    .{ .name = "activity_lease.remove", .run = try_activity_lease_remove, .stream = stream_activity_lease_remove, .params = &.{"id", "machine_id"} },
    .{ .name = "activity_lease.update", .run = try_activity_lease_update, .stream = stream_activity_lease_update, .params = &.{"id", "machine_id"} },
    .{ .name = "app.load", .run = try_app_load, .stream = stream_app_load, .params = &.{"machine_id"} },
    .{ .name = "app_template.list", .run = try_app_template_list, .stream = stream_app_template_list, .params = &.{} },
    .{ .name = "delivery.list", .run = try_delivery_list, .stream = stream_delivery_list, .params = &.{"org_id", "webhook_id"} },
    .{ .name = "delivery.update", .run = try_delivery_update, .stream = stream_delivery_update, .params = &.{"id", "org_id", "webhook_id"} },
    .{ .name = "exec_history_entry.list", .run = try_exec_history_entry_list, .stream = stream_exec_history_entry_list, .params = &.{"machine_id"} },
    .{ .name = "exec_history_entry.load", .run = try_exec_history_entry_load, .stream = stream_exec_history_entry_load, .params = &.{"id", "machine_id"} },
    .{ .name = "export.load", .run = try_export__load, .stream = stream_export__load, .params = &.{"id"} },
    .{ .name = "export.create", .run = try_export__create, .stream = stream_export__create, .params = &.{"org_id"} },
    .{ .name = "export_source.list", .run = try_export_source_list, .stream = stream_export_source_list, .params = &.{"org_id"} },
    .{ .name = "feedback_report.create", .run = try_feedback_report_create, .stream = stream_feedback_report_create, .params = &.{} },
    .{ .name = "file.list", .run = try_file_list, .stream = stream_file_list, .params = &.{"machine_id", "snapshot_id"} },
    .{ .name = "file.load", .run = try_file_load, .stream = stream_file_load, .params = &.{"machine_id"} },
    .{ .name = "file.update", .run = try_file_update, .stream = stream_file_update, .params = &.{"machine_id"} },
    .{ .name = "github_job.list", .run = try_github_job_list, .stream = stream_github_job_list, .params = &.{"org_id"} },
    .{ .name = "github_job.load", .run = try_github_job_load, .stream = stream_github_job_load, .params = &.{"id", "org_id"} },
    .{ .name = "github_job_stat.load", .run = try_github_job_stat_load, .stream = stream_github_job_stat_load, .params = &.{"org_id"} },
    .{ .name = "gpu_queue.list", .run = try_gpu_queue_list, .stream = stream_gpu_queue_list, .params = &.{} },
    .{ .name = "gpu_queue.remove", .run = try_gpu_queue_remove, .stream = stream_gpu_queue_remove, .params = &.{"id"} },
    .{ .name = "identity.list", .run = try_identity_list, .stream = stream_identity_list, .params = &.{"org_id"} },
    .{ .name = "identity.remove", .run = try_identity_remove, .stream = stream_identity_remove, .params = &.{"id", "org_id"} },
    .{ .name = "identity.update", .run = try_identity_update, .stream = stream_identity_update, .params = &.{"id", "org_id"} },
    .{ .name = "invite.list", .run = try_invite_list, .stream = stream_invite_list, .params = &.{"org_id"} },
    .{ .name = "invite.create", .run = try_invite_create, .stream = stream_invite_create, .params = &.{"id", "org_id"} },
    .{ .name = "invite.remove", .run = try_invite_remove, .stream = stream_invite_remove, .params = &.{"id", "org_id"} },
    .{ .name = "invite_code.load", .run = try_invite_code_load, .stream = stream_invite_code_load, .params = &.{"org_id"} },
    .{ .name = "invite_code.update", .run = try_invite_code_update, .stream = stream_invite_code_update, .params = &.{"org_id"} },
    .{ .name = "mac_queue.remove", .run = try_mac_queue_remove, .stream = stream_mac_queue_remove, .params = &.{"id"} },
    .{ .name = "machine.list", .run = try_machine_list, .stream = stream_machine_list, .params = &.{} },
    .{ .name = "machine.load", .run = try_machine_load, .stream = stream_machine_load, .params = &.{"id"} },
    .{ .name = "machine.create", .run = try_machine_create, .stream = stream_machine_create, .params = &.{"id"} },
    .{ .name = "machine.remove", .run = try_machine_remove, .stream = stream_machine_remove, .params = &.{"id"} },
    .{ .name = "machine.update", .run = try_machine_update, .stream = stream_machine_update, .params = &.{"id"} },
    .{ .name = "machine_identity.load", .run = try_machine_identity_load, .stream = stream_machine_identity_load, .params = &.{"machine_id"} },
    .{ .name = "machine_identity.update", .run = try_machine_identity_update, .stream = stream_machine_identity_update, .params = &.{"machine_id"} },
    .{ .name = "machine_log.load", .run = try_machine_log_load, .stream = stream_machine_log_load, .params = &.{"machine_id"} },
    .{ .name = "machine_metric.list", .run = try_machine_metric_list, .stream = stream_machine_metric_list, .params = &.{"machine_id"} },
    .{ .name = "machine_secret.load", .run = try_machine_secret_load, .stream = stream_machine_secret_load, .params = &.{"machine_id"} },
    .{ .name = "machine_secret.create", .run = try_machine_secret_create, .stream = stream_machine_secret_create, .params = &.{"machine_id"} },
    .{ .name = "machine_secret.update", .run = try_machine_secret_update, .stream = stream_machine_secret_update, .params = &.{"machine_id"} },
    .{ .name = "machine_vault.load", .run = try_machine_vault_load, .stream = stream_machine_vault_load, .params = &.{"machine_id"} },
    .{ .name = "machine_vault.update", .run = try_machine_vault_update, .stream = stream_machine_vault_update, .params = &.{"machine_id"} },
    .{ .name = "me.load", .run = try_me_load, .stream = stream_me_load, .params = &.{} },
    .{ .name = "member.list", .run = try_member_list, .stream = stream_member_list, .params = &.{"org_id"} },
    .{ .name = "member.remove", .run = try_member_remove, .stream = stream_member_remove, .params = &.{"id", "org_id"} },
    .{ .name = "member.update", .run = try_member_update, .stream = stream_member_update, .params = &.{"id", "org_id"} },
    .{ .name = "oom_claim.create", .run = try_oom_claim_create, .stream = stream_oom_claim_create, .params = &.{"machine_id"} },
    .{ .name = "operation.load", .run = try_operation_load, .stream = stream_operation_load, .params = &.{"id"} },
    .{ .name = "org.list", .run = try_org_list, .stream = stream_org_list, .params = &.{} },
    .{ .name = "org.load", .run = try_org_load, .stream = stream_org_load, .params = &.{"id"} },
    .{ .name = "org.update", .run = try_org_update, .stream = stream_org_update, .params = &.{"id"} },
    .{ .name = "port.list", .run = try_port_list, .stream = stream_port_list, .params = &.{"machine_id"} },
    .{ .name = "port.create", .run = try_port_create, .stream = stream_port_create, .params = &.{"machine_id"} },
    .{ .name = "port.remove", .run = try_port_remove, .stream = stream_port_remove, .params = &.{"id", "machine_id"} },
    .{ .name = "process.list", .run = try_process_list, .stream = stream_process_list, .params = &.{"machine_id"} },
    .{ .name = "secret.list", .run = try_secret_list, .stream = stream_secret_list, .params = &.{"org_id"} },
    .{ .name = "secret.remove", .run = try_secret_remove, .stream = stream_secret_remove, .params = &.{"id", "org_id"} },
    .{ .name = "secret.update", .run = try_secret_update, .stream = stream_secret_update, .params = &.{"id", "org_id"} },
    .{ .name = "secret_import.create", .run = try_secret_import_create, .stream = stream_secret_import_create, .params = &.{"org_id"} },
    .{ .name = "snapshot.list", .run = try_snapshot_list, .stream = stream_snapshot_list, .params = &.{} },
    .{ .name = "snapshot.load", .run = try_snapshot_load, .stream = stream_snapshot_load, .params = &.{"id"} },
    .{ .name = "snapshot.create", .run = try_snapshot_create, .stream = stream_snapshot_create, .params = &.{"machine_id"} },
    .{ .name = "snapshot.remove", .run = try_snapshot_remove, .stream = stream_snapshot_remove, .params = &.{"id"} },
    .{ .name = "ssh_token.list", .run = try_ssh_token_list, .stream = stream_ssh_token_list, .params = &.{"machine_id"} },
    .{ .name = "ssh_token.create", .run = try_ssh_token_create, .stream = stream_ssh_token_create, .params = &.{"machine_id"} },
    .{ .name = "ssh_token.remove", .run = try_ssh_token_remove, .stream = stream_ssh_token_remove, .params = &.{"id", "machine_id"} },
    .{ .name = "template.list", .run = try_template_list, .stream = stream_template_list, .params = &.{} },
    .{ .name = "upload_url.create", .run = try_upload_url_create, .stream = stream_upload_url_create, .params = &.{"machine_id"} },
    .{ .name = "usage.load", .run = try_usage_load, .stream = stream_usage_load, .params = &.{} },
    .{ .name = "usage_machine.list", .run = try_usage_machine_list, .stream = stream_usage_machine_list, .params = &.{} },
    .{ .name = "webhook.list", .run = try_webhook_list, .stream = stream_webhook_list, .params = &.{"org_id"} },
    .{ .name = "webhook.load", .run = try_webhook_load, .stream = stream_webhook_load, .params = &.{"id", "org_id"} },
    .{ .name = "webhook.create", .run = try_webhook_create, .stream = stream_webhook_create, .params = &.{"id", "org_id"} },
    .{ .name = "webhook.remove", .run = try_webhook_remove, .stream = stream_webhook_remove, .params = &.{"id", "org_id"} },
    .{ .name = "webhook.update", .run = try_webhook_update, .stream = stream_webhook_update, .params = &.{"id", "org_id"} },
};

const Target = struct { run: Candidate, stream: Streamer, mtch: Value };

// The first operation that completes against a plain 200: with no
// arguments, else with every path parameter its points declare filled in.
fn usableOp() ?Target {
    for (CANDIDATES) |cand| {
        const filled = h.omap();
        for (cand.params) |p| h.setp(filled, p, h.vstr("p1"));
        for ([_]Value{ h.omap(), filled }) |mtch| {
            const plain = sdk.SDK.new(offline(h.jo(&.{
                .{ "apikey", h.vstr(CANARY_APIKEY) },
                .{ "system", h.jo(&.{.{ "fetch", Transport.make(.ok) }}) },
            }))).ok;
            if (cand.run(plain, h.clone(mtch), h.omap()).ok) {
                return .{ .run = cand.run, .stream = cand.stream, .mtch = mtch };
            }
        }
    }
    return null;
}

const NOTHING_TO_SWEEP = "SKIP: no operation of this SDK completes against a plain 200; nothing to sweep\n";

const NO_BINARY_BODY = "SKIP: no operation of this SDK sends a binary body; nothing to sweep\n";

const BinaryTarget = struct { target: Target, media: Value };

// The first operation with a point that sends a raw body the model marks
// binary, with every path parameter of that point filled in, and the media
// type the point declares.
fn binaryOp() ?BinaryTarget {
    const plain = sdk.SDK.new(offline(h.jo(&.{.{ "apikey", h.vstr(CANARY_APIKEY) }}))).ok;
    const entities = h.getp(plain.get_root_ctx().config, "entity");
    for (CANDIDATES) |cand| {
        const dot = std.mem.indexOfScalar(u8, cand.name, '.') orelse continue;
        const ops = h.getp(h.getp(entities, cand.name[0..dot]), "op");
        const points = h.getp(h.getp(ops, cand.name[dot + 1 ..]), "points");
        if (points != .array) continue;
        for (points.array.data.items) |point| {
            const body = h.getp(point, "body");
            const kind = h.get_str(body, "kind") orelse continue;
            if (!std.mem.eql(u8, kind, "raw") or !(h.get_bool(body, "binary") orelse false)) continue;
            const mtch = h.omap();
            const params = h.getp(h.getp(point, "args"), "params");
            if (params == .array) {
                for (params.array.data.items) |p| {
                    if (h.get_str(p, "name")) |pname| h.setp(mtch, pname, h.vstr("p1"));
                }
            }
            const exist = h.getp(h.getp(point, "select"), "exist");
            if (exist == .array) {
                for (exist.array.data.items) |f| {
                    if (f == .string and h.is_noval(h.getp(mtch, f.string))) h.setp(mtch, f.string, h.vstr("p1"));
                }
            }
            const action = h.getp(h.getp(point, "select"), "$action");
            if (!h.is_noval(action)) h.setp(mtch, "$action", action);
            return .{
                .target = .{ .run = cand.run, .stream = cand.stream, .mtch = mtch },
                .media = h.getp(body, "media"),
            };
        }
    }
    return null;
}

fn drive(client: *sdk.SDK, target: Target, ctrl: Value, sinks: *Sinks) ?*sdk.h.SdkError {
    return driveWith(client, target, ctrl, sinks, vnull());
}

// The same call with a raw body beside the match, when one is given.
fn driveWith(client: *sdk.SDK, target: Target, ctrl: Value, sinks: *Sinks, body: Value) ?*sdk.h.SdkError {
    // A caller may keep the record it passed rather than read ctrl.explain.
    const held = h.getp(ctrl, "explain");
    const args = h.clone(target.mtch);
    if (body != .null) h.setp(args, "$body", body);
    const out = target.run(client, args, ctrl);
    if (out.err) |e| sinks.err("error", e);
    if (out.ok) sinks.value("result", out.result);
    // Raw, as a caller copying the match into another query reads it.
    sinks.value("match", out.match);
    const explain = h.getp(ctrl, "explain");
    if (explain == .object) sinks.value("explain", explain);
    if (held == .object and (explain != .object or held.object != explain.object)) {
        sinks.value("explain:held", held);
    }
    return out.err;
}

fn leaks(text: []const u8) [][]const u8 {
    var found: std.ArrayList([]const u8) = .empty;
    for (forms()) |f| {
        if (std.mem.indexOf(u8, text, f) != null) found.append(h.A(), f) catch {};
    }
    return found.toOwnedSlice(h.A()) catch &.{};
}

// The forms bytes travel in once copied: the text, and with the whitespace
// of a pretty print dropped, a list of byte values, hex, base64.
fn contentLeaks(text: []const u8, marker: []const u8) [][]const u8 {
    var flat: std.ArrayList(u8) = .empty;
    for (text) |c| {
        if (!std.ascii.isWhitespace(c)) flat.append(h.A(), c) catch {};
    }
    var values: std.ArrayList(u8) = .empty;
    var hex: std.ArrayList(u8) = .empty;
    for (marker, 0..) |c, i| {
        if (0 < i) values.append(h.A(), ',') catch {};
        values.appendSlice(h.A(), fmt("{d}", .{c})) catch {};
        hex.appendSlice(h.A(), fmt("{x:0>2}", .{c})) catch {};
    }
    var found: std.ArrayList([]const u8) = .empty;
    if (std.mem.indexOf(u8, text, marker) != null) found.append(h.A(), "text") catch {};
    if (std.mem.indexOf(u8, flat.items, values.items) != null) found.append(h.A(), "byte values") catch {};
    if (std.ascii.indexOfIgnoreCase(flat.items, hex.items) != null) found.append(h.A(), "hex") catch {};
    if (std.mem.indexOf(u8, flat.items, base64_std(marker)) != null) found.append(h.A(), "base64") catch {};
    return found.toOwnedSlice(h.A()) catch &.{};
}

// Header maps keep the caller's spelling; the assertion should not care.
fn header(map: Value, name: []const u8) ?[]const u8 {
    if (map != .object) return null;
    var it = map.object.iterator();
    while (it.next()) |kv| {
        if (std.ascii.eqlIgnoreCase(kv.key_ptr.*, name)) {
            return switch (kv.value_ptr.*) {
                .string => |s| s,
                else => null,
            };
        }
    }
    return null;
}

const Variant = enum { throw, explain, nothrow };

fn ctrlFor(v: Variant) Value {
    return switch (v) {
        .throw => h.omap(),
        .explain => h.jo(&.{.{ "explain", h.omap() }}),
        .nothrow => h.jo(&.{ .{ "throw", h.vbool(false) }, .{ "explain", h.omap() } }),
    };
}

// ---- a capability URL: the Location of a redirect to another origin -----

// Another origin's presigned address, with a marker in its path and in a
// query value.
const CAP_HOST = "files.example.net";
const CAP_PATH = "CANARY-CAPPATH-r6t1y8u3i5";
const CAP_SIG = "CANARY-CAPSIG-o2p7a4s9d3";
const CAPABILITY = "https://" ++ CAP_HOST ++ "/" ++ CAP_PATH ++ "/object.bin?sig=" ++ CAP_SIG ++ "&x=1";

fn capabilityLeaks(text: []const u8) [][]const u8 {
    var found: std.ArrayList([]const u8) = .empty;
    for ([_][]const u8{ CAP_PATH, CAP_SIG }) |v| {
        for ([_][]const u8{ v, base64_std(v), h.esc_url(v) }) |f| {
            if (std.mem.indexOf(u8, text, f) != null) found.append(h.A(), f) catch {};
        }
    }
    return found.toOwnedSlice(h.A()) catch &.{};
}

const Moved = struct { err: ?*sdk.h.SdkError, result: Value, match: Value };

const TransferDef = struct {
    name: []const u8,
    read: bool,
    media: []const u8,
    run: *const fn (client: *sdk.SDK, ctrl: Value) Moved,
};

fn transfer_0(client: *sdk.SDK, ctrl: Value) Moved {
    const ent = client.export_(vnull());
    const ids = h.jo(&.{.{ "id", h.vstr("p1") }});
    _ = ent.asEntity().data(h.clone(ids));
    _ = ent.asEntity().matchv(h.clone(ids));
    const handle = ent.binary("download");
    switch (handle.bytes(vnull(), .{ .ctrl = ctrl })) {
        .ok => |b| return .{ .err = null, .result = h.vstr(b), .match = ent.asEntity().matchv(null) },
        .err => |e| return .{ .err = e, .result = vnull(), .match = ent.asEntity().matchv(null) },
    }
}

// Generated: every slot's read and write, each made through the entity's own
// handle with the slot's path parameters set on the entity.
const TRANSFERS = [_]TransferDef{
    .{ .name = "export.download.read", .read = true, .media = "application/gzip", .run = transfer_0 },
};

const NO_SLOT = "SKIP: no slot of this SDK moves bytes; nothing to sweep\n";

// What the other origin answers once the redirect is followed.
const Far = enum { ok, denied, transport };

// Every URL the scripted fetch was asked for.
var hops: std.ArrayList([]const u8) = .empty;

const Chunks = struct {
    data: []const u8,
    done: bool = false,

    fn call(p: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
        const self: *Chunks = @ptrCast(@alignCast(p));
        if (self.done) return h.vstr("");
        self.done = true;
        return h.vstr(self.data);
    }
};

// An answer from that origin, as a transport hands one on: it says where it
// came from.
fn farAnswer(status: i64, ctype: []const u8, url: []const u8, data: Value) Value {
    return h.jo(&.{
        .{ "status", h.vnum(status) },
        .{ "statusText", h.vstr(if (status < 400) "OK" else "ERR") },
        .{ "headers", h.jo(&.{ .{ "content-type", h.vstr(ctype) }, .{ "content-location", h.vstr(url) } }) },
        .{ "json", h.json_thunk(data) },
        .{ "url", h.vstr(url) },
    });
}

// The fetch seam, scripted: the API redirects every transfer to the
// capability URL, and that origin answers as far says. The SDK's own hop rule
// decides whether the redirect is followed.
const CapTransport = struct {
    far: Far,
    def: TransferDef,

    fn call(p: *anyopaque, _: std.mem.Allocator, arg: Value) anyerror!Value {
        const self: *CapTransport = @ptrCast(@alignCast(p));
        const url = h.scalar_str(h.get_elem(arg, h.vnum(0), vnull()));
        const fetchdef = h.get_elem(arg, h.vnum(1), vnull());
        hops.append(h.A(), url) catch {};
        if (!std.mem.startsWith(u8, url, "https://" ++ CAP_HOST ++ "/")) {
            const get = std.ascii.eqlIgnoreCase(h.get_str(fetchdef, "method") orelse "GET", "GET");
            return h.jo(&.{
                .{ "status", h.vnum(if (get) 302 else 307) },
                .{ "statusText", h.vstr("Found") },
                .{ "headers", h.jo(&.{.{ "location", h.vstr(CAPABILITY) }}) },
                .{ "json", h.json_thunk(vnull()) },
                .{ "body", h.vstr("") },
            });
        }
        switch (self.far) {
            .ok => {
                if (self.def.read) {
                    const out = farAnswer(200, self.def.media, url, vnull());
                    const c = h.A().create(Chunks) catch unreachable;
                    c.* = .{ .data = CONTENT };
                    h.setp(out, "stream", h.callable(@ptrCast(c), Chunks.call));
                    return out;
                }
                const out = farAnswer(200, "application/json", url, h.jo(&.{.{ "id", h.vstr("p1") }}));
                h.setp(out, "body", h.vstr("{\"id\":\"p1\"}"));
                return out;
            },
            .denied => {
                const out = farAnswer(403, "application/json", url, h.jo(&.{
                    .{ "error", h.vstr("signature expired") },
                    .{ "url", h.vstr(url) },
                }));
                // Written unescaped: the URL stands in the body exactly as it is.
                h.setp(out, "body", h.vstr(fmt("{{\"error\":\"signature expired\",\"url\":\"{s}\"}}", .{url})));
                return out;
            },
            .transport => return h.jo(&.{.{ "__err__", h.vstr(fmt("fetch failed (URL was: \"{s}\")", .{url})) }}),
        }
    }

    fn make(far: Far, def: TransferDef) Value {
        const s = h.A().create(CapTransport) catch unreachable;
        s.* = .{ .far = far, .def = def };
        return h.callable(@ptrCast(s), call);
    }
};

// A live client: no test feature, the fetch seam scripted, a plain base. The
// other origin is one a write may follow to where listed.
fn capabilitySdk(sinks: *Sinks, listed: bool, clean_active: bool, fetch: Value) *sdk.SDK {
    const feature = diagnostics(sinks);
    h.setp(feature, "binary", h.jo(&.{
        .{ "active", h.vbool(false) },
        .{ "hosts", if (listed) h.ja(&.{h.vstr(CAP_HOST)}) else h.olist() },
    }));
    const clean = h.jo(&.{.{ "values", h.vstr(CANARY_VALUE) }});
    if (!clean_active) h.setp(clean, "active", h.vbool(false));
    const options = offline(h.jo(&.{
        .{ "base", h.vstr("https://api.example.test") },
        .{ "apikey", h.vstr(CANARY_APIKEY) },
        .{ "secret", h.vstr(CANARY_SECRET) },
        .{ "clean", clean },
        .{ "feature", feature },
        .{ "system", h.jo(&.{.{ "fetch", fetch }}) },
    }));
    return sdk.SDK.new_with(options, &.{CaptureFeature.make(sinks)}).ok;
}

fn transfer(client: *sdk.SDK, def: TransferDef, ctrl: Value, sinks: *Sinks) ?*sdk.h.SdkError {
    const held = h.getp(ctrl, "explain");
    const out = def.run(client, ctrl);
    if (out.err) |e| sinks.err("error", e);
    if (out.result != .null) sinks.value("result", out.result);
    sinks.value("match", out.match);
    const explain = h.getp(ctrl, "explain");
    if (explain == .object) sinks.value("explain", explain);
    if (held == .object and (explain != .object or held.object != explain.object)) {
        sinks.value("explain:held", held);
    }
    sinks.value("sdk:options", client.options_map());
    sinks.ctx("sdk:root", client.get_root_ctx());
    return out.err;
}

test "clean: no credential leaves the SDK in any form" {
    const target = usableOp() orelse {
        std.debug.print(NOTHING_TO_SWEEP, .{});
        return error.SkipZigTest;
    };

    var sinks = Sinks{};
    var notfound: ?*sdk.h.SdkError = null;
    var explained: Value = vnull();

    for ([_]Scenario{ .ok, .notfound, .server, .transport, .notjson }) |scenario| {
        for ([_]Variant{ .throw, .explain, .nothrow }) |variant| {
            const client = makeSdk(scenario, &sinks, true, null);
            const ctrl = ctrlFor(variant);
            const err = drive(client, target, ctrl, &sinks);
            if (scenario == .notfound and variant == .throw) notfound = err;
            if (scenario == .ok and variant == .explain) explained = h.getp(ctrl, "explain");
        }
    }

    // A name given at run time replaces the declared one: the match leaves
    // out whichever name prepare_auth placed.
    _ = drive(
        makeSdkWith(.ok, &sinks, true, null, h.jo(&.{.{ "name", h.vstr("zzcred") }})),
        target,
        h.omap(),
        &sinks,
    );

    // A credential mistyped as a map is rejected by validation, whose message
    // quotes the value it rejected.
    switch (sdk.SDK.new(offline(h.jo(&.{
        .{ "apikey", h.jo(&.{.{ "value", h.vstr(CANARY_APIKEY) }}) },
        .{ "clean", h.jo(&.{.{ "values", h.vstr(CANARY_VALUE) }}) },
    })))) {
        .ok => try testing.expect(false),
        .err => |e| sinks.push("rejected", e.msg),
    }

    // An error a feature hook raises, quoting the request, with explain on.
    const hooked = makeSdk(.ok, &sinks, true, ThrowFeature.make());
    const hookerr = drive(hooked, target, h.jo(&.{.{ "explain", h.omap() }}), &sinks);
    try testing.expect(hookerr != null);

    // The explain record a stream call is passed is cleaned however the
    // stream ends: from a feature's producer, materialised by done, or
    // failed, when the error it returns is swept as well.
    for (
        [_]?sdk.Feature{ StreamOkFeature.make(), null, null },
        [_]Scenario{ .ok, .ok, .notfound },
        [_][]const u8{ "stream-ok", "stream-plain", "stream-fail" },
    ) |extra, scenario, name| {
        const explain = h.omap();
        const callopts = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "explain", explain }}) }});
        switch (target.stream(makeSdk(scenario, &sinks, true, extra), h.clone(target.mtch), callopts)) {
            .ok => try testing.expect(scenario == .ok),
            .err => |e| {
                try testing.expect(scenario != .ok);
                sinks.err(fmt("{s}:error", .{name}), e);
            },
        }
        try testing.expect(0 < explain.object.count());
        sinks.value(fmt("{s}:explain", .{name}), explain);
    }

    // A feature's own error keeps its code, which is cleaned like the
    // message: returned, and handed to a hook.
    const denied = drive(makeSdk(.ok, &sinks, true, DenyFeature.make(&sinks)), target, h.omap(), &sinks);
    try testing.expect(denied != null);

    // A client given no clean block at all masks by the schema defaults.
    const bare = sdk.SDK.new(offline(h.jo(&.{
        .{ "apikey", h.vstr(CANARY_APIKEY) },
        .{ "secret", h.vstr(CANARY_SECRET) },
        .{ "headers", h.jo(&.{.{ "X-Custom-Token", h.vstr(CANARY_HEADER) }}) },
        .{ "system", h.jo(&.{.{ "fetch", Transport.make(.notfound) }}) },
    }))).ok;
    const barerr = drive(bare, target, h.omap(), &sinks);
    try testing.expect(barerr != null);

    // The raw path returns its failure rather than an error.
    const direct = makeSdk(.transport, &sinks, true, null).direct(h.jo(&.{.{ "path", h.vstr("raw") }}));
    try testing.expect(h.getp(direct, "ok") == .bool and !h.getp(direct, "ok").bool);
    sinks.value("direct", direct);

    // The clean registry holds every credential in plain form, and is no option.
    const held = sdk.SDK.new(offline(h.jo(&.{
        .{ "apikey", h.vstr(CANARY_APIKEY) },
        .{ "system", h.jo(&.{.{ "fetch", Transport.make(.ok) }}) },
    }))).ok.options_map();
    const heldjson = h.jsonify_compact(held);
    try testing.expectEqualStrings(CANARY_APIKEY, h.get_str(held, "apikey") orelse "");
    const heldat = std.mem.indexOf(u8, heldjson, CANARY_APIKEY) orelse heldjson.len;
    const heldrest = fmt("{s}{s}", .{ heldjson[0..heldat], heldjson[@min(heldjson.len, heldat + CANARY_APIKEY.len)..] });
    if (0 < leaks(heldrest).len) std.debug.print("clean: options_map carries {s}\n", .{heldjson});
    try testing.expect(0 == leaks(heldrest).len);

    var leaked: usize = 0;
    for (sinks.items.items) |s| {
        const found = leaks(s.text);
        if (0 < found.len) {
            leaked += 1;
            std.debug.print("clean: credential leaked through {s}: {s}\n", .{ s.name, found[0] });
        }
    }

    std.debug.print("clean: swept {d} surface(s), {d} leak(s)\n", .{ sinks.items.items.len, leaked });

    try testing.expect(0 < sinks.items.items.len);
    try testing.expect(leaked == 0);

    // The positive half: the slot the credential travelled in is masked, and
    // an unregistered token in a response header is masked by name.
    const nf = notfound orelse {
        std.debug.print("clean: the 404 scenario must fail\n", .{});
        try testing.expect(false);
        return;
    };
    try testing.expect(h.to_int(h.getp(nf.result, "status")) == 404);
    const spec = nf.spec;
    if (!AUTH.suppressed and !signs()) {
        if (std.mem.eql(u8, AUTH.where, "query")) {
            try testing.expect(std.mem.eql(u8, header(h.getp(spec, "query"), AUTH.name) orelse "", MASK));
        } else if (std.mem.eql(u8, AUTH.where, "cookie")) {
            const cookie = header(h.getp(spec, "headers"), "cookie") orelse "";
            try testing.expect(std.mem.indexOf(u8, cookie, MASK) != null);
        } else {
            const cred = header(h.getp(spec, "headers"), AUTH.name) orelse "";
            try testing.expect(std.mem.endsWith(u8, cred, MASK));
        }
    }
    try testing.expect(std.mem.eql(u8, header(h.getp(spec, "headers"), "x-custom-token") orelse "", MASK));
    try testing.expectEqualStrings("denied:" ++ MASK, denied.?.code);
    try testing.expectEqualStrings(MASK, header(h.getp(barerr.?.spec, "headers"), "x-custom-token") orelse "");

    try testing.expect(h.getp(explained, "result") == .object);
    try testing.expect(std.mem.eql(u8, header(h.getp(h.getp(explained, "result"), "headers"), "x-session-token") orelse "", MASK));
}

test "clean: the sweep can see a leak: clean switched off shows the credential" {
    const target = usableOp() orelse {
        std.debug.print(NOTHING_TO_SWEEP, .{});
        return error.SkipZigTest;
    };

    var sinks = Sinks{};
    const client = makeSdk(.notfound, &sinks, false, null);
    const err = drive(client, target, h.omap(), &sinks);
    try testing.expect(err != null);

    var seen: usize = 0;
    for (sinks.items.items) |s| {
        if (0 < leaks(s.text).len) seen += 1;
    }
    try testing.expect(0 < seen);

    if (!AUTH.suppressed and !signs()) {
        const text = h.jsonify_compact(err.?.spec);
        const basic = base64_std(fmt("{s}:{s}", .{ CANARY_APIKEY, CANARY_SECRET }));
        try testing.expect(std.mem.indexOf(u8, text, CANARY_APIKEY) != null or
            std.mem.indexOf(u8, text, basic) != null);
    }

    // Explaining a failure must not cost it its error.
    var quiet = Sinks{};
    const explained = drive(
        makeSdk(.notfound, &quiet, false, null),
        target,
        h.jo(&.{.{ "explain", h.omap() }}),
        &quiet,
    );
    try testing.expect(explained != null);
    try testing.expectEqualStrings(err.?.msg, explained.?.msg);
}

test "clean: a registered value used as a property name is masked, collisions kept" {
    const client = sdk.SDK.new(offline(h.jo(&.{
        .{ "clean", h.jo(&.{.{ "values", h.vstr("ZZVAL-abc123,ZZVAL-xyz789") }}) },
    }))).ok;
    const out = sdk.utilmod.clean_util(client.get_root_ctx(), h.jo(&.{
        .{ "ZZVAL-abc123", h.vnum(1) },
        .{ "ZZVAL-xyz789", h.vnum(2) },
        .{ "plain", h.vnum(3) },
    }));
    try testing.expect(out == .object);
    var keys: std.ArrayList([]const u8) = .empty;
    var it = out.object.iterator();
    while (it.next()) |kv| keys.append(h.A(), kv.key_ptr.*) catch {};
    try testing.expectEqual(@as(usize, 3), keys.items.len);
    try testing.expectEqualStrings(MASK, keys.items[0]);
    try testing.expectEqualStrings(MASK ++ "#1", keys.items[1]);
    try testing.expectEqualStrings("plain", keys.items[2]);
}

test "clean: the generated config's own clean block is honoured" {
    const utility = sdk.test_sdk(vnull(), vnull()).get_utility();
    const config = h.jo(&.{.{ "options", h.jo(&.{.{ "clean", h.jo(&.{
        .{ "keys", h.vstr("zzsens") },
        .{ "values", h.vstr("CONFIG-SEEDED-1") },
    }) }}) }});
    const ctx = utility.make_context(sdk.CtxSpec{
        .utility = utility,
        .options = h.jo(&.{.{ "clean", h.jo(&.{.{ "values", h.vstr("CALLER-SEEDED-2") }}) }}),
        .config = config,
    }, null);
    ctx.options = try utility.make_options(ctx);
    try testing.expectEqualStrings(
        "a " ++ MASK ++ " b " ++ MASK,
        sdk.utilmod.clean_str_util(ctx, "a CONFIG-SEEDED-1 b CALLER-SEEDED-2"),
    );
    const out = sdk.utilmod.clean_util(ctx, h.jo(&.{ .{ "my_zzsens", h.vstr("x") }, .{ "other", h.vstr("y") } }));
    try testing.expectEqualStrings(MASK, h.get_str(out, "my_zzsens") orelse "");
    try testing.expectEqualStrings("y", h.get_str(out, "other") orelse "");
    const cfgclean = h.getp(h.getp(config, "options"), "clean");
    try testing.expectEqualStrings("zzsens", h.get_str(cfgclean, "keys") orelse "");
    try testing.expectEqualStrings("CONFIG-SEEDED-1", h.get_str(cfgclean, "values") orelse "");
}

// A feature's name is not a field name: a feature called secrets does not
// make its settings secret, though a sensitive field inside it still is. An
// entity block, of per-entity settings or seeded records keyed by entity name
// and id, is not read at all, and nor are rbac's rules, keyed by entity and
// operation names.
test "clean: a feature's name is read as a name" {
    const client = sdk.SDK.new(offline(h.jo(&.{
        .{ "apikey", h.vstr(CANARY_APIKEY) },
        .{ "feature", h.jo(&.{
            .{ "secrets", h.jo(&.{
                .{ "active", h.vbool(false) },
                .{ "name", h.vstr("ZZNAME-feat123") },
                .{ "providers", h.ja(&.{h.jo(&.{
                    .{ "name", h.vstr("static") },
                    .{ "token", h.vstr("ZZTOKEN-feat456") },
                })}) },
            }) },
            .{ "rbac", h.jo(&.{
                .{ "active", h.vbool(false) },
                .{ "rules", h.jo(&.{.{ "zztoken.load", h.vstr("PLAINRULE-k7j5h3g1") }}) },
            }) },
            .{ "test", h.jo(&.{
                .{ "active", h.vbool(false) },
                .{ "entity", h.jo(&.{.{ "zztoken", h.jo(&.{.{ "ZZTOKEN01", h.jo(&.{
                    .{ "note", h.vstr("PLAINRECORD-t5r3e1w9") },
                }) }}) }}) },
            }) },
        }) },
        .{ "entity", h.jo(&.{.{ "zztoken", h.jo(&.{.{ "alias", h.jo(&.{
            .{ "zzkey", h.vstr("PLAINALIAS-m2n4b6v8") },
        }) }}) }}) },
    }))).ok;
    const ctx = client.get_root_ctx();
    try testing.expectEqualStrings(
        "ZZNAME-feat123 " ++ MASK,
        sdk.utilmod.clean_str_util(ctx, "ZZNAME-feat123 ZZTOKEN-feat456"),
    );
    try testing.expectEqualStrings(
        "record PLAINRECORD-t5r3e1w9",
        sdk.utilmod.clean_str_util(ctx, "record PLAINRECORD-t5r3e1w9"),
    );
    try testing.expectEqualStrings(
        "alias PLAINALIAS-m2n4b6v8",
        sdk.utilmod.clean_str_util(ctx, "alias PLAINALIAS-m2n4b6v8"),
    );
    try testing.expectEqualStrings(
        "rule PLAINRULE-k7j5h3g1",
        sdk.utilmod.clean_str_util(ctx, "rule PLAINRULE-k7j5h3g1"),
    );
}

test "clean: no body of bytes leaves the SDK in any form" {
    const binary = binaryOp() orelse {
        std.debug.print(NO_BINARY_BODY, .{});
        return error.SkipZigTest;
    };

    var sinks = Sinks{};
    var handed: Value = vnull();
    var failed: ?*sdk.h.SdkError = null;
    var explained: Value = vnull();

    // A string value holding the bytes is the one raw body this SDK accepts.
    for ([_]Scenario{ .ok, .notfound, .server, .transport }) |scenario| {
        for ([_]Variant{ .throw, .explain, .nothrow }) |variant| {
            const client = makeSdk(scenario, &sinks, true, null);
            const ctrl = ctrlFor(variant);
            sent = vnull();
            const err = driveWith(client, binary.target, ctrl, &sinks, h.vstr(CONTENT));
            if (scenario == .notfound and variant == .throw) {
                failed = err;
                handed = sent;
            }
            if (scenario == .ok and variant == .explain) explained = h.getp(ctrl, "explain");
        }
    }

    var leaked: usize = 0;
    for (sinks.items.items) |s| {
        const found = contentLeaks(s.text, CONTENT);
        if (0 < found.len) {
            leaked += 1;
            std.debug.print("clean: a body of bytes leaked through {s}: {s}\n", .{ s.name, found[0] });
        }
    }

    std.debug.print("clean: content swept {d} surface(s), {d} leak(s)\n", .{ sinks.items.items.len, leaked });

    try testing.expect(0 < sinks.items.items.len);
    try testing.expect(leaked == 0);

    // The request itself is untouched: what the transport was handed is the body.
    try testing.expectEqualStrings(CONTENT, if (handed == .string) handed.string else "");

    // The positive half: where the body was, what describes it now is.
    const desc = h.jo(&.{ .{ "binary$", h.vstr("bytes") }, .{ "size", h.vnum(CONTENT.len) } });
    if (binary.media == .string) h.setp(desc, "type", binary.media);
    const nf = failed orelse {
        std.debug.print("clean: the 404 scenario must fail\n", .{});
        try testing.expect(false);
        return;
    };
    try testing.expect(h.veq(h.getp(nf.spec, "body"), desc));
    try testing.expect(h.veq(h.getp(h.getp(explained, "spec"), "body"), desc));
}

test "clean: the sweep can see a body: clean switched off shows the bytes" {
    const binary = binaryOp() orelse {
        std.debug.print(NO_BINARY_BODY, .{});
        return error.SkipZigTest;
    };

    var sinks = Sinks{};
    const client = makeSdk(.notfound, &sinks, false, null);
    const err = driveWith(client, binary.target, h.omap(), &sinks, h.vstr(CONTENT));
    try testing.expect(err != null);

    var seen: usize = 0;
    for (sinks.items.items) |s| {
        if (0 < contentLeaks(s.text, CONTENT).len) seen += 1;
    }
    try testing.expect(0 < seen);
}

test "clean: no response of bytes leaves the SDK in any form" {
    const target = usableOp() orelse {
        std.debug.print(NOTHING_TO_SWEEP, .{});
        return error.SkipZigTest;
    };

    var sinks = Sinks{};
    var failed: ?*sdk.h.SdkError = null;

    for ([_]Scenario{ .bytes200, .bytes404, .bytes500 }) |scenario| {
        for ([_]Variant{ .throw, .explain, .nothrow }) |variant| {
            const client = makeSdk(scenario, &sinks, true, null);
            const err = drive(client, target, ctrlFor(variant), &sinks);
            if (scenario == .bytes200 and variant == .throw) failed = err;
        }
    }

    var leaked: usize = 0;
    for (sinks.items.items) |s| {
        const found = contentLeaks(s.text, RESPONSE);
        if (0 < found.len) {
            leaked += 1;
            std.debug.print("clean: a response of bytes leaked through {s}: {s}\n", .{ s.name, found[0] });
        }
    }

    std.debug.print("clean: response swept {d} surface(s), {d} leak(s)\n", .{ sinks.items.items.len, leaked });

    try testing.expect(0 < sinks.items.items.len);
    try testing.expect(leaked == 0);

    // The failure still names what it could not read.
    const f = failed orelse {
        std.debug.print("clean: a response of bytes must fail the operation\n", .{});
        try testing.expect(false);
        return;
    };
    try testing.expectEqualStrings("response_content_type", f.code);
    try testing.expect(std.mem.indexOf(u8, f.msg, "audio/wav") != null);
}

test "clean: the sweep can see a response: clean switched off shows the bytes" {
    const target = usableOp() orelse {
        std.debug.print(NOTHING_TO_SWEEP, .{});
        return error.SkipZigTest;
    };

    var sinks = Sinks{};
    const client = makeSdk(.bytes200, &sinks, false, null);
    const err = drive(client, target, h.omap(), &sinks);
    try testing.expect(err != null);

    var seen: usize = 0;
    for (sinks.items.items) |s| {
        if (0 < contentLeaks(s.text, RESPONSE).len) seen += 1;
    }
    try testing.expect(0 < seen);
}

test "clean: no capability URL leaves the SDK in any form" {
    if (0 == TRANSFERS.len) {
        std.debug.print("clean: capability skipped, this SDK declares no binary slot\n", .{});
        std.debug.print("clean: capability swept 0 surface(s), 0 leak(s)\n", .{});
        return error.SkipZigTest;
    }

    var sinks = Sinks{};
    hops = .empty;
    var refused: usize = 0;
    var writes: usize = 0;

    for (TRANSFERS) |def| {
        // A write follows to another origin only where its host is listed.
        const listings: []const bool = if (def.read) &.{false} else &.{ true, false };
        for (listings) |listed| {
            for ([_]Far{ .ok, .denied, .transport }) |far| {
                for ([_]Variant{ .throw, .explain, .nothrow }) |variant| {
                    const client = capabilitySdk(&sinks, listed, true, CapTransport.make(far, def));
                    const err = transfer(client, def, ctrlFor(variant), &sinks);
                    if (!def.read and !listed and far == .ok and variant == .throw) {
                        writes += 1;
                        if (err) |e| {
                            if (std.mem.eql(u8, e.code, "binary_redirect_refused")) refused += 1;
                        }
                    }
                }
            }
        }
    }

    var leaked: usize = 0;
    for (sinks.items.items) |s| {
        const found = capabilityLeaks(s.text);
        if (0 < found.len) {
            leaked += 1;
            std.debug.print("clean: a capability URL leaked through {s}: {s}\n", .{ s.name, found[0] });
        }
    }

    std.debug.print("clean: capability swept {d} surface(s), {d} leak(s)\n", .{ sinks.items.items.len, leaked });

    try testing.expect(0 < sinks.items.items.len);
    try testing.expect(leaked == 0);

    // The positive half: the redirect was followed, and what was refused says so.
    var reached = false;
    for (hops.items) |u| {
        if (std.mem.eql(u8, u, CAPABILITY)) reached = true;
    }
    if (!reached) std.debug.print("clean: no transfer reached the other origin: the sweep followed nothing\n", .{});
    try testing.expect(reached);
    try testing.expectEqual(writes, refused);
}

test "clean: the sweep can see a capability URL: clean switched off shows it" {
    if (0 == TRANSFERS.len) {
        std.debug.print(NO_SLOT, .{});
        return error.SkipZigTest;
    }

    var sinks = Sinks{};
    const def = TRANSFERS[0];
    const client = capabilitySdk(&sinks, true, false, CapTransport.make(.transport, def));
    const err = transfer(client, def, h.jo(&.{.{ "explain", h.omap() }}), &sinks);
    try testing.expect(err != null);

    var seen: usize = 0;
    for (sinks.items.items) |s| {
        if (0 < capabilityLeaks(s.text).len) seen += 1;
    }
    if (0 == seen) std.debug.print("clean: with clean off, nothing showed the capability URL: the sweep is blind\n", .{});
    try testing.expect(0 < seen);
}
