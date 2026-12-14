// The entities the codec suite drives, generated per model (see TestCodec_zig).

const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;
const Value = sdk.Value;

pub const Err = sdk.InstaboxError;

pub const Out = union(enum) {
    ok: Value,
    err: *Err,
};

pub const Bytes = union(enum) {
    ok: []const u8,
    err: *Err,
};

pub const Same = union(enum) {
    ok: bool,
    err: *Err,
};

pub const Ctrl = sdk.control.BinaryCtrl;

// A slot's kept resume token, a copy owned by the allocator given.
pub const Token = union(enum) {
    ok: ?sdk.control.ResumeToken,
    err: *Err,
};

pub const Stream = union(enum) {
    ok: *sdk.binary.BinaryReadStream,
    err: *Err,
};

fn errOf(r: anytype) ?*Err {
    return switch (r) {
        .err => |x| x,
        .ok => null,
    };
}

// An upload session's token, a copy owned by the allocator given.
pub const SessionTok = union(enum) {
    ok: sdk.control.SessionToken,
    err: *Err,
};

pub const Resumed = union(enum) {
    ok: CodecEntity,
    err: *Err,
};

// The driver of an upload session entity: its presence is what marks one.
pub const SessionOps = struct {
    dialect: []const u8,
    send: *const fn (*anyopaque, sdk.BinarySource, Value, Ctrl) Same,
    token: *const fn (*anyopaque, std.mem.Allocator) SessionTok,
    @"resume": *const fn (*anyopaque, *const sdk.control.SessionToken) Resumed,
};

pub const SlotInfo = struct {
    name: []const u8,
    read: bool,
    write: bool,
    // The operation that writes the slot, "" for none.
    writer: []const u8,
};

pub const CodecEntity = struct {
    ptr: *anyopaque,
    op: *const fn (*anyopaque, []const u8, Value, Value, sdk.OpWith) Out,
    set: *const fn (*anyopaque, Value) void,
    record: *const fn (*anyopaque) Value,
    slots: []const SlotInfo,
    session: ?SessionOps = null,
    bytes: ?*const fn (*anyopaque, []const u8, Value, Value) Bytes = null,
    put: ?*const fn (*anyopaque, []const u8, sdk.BinarySource, Value) Same = null,
    inactive: ?*const fn (*anyopaque, []const u8) [3]?*Err = null,
    xbytes: ?*const fn (*anyopaque, []const u8, Value, Ctrl) Bytes = null,
    xput: ?*const fn (*anyopaque, []const u8, sdk.BinarySource, Value, Ctrl) Same = null,
    xstream: ?*const fn (*anyopaque, []const u8, Value, Ctrl) Stream = null,
    xpipe: ?*const fn (*anyopaque, []const u8, sdk.binary.Sink, Value, Ctrl) Same = null,
    xsave: ?*const fn (*anyopaque, []const u8, []const u8, Value, Ctrl) Same = null,
    xsaveInto: ?*const fn (*anyopaque, []const u8, []const u8, Value, Ctrl) Same = null,
    xsaveResume: ?*const fn (*anyopaque, []const u8, []const u8, *const sdk.control.ResumeToken, Value, Ctrl) Same = null,
    xtoken: ?*const fn (*anyopaque, []const u8, std.mem.Allocator) Token = null,
    xinfo: ?*const fn (*anyopaque, []const u8) ?sdk.control.TransferInfo = null,
    // info() as it answers: an unknown slot is refused.
    xinfoChecked: ?*const fn (*anyopaque, []const u8) ?*Err = null,
};

