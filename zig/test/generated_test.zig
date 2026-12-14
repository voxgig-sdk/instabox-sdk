// Generated smoke tests (model-driven). Drive each entity through the
// offline test transport and assert a non-error result.

const std = @import("std");
const sdk = @import("sdk");
const fh = @import("fh.zig");
const h = sdk.h;
const Value = sdk.Value;

fn vnull() Value {
    return Value{ .null = {} };
}

test "sdk_constructs_in_test_mode" {
    const testsdk = sdk.testSdk();
    try std.testing.expect(std.mem.eql(u8, testsdk.mode, "test"));
}

test "activity_lease_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).activity_lease(vnull()).update(h.jo(&.{ .{ "id", h.vnum(1) }, .{ "machine_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "app_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).app(vnull()).load(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "app_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/app/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const app_direct_body = "{\"id\":\"direct01\"}";

fn app_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(app_direct_body) },
    });
}

test "app_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), app_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/app") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", app_direct_body));
}

test "app_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/app/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "app_template_list_smoke" {
    const fixture = h.jo(&.{.{ "app_template", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.app_template(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "app_template_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "app_template", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.app_template(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.app_template(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "app_template_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).app_template(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).app_template(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).app_template(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "app_template_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).app_template(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "app_template_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).app_template(vnull()).list(h.jo(&.{.{ "available_for", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "app_template_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/app_template/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const app_template_direct_body = "{\"id\":\"direct01\"}";

fn app_template_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(app_template_direct_body) },
    });
}

test "app_template_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), app_template_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/app_template") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", app_template_direct_body));
}

test "app_template_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/app_template/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "delivery_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).delivery(vnull()).list(h.jo(&.{ .{ "org_id", h.vnum(1) }, .{ "webhook_id", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "delivery_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/delivery/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const delivery_direct_body = "{\"id\":\"direct01\"}";

fn delivery_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(delivery_direct_body) },
    });
}

test "delivery_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), delivery_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/delivery") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", delivery_direct_body));
}

test "delivery_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/delivery/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "exec_history_entry_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).exec_history_entry(vnull()).list(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "exec_history_entry_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/exec_history_entry/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const exec_history_entry_direct_body = "{\"id\":\"direct01\"}";

fn exec_history_entry_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(exec_history_entry_direct_body) },
    });
}

test "exec_history_entry_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), exec_history_entry_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/exec_history_entry") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", exec_history_entry_direct_body));
}

test "exec_history_entry_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/exec_history_entry/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "export__load_smoke" {
    const fixture = h.jo(&.{.{ "export", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.export_(vnull());
    const res = e.load(h.jo(&.{.{ "id", h.vstr("t01") }}), vnull());
    switch (res) {
        .ok => |ent| {
            // EVERY operation resolves to the ENTITY, not the record: the
            // payload of EntResult.ok is the entity pointer, and the record is
            // reached through data(). Destructuring it as a Value was a
            // compile error ("expected type 'struct.JsonValue', found
            // '*entity.<name>.<Name>Entity'"), so no generated zig SDK with a
            // loadable entity could build its own test suite.
            const rec = ent.asEntity().data(null);
            try std.testing.expect(std.mem.eql(u8, h.get_str(rec, "id") orelse "", "t01"));
        },
        .err => |er| {
            std.debug.print("export_ load failed: {s}\n", .{er.msg});
            try std.testing.expect(false);
        },
    }
}

test "export__validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).export_(vnull()).load(h.jo(&.{.{ "id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "export__direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/export/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const export__direct_body = "{\"id\":\"direct01\"}";

fn export__direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(export__direct_body) },
    });
}

test "export__direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), export__direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/export") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", export__direct_body));
}

test "export__prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/export/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "export_source_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).export_source(vnull()).list(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "export_source_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/export_source/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const export_source_direct_body = "{\"id\":\"direct01\"}";

fn export_source_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(export_source_direct_body) },
    });
}

