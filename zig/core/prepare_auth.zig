// prepare_auth — GENERATED from the model (src/cmp/zig/PrepareAuth_zig.ts),
// not copied from tm/zig, because WHERE THE CREDENTIAL GOES IS A FACT ABOUT
// THIS API. apidef resolves the security scheme's `in` and `name` into
// main.kit.info.security; a template can hold only one answer, and the one it
// held was an `authorization` header, so an apiKey-in-query API was sent a
// header it does not read and never sent the query parameter it does.
//
// This function used to live in core/utility.zig. It is re-exported from
// there (`pub const prepare_auth_util = @import("prepare_auth.zig")...`), so
// Utility.prepare_auth, make_spec_util and sdk.utilmod.prepare_auth_util all
// still reach the same symbol.

const std = @import("std");
const vs = @import("voxgig-struct");
const h = @import("helpers.zig");
const ctxmod = @import("context.zig");
const spec_mod = @import("spec.zig");

const Value = h.Value;
const Context = ctxmod.Context;
const Spec = spec_mod.Spec;
const E = h.E;

fn fmt(comptime f: []const u8, args: anytype) []const u8 {
    return std.fmt.allocPrint(h.A(), f, args) catch "";
}

/// WHERE this SDK places its credential: "header", "query", "cookie", or
/// "none" when this SDK is configured with authentication off.
pub const PLACEMENT = "header";

/// True when the scheme is genuine HTTP Basic - two credentials, base64-joined
/// - rather than a single token. Header-only by definition, so false for every
/// other placement.
pub const BASIC = false;

const CRED_NAME = "authorization";
const OPTION_APIKEY = "apikey";
const NOT_FOUND = "__NOTFOUND__";

// The client's auth.name option, when set, replaces the name the API declares.
fn auth_name(options: Value) []const u8 {
    return switch (h.getpath(&.{ "auth", "name" }, options)) {
        .string => |s| if (s.len == 0) CRED_NAME else std.ascii.allocLowerString(h.A(), s) catch CRED_NAME,
        else => CRED_NAME,
    };
}

// A header the caller set under the scheme's name in another case is not
// cleared, and goes out.
fn own_spelled(headers: Value, options: Value) bool {
    if (headers != .object) return false;
    const declared = auth_name(options);
    var it = headers.object.iterator();
    while (it.next()) |e| {
        const key = e.key_ptr.*;
        if (std.ascii.eqlIgnoreCase(key, CRED_NAME) or std.ascii.eqlIgnoreCase(key, declared)) return true;
    }
    return false;
}

// Whether a credential went onto this request under the scheme's name, kept on
// the call's context for the error a 401 or 403 becomes. None where the secrets
// feature places the credential, later and perhaps on another thread.
fn credential_mark(ctx: *Context, options: Value, sent: bool) void {
    if (h.secrets_active(options)) return;
    if (!sent) {
        if (ctx.spec) |spec| {
            if (own_spelled(spec.headers, options)) return;
        }
    }
    if (sent) {
        ctx.out_set("credential", .{ .val = h.jo(&.{.{ "sent", h.vbool(true) }}) });
        return;
    }
    var needs = h.getpath(&.{ "__derived__", "scheme", "needs" }, options);
    if (needs != .array) needs = h.getp(ctx.config, "needs");
    const unset = h.olist();
    if (needs == .array) {
        for (needs.array.data.items) |need| {
            const value: []const u8 = if (need == .string) (h.get_str(options, need.string) orelse "") else "";
            if (value.len == 0) unset.array.append(need) catch {};
        }
    }
    ctx.out_set("credential", .{ .val = h.jo(&.{
        .{ "sent", h.vbool(false) },
        .{ "off", h.vbool(h.is_noval(h.getp(options, "auth"))) },
        .{ "needs", if (needs == .array) h.clone(needs) else h.olist() },
        .{ "unset", unset },
    }) });
}

// A call passing the credential header as an argument its operation
// declares sends that value, under the declared or the run-time name.
// A redirect to another origin drops what the registry knows.
fn own_header(ctx: *Context, declared: []const u8) bool {
    const defs: Value = h.getpath(&.{ "args", "header" }, ctx.point);
    if (defs != .array) return false;
    var own = false;
    for (defs.array.data.items) |ad| {
        const name = h.getp(ad, "name");
        if (name != .string or name.string.len == 0) continue;
        const orig = h.getp(ad, "orig");
        const wire: []const u8 = if (orig == .string and orig.string.len != 0) orig.string else name.string;
        var val = h.getp(ctx.reqmatch, name.string);
        if (h.is_noval(val)) val = h.getp(ctx.reqdata, name.string);
        if (h.is_noval(val)) continue;
        if (!std.ascii.eqlIgnoreCase(wire, CRED_NAME) and !std.ascii.eqlIgnoreCase(wire, declared)) continue;
        ctx.util().clean_add(ctx, h.stringify(val));
        own = true;
    }
    return own;
}

pub fn prepare_auth_util(ctx: *Context) E!*Spec {
    const spec = ctx.spec orelse return ctx.fail("auth_no_spec", "Expected context spec property to be defined.");

    const headers = spec.headers;
    const options: Value = if (ctx.client) |client| client.options_map() else ctx.options;
    if (own_header(ctx, auth_name(options))) {
        credential_mark(ctx, options, true);
        return spec;
    }

    // Public APIs that need no auth omit the options.auth block entirely.
    const auth = h.getp(options, "auth");
    if (h.is_noval(auth)) {
        h.del_prop(headers, h.vstr(CRED_NAME));
        credential_mark(ctx, options, false);
        return spec;
    }

    const name = auth_name(options);

    // A credential left under the declared name would travel beside the renamed one.
    if (!std.mem.eql(u8, name, CRED_NAME)) {
        h.del_prop(headers, h.vstr(CRED_NAME));
    }

    const apikey = vs.getprop(h.A(), options, h.vstr(OPTION_APIKEY), h.vstr(NOT_FOUND)) catch h.vstr(NOT_FOUND);

    const skip = switch (apikey) {
        .null => true,
        .string => |s| std.mem.eql(u8, s, NOT_FOUND) or s.len == 0,
        else => false,
    };

    if (skip) {
        h.del_prop(headers, h.vstr(name));
    } else {
        const auth_prefix: []const u8 = switch (h.getpath(&.{ "auth", "prefix" }, options)) {
            .string => |s| s,
            else => "",
        };
        const apikey_val: []const u8 = switch (apikey) {
            .string => |s| s,
            else => "",
        };
        // A raw credential (empty prefix, e.g. an apiKey scheme) must go in
        // as-is; only a non-empty prefix (Bearer/Basic/OAuth) is space-joined.
        if (auth_prefix.len == 0) {
            h.setp(headers, name, h.vstr(apikey_val));
        } else {
            h.setp(headers, name, h.vstr(fmt("{s} {s}", .{ auth_prefix, apikey_val })));
        }
    }

    credential_mark(ctx, options, !skip);
    return spec;
}