const ent_export_ = struct {
    const T = @typeInfo(@typeInfo(@TypeOf(sdk.SDK.export_)).@"fn".return_type.?).pointer.child;
    const slots = [_]SlotInfo{.{ .name = "download", .read = true, .write = false, .writer = "" }};
    fn of(p: *anyopaque) *T {
        return @ptrCast(@alignCast(p));
    }
    fn op(p: *anyopaque, opname: []const u8, args: Value, ctrl: Value, opwith: sdk.OpWith) Out {
        const e = of(p);
        if (std.mem.eql(u8, opname, "load")) {
            return switch (e.load_with(args, ctrl, opwith)) {
                .err => |x| .{ .err = x },
                .ok => |got| .{ .ok = got.asEntity().data(null) },
            };
        } else if (std.mem.eql(u8, opname, "create")) {
            return switch (e.create_with(args, ctrl, opwith)) {
                .err => |x| .{ .err = x },
                .ok => |got| .{ .ok = got.asEntity().data(null) },
            };
        } else if (std.mem.eql(u8, opname, "update")) {
            return switch (e.update_with(args, ctrl, opwith)) {
                .err => |x| .{ .err = x },
                .ok => |got| .{ .ok = got.asEntity().data(null) },
            };
        } else if (std.mem.eql(u8, opname, "patch")) {
            return switch (e.patch_with(args, ctrl, opwith)) {
                .err => |x| .{ .err = x },
                .ok => |got| .{ .ok = got.asEntity().data(null) },
            };
        }
        return .{ .err = h.unsupported_op(opname, e.name) };
    }
    fn set(p: *anyopaque, val: Value) void {
        _ = of(p).asEntity().data(val);
        _ = of(p).asEntity().matchv(val);
    }
    fn bytes(p: *anyopaque, slot: []const u8, opts: Value, ctrl: Value) Bytes {
        return xbytes(p, slot, opts, .{ .ctrl = ctrl });
    }
    fn put(p: *anyopaque, slot: []const u8, src: sdk.BinarySource, ctrl: Value) Same {
        return xput(p, slot, src, h.vnull(), .{ .ctrl = ctrl });
    }
    fn inactive(p: *anyopaque, slot: []const u8) [3]?*Err {
        const b = of(p).binary(slot);
        return .{ errOf(b.save("x", h.vnull(), .{})), errOf(b.stream(h.vnull(), .{})), errOf(b.open(h.vnull(), .{})) };
    }
    fn xbytes(p: *anyopaque, slot: []const u8, opts: Value, ctrl: Ctrl) Bytes {
        return switch (of(p).binary(slot).bytes(opts, ctrl)) {
            .err => |x| .{ .err = x },
            .ok => |b| .{ .ok = b },
        };
    }
    fn xput(p: *anyopaque, slot: []const u8, src: sdk.BinarySource, opts: Value, ctrl: Ctrl) Same {
        return same(p, of(p).binary(slot).put(src, opts, ctrl));
    }
    fn xstream(p: *anyopaque, slot: []const u8, opts: Value, ctrl: Ctrl) Stream {
        return switch (of(p).binary(slot).stream(opts, ctrl)) {
            .err => |x| .{ .err = x },
            .ok => |rs| .{ .ok = rs },
        };
    }
    fn xpipe(p: *anyopaque, slot: []const u8, sink: sdk.binary.Sink, opts: Value, ctrl: Ctrl) Same {
        return same(p, of(p).binary(slot).pipe(sink, opts, ctrl));
    }
    fn xsave(p: *anyopaque, slot: []const u8, path: []const u8, opts: Value, ctrl: Ctrl) Same {
        return same(p, of(p).binary(slot).save(path, opts, ctrl));
    }
    fn xsaveInto(p: *anyopaque, slot: []const u8, dir: []const u8, opts: Value, ctrl: Ctrl) Same {
        return same(p, of(p).binary(slot).save_into(dir, opts, ctrl));
    }
    fn xsaveResume(p: *anyopaque, slot: []const u8, path: []const u8, from: *const sdk.control.ResumeToken, opts: Value, ctrl: Ctrl) Same {
        return same(p, of(p).binary(slot).save_resume(path, from, opts, ctrl));
    }
    fn xtoken(p: *anyopaque, slot: []const u8, a: std.mem.Allocator) Token {
        return switch (of(p).binary(slot).token(a)) {
            .err => |x| .{ .err = x },
            .ok => |t| .{ .ok = t },
        };
    }
    fn xinfo(p: *anyopaque, slot: []const u8) ?sdk.control.TransferInfo {
        return switch (of(p).binary(slot).info()) {
            .ok => |i| i,
            .err => null,
        };
    }
    fn xinfoChecked(p: *anyopaque, slot: []const u8) ?*Err {
        return switch (of(p).binary(slot).info()) {
            .ok => null,
            .err => |x| x,
        };
    }
    fn same(p: *anyopaque, r: T.Result) Same {
        return switch (r) {
            .err => |x| .{ .err = x },
            .ok => |got| .{ .ok = got == of(p) },
        };
    }
    fn record(p: *anyopaque) Value {
        return of(p).asEntity().data(null);
    }
    fn make(client: *sdk.SDK) CodecEntity {
        return wrap(client.export_(h.vnull()));
    }
    fn wrap(e: *T) CodecEntity {
        return .{
            .ptr = @ptrCast(e),
            .op = op,
            .set = set,
            .record = record,
            .slots = &slots,
            .bytes = bytes,
            .put = put,
            .inactive = inactive,
            .xbytes = xbytes,
            .xput = xput,
            .xstream = xstream,
            .xpipe = xpipe,
            .xsave = xsave,
            .xsaveInto = xsaveInto,
            .xsaveResume = xsaveResume,
            .xtoken = xtoken,
            .xinfo = xinfo,
            .xinfoChecked = xinfoChecked,
        };
    }
};