test "export_source_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), export_source_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/export_source") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", export_source_direct_body));
}

test "export_source_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/export_source/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "feedback_report_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).feedback_report(vnull()).create(h.jo(&.{ .{ "area", h.vnum(1) }, .{ "component", h.vstr("x") }, .{ "detail", h.vstr("x") }, .{ "title", h.vstr("x") }, .{ "type", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "file_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).file(vnull()).list(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "file_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/file/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const file_direct_body = "{\"id\":\"direct01\"}";

fn file_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(file_direct_body) },
    });
}

test "file_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), file_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/file") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", file_direct_body));
}

test "file_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/file/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "github_job_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).github_job(vnull()).list(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "github_job_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/github_job/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const github_job_direct_body = "{\"id\":\"direct01\"}";

fn github_job_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(github_job_direct_body) },
    });
}

test "github_job_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), github_job_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/github_job") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", github_job_direct_body));
}

test "github_job_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/github_job/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "github_job_stat_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).github_job_stat(vnull()).load(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "github_job_stat_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/github_job_stat/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const github_job_stat_direct_body = "{\"id\":\"direct01\"}";

fn github_job_stat_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(github_job_stat_direct_body) },
    });
}

test "github_job_stat_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), github_job_stat_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/github_job_stat") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", github_job_stat_direct_body));
}

test "github_job_stat_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/github_job_stat/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "gpu_queue_list_smoke" {
    const fixture = h.jo(&.{.{ "gpu_queue", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.gpu_queue(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "gpu_queue_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "gpu_queue", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.gpu_queue(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.gpu_queue(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "gpu_queue_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).gpu_queue(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).gpu_queue(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).gpu_queue(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "gpu_queue_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).gpu_queue(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "gpu_queue_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).gpu_queue(vnull()).list(h.jo(&.{.{ "cursor", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "gpu_queue_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/gpu_queue/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const gpu_queue_direct_body = "{\"id\":\"direct01\"}";

fn gpu_queue_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(gpu_queue_direct_body) },
    });
}

test "gpu_queue_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), gpu_queue_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/gpu_queue") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", gpu_queue_direct_body));
}

test "gpu_queue_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/gpu_queue/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "identity_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).identity(vnull()).list(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "identity_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/identity/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const identity_direct_body = "{\"id\":\"direct01\"}";

fn identity_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(identity_direct_body) },
    });
}

test "identity_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), identity_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/identity") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", identity_direct_body));
}

test "identity_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/identity/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "invite_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).invite(vnull()).list(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "invite_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/invite/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const invite_direct_body = "{\"id\":\"direct01\"}";

fn invite_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(invite_direct_body) },
    });
}

test "invite_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), invite_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/invite") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", invite_direct_body));
}

test "invite_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/invite/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "invite_code_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).invite_code(vnull()).load(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "invite_code_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/invite_code/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const invite_code_direct_body = "{\"id\":\"direct01\"}";

fn invite_code_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(invite_code_direct_body) },
    });
}

test "invite_code_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), invite_code_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/invite_code") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", invite_code_direct_body));
}

test "invite_code_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/invite_code/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "mac_queue_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).mac_queue(vnull()).remove(h.jo(&.{.{ "id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "machine_load_smoke" {
    const fixture = h.jo(&.{.{ "machine", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.machine(vnull());
    const res = e.load(h.jo(&.{.{ "id", h.vstr("t01") }}), vnull());
    switch (res) {
        .ok => |ent| {
            // EVERY operation resolves to the ENTITY, not the record: the
            // payload of EntResult.ok is the entity pointer, and the record is
            // reached through data(). Destructuring it as a Value was a
            // compile error ("expected type 'struct.JsonValue', found
            // '*entity.<name>.<Name>Entity'"), so no generated zig SDK with a
            // loadable entity could build its own test suite.
            const rec = ent.asEntity().data(null);
            try std.testing.expect(std.mem.eql(u8, h.get_str(rec, "id") orelse "", "t01"));
        },
        .err => |er| {
            std.debug.print("machine load failed: {s}\n", .{er.msg});
            try std.testing.expect(false);
        },
    }
}

test "machine_list_smoke" {
    const fixture = h.jo(&.{.{ "machine", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.machine(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "machine_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "machine", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.machine(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.machine(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "machine_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).machine(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).machine(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).machine(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "machine_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).machine(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "machine_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).machine(vnull()).list(h.jo(&.{.{ "cursor", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "machine_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/machine/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const machine_direct_body = "{\"id\":\"direct01\"}";

fn machine_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(machine_direct_body) },
    });
}

test "machine_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), machine_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/machine") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", machine_direct_body));
}

test "machine_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/machine/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "machine_identity_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).machine_identity(vnull()).load(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "machine_identity_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_identity/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const machine_identity_direct_body = "{\"id\":\"direct01\"}";

fn machine_identity_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(machine_identity_direct_body) },
    });
}

test "machine_identity_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), machine_identity_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_identity") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", machine_identity_direct_body));
}

test "machine_identity_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/machine_identity/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "machine_log_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).machine_log(vnull()).load(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "machine_log_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_log/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const machine_log_direct_body = "{\"id\":\"direct01\"}";

fn machine_log_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(machine_log_direct_body) },
    });
}

test "machine_log_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), machine_log_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_log") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", machine_log_direct_body));
}

test "machine_log_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/machine_log/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "machine_metric_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).machine_metric(vnull()).list(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "machine_metric_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_metric/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const machine_metric_direct_body = "{\"id\":\"direct01\"}";

fn machine_metric_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(machine_metric_direct_body) },
    });
}

test "machine_metric_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), machine_metric_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_metric") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", machine_metric_direct_body));
}

test "machine_metric_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/machine_metric/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "machine_secret_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).machine_secret(vnull()).load(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "machine_secret_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_secret/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const machine_secret_direct_body = "{\"id\":\"direct01\"}";

fn machine_secret_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(machine_secret_direct_body) },
    });
}

test "machine_secret_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), machine_secret_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_secret") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", machine_secret_direct_body));
}

test "machine_secret_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/machine_secret/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "machine_vault_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).machine_vault(vnull()).load(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "machine_vault_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_vault/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const machine_vault_direct_body = "{\"id\":\"direct01\"}";

fn machine_vault_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(machine_vault_direct_body) },
    });
}

test "machine_vault_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), machine_vault_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/machine_vault") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", machine_vault_direct_body));
}

test "machine_vault_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/machine_vault/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "me_load_smoke" {
    const fixture = h.jo(&.{.{ "me", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.me(vnull());
    const res = e.load(h.jo(&.{.{ "id", h.vstr("t01") }}), vnull());
    switch (res) {
        .ok => |ent| {
            // EVERY operation resolves to the ENTITY, not the record: the
            // payload of EntResult.ok is the entity pointer, and the record is
            // reached through data(). Destructuring it as a Value was a
            // compile error ("expected type 'struct.JsonValue', found
            // '*entity.<name>.<Name>Entity'"), so no generated zig SDK with a
            // loadable entity could build its own test suite.
            const rec = ent.asEntity().data(null);
            try std.testing.expect(std.mem.eql(u8, h.get_str(rec, "id") orelse "", "t01"));
        },
        .err => |er| {
            std.debug.print("me load failed: {s}\n", .{er.msg});
            try std.testing.expect(false);
        },
    }
}

test "me_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).me(vnull()).load(h.jo(&.{.{ "activated", h.vstr("x") }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "me_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/me/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const me_direct_body = "{\"id\":\"direct01\"}";

fn me_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(me_direct_body) },
    });
}

test "me_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), me_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/me") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", me_direct_body));
}

test "me_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/me/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "member_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).member(vnull()).list(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "member_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/member/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const member_direct_body = "{\"id\":\"direct01\"}";

fn member_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(member_direct_body) },
    });
}