const ent_file = struct {
    const T = @typeInfo(@typeInfo(@TypeOf(sdk.SDK.file)).@"fn".return_type.?).pointer.child;
    const slots = [_]SlotInfo{};
    fn of(p: *anyopaque) *T {
        return @ptrCast(@alignCast(p));
    }
    fn op(p: *anyopaque, opname: []const u8, args: Value, ctrl: Value, opwith: sdk.OpWith) Out {
        const e = of(p);
        if (std.mem.eql(u8, opname, "load")) {
            return switch (e.load_with(args, ctrl, opwith)) {
                .err => |x| .{ .err = x },
                .ok => |got| .{ .ok = got.asEntity().data(null) },
            };
        } else if (std.mem.eql(u8, opname, "create")) {
            return switch (e.create_with(args, ctrl, opwith)) {
                .err => |x| .{ .err = x },
                .ok => |got| .{ .ok = got.asEntity().data(null) },
            };
        } else if (std.mem.eql(u8, opname, "update")) {
            return switch (e.update_with(args, ctrl, opwith)) {
                .err => |x| .{ .err = x },
                .ok => |got| .{ .ok = got.asEntity().data(null) },
            };
        } else if (std.mem.eql(u8, opname, "patch")) {
            return switch (e.patch_with(args, ctrl, opwith)) {
                .err => |x| .{ .err = x },
                .ok => |got| .{ .ok = got.asEntity().data(null) },
            };
        }
        return .{ .err = h.unsupported_op(opname, e.name) };
    }
    fn set(p: *anyopaque, val: Value) void {
        _ = of(p).asEntity().data(val);
        _ = of(p).asEntity().matchv(val);
    }
    fn record(p: *anyopaque) Value {
        return of(p).asEntity().data(null);
    }
    fn make(client: *sdk.SDK) CodecEntity {
        return wrap(client.file(h.vnull()));
    }
    fn wrap(e: *T) CodecEntity {
        return .{
            .ptr = @ptrCast(e),
            .op = op,
            .set = set,
            .record = record,
            .slots = &slots,
        };
    }
};

pub fn entity(client: *sdk.SDK, name: []const u8) ?CodecEntity {
    if (std.mem.eql(u8, name, "export")) return ent_export_.make(client);
    if (std.mem.eql(u8, name, "file")) return ent_file.make(client);
    return null;
}