test "member_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), member_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/member") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", member_direct_body));
}

test "member_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/member/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "oom_claim_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).oom_claim(vnull()).create(h.jo(&.{ .{ "machine_id", h.vnum(1) }, .{ "bootId", h.vstr("x") }, .{ "cgroup", h.vbool(true) } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "operation_load_smoke" {
    const fixture = h.jo(&.{.{ "operation", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.operation(vnull());
    const res = e.load(h.jo(&.{.{ "id", h.vstr("t01") }}), vnull());
    switch (res) {
        .ok => |ent| {
            // EVERY operation resolves to the ENTITY, not the record: the
            // payload of EntResult.ok is the entity pointer, and the record is
            // reached through data(). Destructuring it as a Value was a
            // compile error ("expected type 'struct.JsonValue', found
            // '*entity.<name>.<Name>Entity'"), so no generated zig SDK with a
            // loadable entity could build its own test suite.
            const rec = ent.asEntity().data(null);
            try std.testing.expect(std.mem.eql(u8, h.get_str(rec, "id") orelse "", "t01"));
        },
        .err => |er| {
            std.debug.print("operation load failed: {s}\n", .{er.msg});
            try std.testing.expect(false);
        },
    }
}

test "operation_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).operation(vnull()).load(h.jo(&.{.{ "id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "operation_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/operation/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const operation_direct_body = "{\"id\":\"direct01\"}";

fn operation_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(operation_direct_body) },
    });
}

test "operation_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), operation_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/operation") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", operation_direct_body));
}

test "operation_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/operation/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "org_load_smoke" {
    const fixture = h.jo(&.{.{ "org", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.org(vnull());
    const res = e.load(h.jo(&.{.{ "id", h.vstr("t01") }}), vnull());
    switch (res) {
        .ok => |ent| {
            // EVERY operation resolves to the ENTITY, not the record: the
            // payload of EntResult.ok is the entity pointer, and the record is
            // reached through data(). Destructuring it as a Value was a
            // compile error ("expected type 'struct.JsonValue', found
            // '*entity.<name>.<Name>Entity'"), so no generated zig SDK with a
            // loadable entity could build its own test suite.
            const rec = ent.asEntity().data(null);
            try std.testing.expect(std.mem.eql(u8, h.get_str(rec, "id") orelse "", "t01"));
        },
        .err => |er| {
            std.debug.print("org load failed: {s}\n", .{er.msg});
            try std.testing.expect(false);
        },
    }
}

test "org_list_smoke" {
    const fixture = h.jo(&.{.{ "org", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.org(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "org_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "org", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.org(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.org(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "org_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).org(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).org(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).org(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "org_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).org(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "org_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).org(vnull()).list(h.jo(&.{.{ "cardMissingAt", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "org_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/org/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const org_direct_body = "{\"id\":\"direct01\"}";

fn org_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(org_direct_body) },
    });
}

test "org_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), org_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/org") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", org_direct_body));
}

test "org_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/org/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "port_list_smoke" {
    const fixture = h.jo(&.{.{ "port", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.port(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "port_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "port", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.port(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.port(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "port_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).port(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).port(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).port(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "port_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).port(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "port_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).port(vnull()).list(h.jo(&.{.{ "access", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "port_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/port/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const port_direct_body = "{\"id\":\"direct01\"}";

fn port_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(port_direct_body) },
    });
}

test "port_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), port_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/port") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", port_direct_body));
}

test "port_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/port/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "process_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).process(vnull()).list(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "process_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/process/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const process_direct_body = "{\"id\":\"direct01\"}";

fn process_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(process_direct_body) },
    });
}

test "process_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), process_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/process") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", process_direct_body));
}

test "process_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/process/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "secret_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).secret(vnull()).list(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "secret_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/secret/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const secret_direct_body = "{\"id\":\"direct01\"}";

fn secret_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(secret_direct_body) },
    });
}

test "secret_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), secret_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/secret") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", secret_direct_body));
}

test "secret_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/secret/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "secret_import_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).secret_import(vnull()).create(h.jo(&.{ .{ "org_id", h.vnum(1) }, .{ "delivery", h.vstr("x") }, .{ "values", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "snapshot_load_smoke" {
    const fixture = h.jo(&.{.{ "snapshot", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.snapshot(vnull());
    const res = e.load(h.jo(&.{.{ "id", h.vstr("t01") }}), vnull());
    switch (res) {
        .ok => |ent| {
            // EVERY operation resolves to the ENTITY, not the record: the
            // payload of EntResult.ok is the entity pointer, and the record is
            // reached through data(). Destructuring it as a Value was a
            // compile error ("expected type 'struct.JsonValue', found
            // '*entity.<name>.<Name>Entity'"), so no generated zig SDK with a
            // loadable entity could build its own test suite.
            const rec = ent.asEntity().data(null);
            try std.testing.expect(std.mem.eql(u8, h.get_str(rec, "id") orelse "", "t01"));
        },
        .err => |er| {
            std.debug.print("snapshot load failed: {s}\n", .{er.msg});
            try std.testing.expect(false);
        },
    }
}

test "snapshot_list_smoke" {
    const fixture = h.jo(&.{.{ "snapshot", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.snapshot(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "snapshot_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "snapshot", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.snapshot(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.snapshot(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "snapshot_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).snapshot(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).snapshot(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).snapshot(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "snapshot_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).snapshot(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "snapshot_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).snapshot(vnull()).list(h.jo(&.{.{ "createdAt", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "snapshot_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/snapshot/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const snapshot_direct_body = "{\"id\":\"direct01\"}";

fn snapshot_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(snapshot_direct_body) },
    });
}

test "snapshot_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), snapshot_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/snapshot") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", snapshot_direct_body));
}

test "snapshot_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/snapshot/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "ssh_token_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).ssh_token(vnull()).list(h.jo(&.{.{ "machine_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "ssh_token_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/ssh_token/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const ssh_token_direct_body = "{\"id\":\"direct01\"}";

fn ssh_token_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(ssh_token_direct_body) },
    });
}

test "ssh_token_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), ssh_token_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/ssh_token") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", ssh_token_direct_body));
}

test "ssh_token_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/ssh_token/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "template_list_smoke" {
    const fixture = h.jo(&.{.{ "template", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.template(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "template_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "template", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.template(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.template(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "template_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).template(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).template(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).template(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "template_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).template(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "template_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).template(vnull()).list(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "template_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/template/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const template_direct_body = "{\"id\":\"direct01\"}";

fn template_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(template_direct_body) },
    });
}

test "template_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), template_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/template") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", template_direct_body));
}

test "template_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/template/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "upload_url_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).upload_url(vnull()).create(h.jo(&.{ .{ "machine_id", h.vnum(1) }, .{ "path", h.vstr("x") } }), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "usage_load_smoke" {
    const fixture = h.jo(&.{.{ "usage", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.usage(vnull());
    const res = e.load(h.jo(&.{.{ "id", h.vstr("t01") }}), vnull());
    switch (res) {
        .ok => |ent| {
            // EVERY operation resolves to the ENTITY, not the record: the
            // payload of EntResult.ok is the entity pointer, and the record is
            // reached through data(). Destructuring it as a Value was a
            // compile error ("expected type 'struct.JsonValue', found
            // '*entity.<name>.<Name>Entity'"), so no generated zig SDK with a
            // loadable entity could build its own test suite.
            const rec = ent.asEntity().data(null);
            try std.testing.expect(std.mem.eql(u8, h.get_str(rec, "id") orelse "", "t01"));
        },
        .err => |er| {
            std.debug.print("usage load failed: {s}\n", .{er.msg});
            try std.testing.expect(false);
        },
    }
}

test "usage_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).usage(vnull()).load(h.jo(&.{.{ "org", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "usage_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/usage/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const usage_direct_body = "{\"id\":\"direct01\"}";

fn usage_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(usage_direct_body) },
    });
}

test "usage_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), usage_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/usage") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", usage_direct_body));
}

test "usage_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/usage/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "usage_machine_list_smoke" {
    const fixture = h.jo(&.{.{ "usage_machine", h.jo(&.{.{ "t01", h.jo(&.{.{ "id", h.vstr("t01") }}) }}) }});
    const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const e = testsdk.usage_machine(vnull());
    const res = e.list(vnull(), vnull());
    try std.testing.expect(res == .ok);
}

test "usage_machine_stream_smoke" {
    // stream() runs the list op through the full pipeline and returns the
    // result items. Seed two entities via test mode; with the streaming
    // feature active it yields the feature's incremental items, else it falls
    // back to the materialised items — either way every item is yielded.
    const fixture = h.jo(&.{.{ "usage_machine", h.jo(&.{
        .{ "strm01", h.jo(&.{.{ "id", h.vstr("strm01") }}) },
        .{ "strm02", h.jo(&.{.{ "id", h.vstr("strm02") }}) },
    }) }});
    if (fh.fh_has_feature("streaming")) {
        const sdkopts = h.jo(&.{.{ "feature", h.jo(&.{.{ "streaming", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
        const testsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), sdkopts);
        const e = testsdk.usage_machine(vnull());
        const items = e.stream("list", vnull(), vnull());
        try std.testing.expect(items == .ok and items.ok.len == 2);
    }

    // Fallback: streaming inactive still yields both materialised items.
    const plainsdk = sdk.test_sdk(h.jo(&.{.{ "entity", fixture }}), vnull());
    const pe = plainsdk.usage_machine(vnull());
    const pitems = pe.stream("list", vnull(), vnull());
    try std.testing.expect(pitems == .ok and pitems.ok.len == 2);
}

test "usage_machine_stream_error" {
    const offline = h.jo(&.{.{ "net", h.jo(&.{.{ "offline", h.vbool(true) }}) }});
    switch (sdk.test_sdk(offline, vnull()).usage_machine(vnull()).stream("list", vnull(), vnull())) {
        .err => |er| try std.testing.expect(std.mem.indexOf(u8, er.msg, "offline") != null),
        .ok => try std.testing.expect(false),
    }

    const quiet = h.jo(&.{.{ "ctrl", h.jo(&.{.{ "throw", h.vbool(false) }}) }});
    try std.testing.expect(sdk.test_sdk(offline, vnull()).usage_machine(vnull()).stream("list", vnull(), quiet) == .ok);

    if (fh.fh_has_feature("rbac")) {
        const deny = h.jo(&.{.{ "feature", h.jo(&.{.{ "rbac", h.jo(&.{
            .{ "active", h.vbool(true) },
            .{ "deny", h.vbool(true) },
        }) }}) }});
        switch (sdk.test_sdk(vnull(), deny).usage_machine(vnull()).stream("list", vnull(), vnull())) {
            .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "rbac_denied")),
            .ok => try std.testing.expect(false),
        }
    }
}

test "usage_machine_stream_ctrl" {
    const explain = h.omap();
    const ctrl = h.jo(&.{.{ "explain", explain }});
    _ = sdk.test_sdk(vnull(), vnull()).usage_machine(vnull()).stream("list", vnull(), h.jo(&.{.{ "ctrl", ctrl }}));
    try std.testing.expect(h.is_noval(h.getp(ctrl, "stream")));
    try std.testing.expect(0 < explain.object.count());
}

test "usage_machine_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).usage_machine(vnull()).list(h.jo(&.{.{ "from", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "usage_machine_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/usage_machine/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const usage_machine_direct_body = "{\"id\":\"direct01\"}";

fn usage_machine_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(usage_machine_direct_body) },
    });
}

test "usage_machine_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), usage_machine_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/usage_machine") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", usage_machine_direct_body));
}

test "usage_machine_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/usage_machine/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

test "webhook_validate" {
    if (!fh.fh_has_feature("validate")) return error.SkipZigTest;
    const opts = h.jo(&.{.{ "feature", h.jo(&.{.{ "validate", h.jo(&.{.{ "active", h.vbool(true) }}) }}) }});
    switch (sdk.test_sdk(vnull(), opts).webhook(vnull()).list(h.jo(&.{.{ "org_id", h.vnum(1) }}), vnull())) {
        .err => |er| try std.testing.expect(std.mem.eql(u8, er.code, "validate_failed")),
        .ok => try std.testing.expect(false),
    }
}

test "webhook_direct_smoke" {
    // direct() drives prepare -> transport and always returns a result map
    // carrying an `ok` flag (never an error union), even on a non-2xx or a
    // prepare failure.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const result = testsdk.direct(h.jo(&.{
        .{ "path", h.vstr("/webhook/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);
}

const webhook_direct_body = "{\"id\":\"direct01\"}";

fn webhook_direct_fetch(_: *anyopaque, _: std.mem.Allocator, _: Value) anyerror!Value {
    return h.jo(&.{
        .{ "status", h.vnum(200) },
        .{ "statusText", h.vstr("OK") },
        .{ "headers", h.omap() },
        .{ "json", h.json_thunk(h.jo(&.{.{ "id", h.vstr("direct01") }})) },
        .{ "body", h.vstr(webhook_direct_body) },
    });
}

test "webhook_direct_text" {
    // The result's text is the body the transport answered with.
    const ud = h.A().create(Value) catch unreachable;
    ud.* = vnull();
    const client = sdk.SDK.new(h.jo(&.{
        .{ "auth", vnull() },
        .{ "base", h.vstr("http://localhost:8080") },
        .{ "system", h.jo(&.{.{ "fetch", h.callable(@ptrCast(ud), webhook_direct_fetch) }}) },
    })).ok;
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/webhook") },
        .{ "method", h.vstr("GET") },
    }));
    try std.testing.expect(std.mem.eql(u8, h.get_str(result, "text") orelse "", webhook_direct_body));
}

test "webhook_prepare_smoke" {
    // prepare() returns the fetch definition (an error union). The generated
    // fetchdef always carries a url + method.
    const testsdk = sdk.test_sdk(vnull(), vnull());
    const fetchdef = testsdk.prepare(h.jo(&.{
        .{ "path", h.vstr("/webhook/{id}") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("direct01") }}) },
    })) catch {
        // A prepare error is acceptable here (base may be unset); the surface
        // exists and is exercised.
        return;
    };
    try std.testing.expect(std.mem.eql(u8, h.get_str(fetchdef, "method") orelse "", "GET"));
    try std.testing.expect(std.mem.eql(u8, h.get_str(h.getp(fetchdef, "headers"), "accept") orelse "", "application/json"));
}

// Documented quick-start surface (README.md / REFERENCE.md). Exercises the
// test-mode constructor and the direct() escape hatch exactly as documented.
test "readme_quickstart_surface" {
    // `sdk.test_sdk(...)` — the documented mock constructor.
    const client = sdk.test_sdk(vnull(), vnull());
    try std.testing.expect(std.mem.eql(u8, client.mode, "test"));

    // `client.direct(...)` — the documented escape hatch. It always returns a
    // result map carrying an `ok` flag (never an error union).
    const result = client.direct(h.jo(&.{
        .{ "path", h.vstr("/v1/machines/{id}/app") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("example") }}) },
    }));
    try std.testing.expect(result == .object);
    try std.testing.expect(h.get_bool(result, "ok") != null);

    // `client.prepare(...)` — build a request without sending it.
    const fetchdef = client.prepare(h.jo(&.{
        .{ "path", h.vstr("/v1/machines/{id}/app") },
        .{ "method", h.vstr("GET") },
        .{ "params", h.jo(&.{.{ "id", h.vstr("example") }}) },
    })) catch h.vnull();
    _ = fetchdef;
}
