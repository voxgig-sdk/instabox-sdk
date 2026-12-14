# Instabox Zig SDK Reference

Complete API reference for the Instabox Zig SDK.


## InstaboxSDK

### Constructor

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

const client = switch (sdk.InstaboxSDK.new(options)) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

Create a new SDK client instance. `options` is a `Value` map
(`h.vnull()` for none).

The keys `options` takes are listed under [Client options](#client-options).

### Static Functions

#### `test_sdk(testopts: Value, sdkopts: Value) *InstaboxSDK`

Create a test client with mock features active. Both arguments may be
`h.vnull()`.

```zig
const client = sdk.test_sdk(h.vnull(), h.vnull());
```


### Instance Methods

#### `activity_lease(entopts: Value) *ActivityLeaseEntity`

Create a new `ActivityLeaseEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `app(entopts: Value) *AppEntity`

Create a new `AppEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `app_template(entopts: Value) *AppTemplateEntity`

Create a new `AppTemplateEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `delivery(entopts: Value) *DeliveryEntity`

Create a new `DeliveryEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `exec_history_entry(entopts: Value) *ExecHistoryEntryEntity`

Create a new `ExecHistoryEntryEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `export_(entopts: Value) *ExportEntity`

Create a new `ExportEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `export_source(entopts: Value) *ExportSourceEntity`

Create a new `ExportSourceEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `feedback_report(entopts: Value) *FeedbackReportEntity`

Create a new `FeedbackReportEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `file(entopts: Value) *FileEntity`

Create a new `FileEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `github_job(entopts: Value) *GithubJobEntity`

Create a new `GithubJobEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `github_job_stat(entopts: Value) *GithubJobStatEntity`

Create a new `GithubJobStatEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `gpu_queue(entopts: Value) *GpuQueueEntity`

Create a new `GpuQueueEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `identity(entopts: Value) *IdentityEntity`

Create a new `IdentityEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `invite(entopts: Value) *InviteEntity`

Create a new `InviteEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `invite_code(entopts: Value) *InviteCodeEntity`

Create a new `InviteCodeEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `mac_queue(entopts: Value) *MacQueueEntity`

Create a new `MacQueueEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `machine(entopts: Value) *MachineEntity`

Create a new `MachineEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `machine_identity(entopts: Value) *MachineIdentityEntity`

Create a new `MachineIdentityEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `machine_log(entopts: Value) *MachineLogEntity`

Create a new `MachineLogEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `machine_metric(entopts: Value) *MachineMetricEntity`

Create a new `MachineMetricEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `machine_secret(entopts: Value) *MachineSecretEntity`

Create a new `MachineSecretEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `machine_vault(entopts: Value) *MachineVaultEntity`

Create a new `MachineVaultEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `me(entopts: Value) *MeEntity`

Create a new `MeEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `member(entopts: Value) *MemberEntity`

Create a new `MemberEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `oom_claim(entopts: Value) *OomClaimEntity`

Create a new `OomClaimEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `operation(entopts: Value) *OperationEntity`

Create a new `OperationEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `org(entopts: Value) *OrgEntity`

Create a new `OrgEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `port(entopts: Value) *PortEntity`

Create a new `PortEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `process(entopts: Value) *ProcessEntity`

Create a new `ProcessEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `secret(entopts: Value) *SecretEntity`

Create a new `SecretEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `secret_import(entopts: Value) *SecretImportEntity`

Create a new `SecretImportEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `snapshot(entopts: Value) *SnapshotEntity`

Create a new `SnapshotEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ssh_token(entopts: Value) *SshTokenEntity`

Create a new `SshTokenEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `template(entopts: Value) *TemplateEntity`

Create a new `TemplateEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `upload_url(entopts: Value) *UploadUrlEntity`

Create a new `UploadUrlEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `usage(entopts: Value) *UsageEntity`

Create a new `UsageEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `usage_machine(entopts: Value) *UsageMachineEntity`

Create a new `UsageMachineEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `webhook(entopts: Value) *WebhookEntity`

Create a new `WebhookEntity` instance. Pass `h.vnull()` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map() Value`

Return a deep copy of the current SDK options.

#### `get_utility() *Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs: Value) Value`

Make a direct HTTP request to any API endpoint. Returns a result `Value`
map with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure).
This escape hatch returns a map even on a non-2xx response — branch on
`h.get_bool(result, "ok")`.

**Parameters (`fetchargs` map keys):**

| Key | Value type | Description |
| --- | --- | --- |
| `path` | `string` | URL path with optional `{param}` placeholders. |
| `method` | `string` | HTTP method (default: `"GET"`). |
| `params` | `map` | Path parameter values. |
| `query` | `map` | Query string parameters. |
| `headers` | `map` | Request headers (merged with defaults). |
| `body` | `any` | Request body (maps are JSON-serialized). |

#### `prepare(fetchargs: Value) E!Value`

Prepare a fetch definition without sending. Returns the fetchdef (use
`catch`/`try` to handle the error union).


---

## ActivityLeaseEntity

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

```zig
const activity_lease = client.activity_lease(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `[]const u8` | Yes |  |
| `id` | `[]const u8` | Yes |  |
| `machineId` | `[]const u8` | Yes |  |
| `ttlSeconds` | `i64` | No | 30-3600 seconds; 0 or absent uses 300. |

### Operations

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.activity_lease(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("activity_lease_id") },
    .{ "machine_id", h.vstr("machine_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.activity_lease(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("activity_lease_id") }, .{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## AppEntity

The preparation status of the app a sandbox runs (null when it runs none).

```zig
const app = client.app(h.vnull());
```

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.app(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## AppTemplateEntity

A released app template the workspace can give a sandbox's app.

```zig
const app_template = client.app_template(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `authorGithub` | `[]const u8` | No |  |
| `authors` | `Value (array)` | No |  |
| `availableGpu` | `[]const u8` | No |  |
| `extras` | `Value (array)` | No |  |
| `gpus` | `Value (array)` | Yes |  |
| `id` | `[]const u8` | Yes |  |
| `installCount` | `i64` | No |  |
| `installScope` | `[]const u8` | No |  |
| `kind` | `[]const u8` | No |  |
| `recipeUrl` | `[]const u8` | No |  |
| `title` | `[]const u8` | Yes |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.app_template(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## DeliveryEntity

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

```zig
const delivery = client.delivery(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `attemptLog` | `Value (array)` | Yes |  |
| `attempts` | `i64` | Yes |  |
| `createdAt` | `[]const u8` | Yes |  |
| `eventId` | `[]const u8` | Yes |  |
| `eventType` | `[]const u8` | Yes |  |
| `id` | `[]const u8` | Yes |  |
| `lastAttemptAt` | `[]const u8` | No |  |
| `lastError` | `[]const u8` | No |  |
| `lastStatus` | `i64` | No |  |
| `nextAttemptAt` | `[]const u8` | No | Pending only. |
| `payload` | `Value (object)` | Yes | The body of every webhook request. |
| `retryable` | `bool` | Yes | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` | `[]const u8` | Yes |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `org_id`, `webhook_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.delivery(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }, .{ "webhook_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ExecHistoryEntryEntity

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

```zig
const exec_history_entry = client.exec_history_entry(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `[]const u8` | Yes | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | `[]const u8` | No | The request's `cwd` (absent: HOME). |
| `durationMs` | `i64` | Yes |  |
| `endedAt` | `[]const u8` | Yes |  |
| `exitCode` | `i64` | Yes | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | `[]const u8` | Yes | Command ID (`ex_…`). |
| `machineId` | `[]const u8` | Yes |  |
| `outputTruncated` | `bool` | Yes | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | `[]const u8` | No | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` | `[]const u8` | Yes |  |
| `status` | `[]const u8` | Yes | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | `[]const u8` | No | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | `i64` | Yes | Size of the stored stderr. |
| `stdout` | `[]const u8` | No | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | `i64` | Yes | Size of the stored stdout. |
| `streamed` | `bool` | Yes | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` | `bool` | Yes |  |
| `truncated` | `bool` | Yes | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | `i64` | Yes | The account that ran it. |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `machine_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.exec_history_entry(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.exec_history_entry(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("exec_history_entry_id") }, .{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ExportEntity

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

```zig
const export_ = client.export_(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `bytes` | `i64` | Yes | The archive's size, once ready. |
| `createdAt` | `[]const u8` | Yes |  |
| `error` | `[]const u8` | No |  |
| `expiresAt` | `[]const u8` | No | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | `[]const u8` | Yes | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `[]const u8` | Yes | `exp_...` |
| `machineId` | `[]const u8` | No |  |
| `name` | `[]const u8` | Yes | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` | `[]const u8` | Yes |  |
| `readyAt` | `[]const u8` | No |  |
| `requestedBy` | `i64` | No |  |
| `savedAt` | `[]const u8` | No | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | `[]const u8` | No | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` | `[]const u8` | No |  |
| `status` | `[]const u8` | Yes | `ready`: download it. |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.export_(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("export_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.export_(h.vnull()).create(h.jo(&.{
    .{ "org_id", h.vstr("example_org_id") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Files

This entity keeps file content in a binary slot beside its record. A slot's
bytes never enter `asEntity().data(null)`: they move through the slot's handle,
`export.binary("download")`, and each call of the handle is one run
of the entity's own operation on the slot's endpoint, so every pipeline
hook and every active feature applies to it.

| Slot | Read by | Written by | Media type |
| --- | --- | --- | --- |
| `download` | `load` |  | `application/gzip` |

#### Handle methods

| Method | Resolves to | Description |
| --- | --- | --- |
| `bytes(opts: Value, ctrl: control.BinaryCtrl)` | `union { ok: []const u8, err: *InstaboxError }` | The whole content, within `maxBuffer`. |
| `put(source: BinarySource, opts: Value, ctrl: control.BinaryCtrl)` | `EntResult` | Sends a source as the content, and resolves to the entity. |

`bytes()` reads the whole content into memory, within the client's `maxBuffer` option, and `put()` sends content held in memory.
The control, `ctrl`, is a `control.BinaryCtrl` (`.{}` for none): `.ctrl` is the operation's control map, whose `"signal"` is the call's cancellation.
A slot the entity does not have fails with `binary_slot_unknown`, and a
read or a write the slot does not offer with `binary_slot_direction`.

Read a slot:

```zig
const export = client.export_(h.vnull());
_ = export.asEntity().matchv(h.jo(&.{.{ "id", h.vstr("export_id") }}));

const content = switch (export.binary("download").bytes(h.vnull(), .{})) {
    .ok => |b| b,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
std.debug.print("{d} bytes\n", .{content.len});
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ExportSourceEntity

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

```zig
const export_source = client.export_source(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `dataSizeBytes` | `i64` | Yes | The size of its `/data` disk. |
| `export` | `Value (object)` | No | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | `bool` | No | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` | `[]const u8` | Yes |  |
| `kind` | `[]const u8` | Yes |  |
| `name` | `[]const u8` | Yes |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `org_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.export_source(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## FeedbackReportEntity

A feedback report, filed with the account's support ticket.

```zig
const feedback_report = client.feedback_report(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `area` | `[]const u8` | No |  |
| `client_version` | `[]const u8` | No |  |
| `command` | `[]const u8` | No |  |
| `component` | `[]const u8` | No |  |
| `detail` | `[]const u8` | No |  |
| `doc_ref` | `[]const u8` | No |  |
| `error` | `[]const u8` | No |  |
| `expected` | `[]const u8` | No |  |
| `id` | `[]const u8` | Yes |  |
| `os` | `[]const u8` | No |  |
| `sandbox` | `[]const u8` | No |  |
| `severity` | `[]const u8` | No |  |
| `status` | `[]const u8` | Yes |  |
| `ticket` | `Value (object)` | No |  |
| `title` | `[]const u8` | No |  |
| `type` | `[]const u8` | No |  |
| `workaround` | `[]const u8` | No |  |

### Field Usage by Operation

| Field | create |
| --- | --- |
| `area` | - |
| `client_version` | - |
| `command` | - |
| `component` | Yes |
| `detail` | Yes |
| `doc_ref` | - |
| `error` | - |
| `expected` | - |
| `id` | - |
| `os` | - |
| `sandbox` | - |
| `severity` | - |
| `status` | - |
| `ticket` | - |
| `title` | Yes |
| `type` | Yes |
| `workaround` | - |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.feedback_report(h.vnull()).create(h.jo(&.{
    .{ "component", h.vstr("example_component") }, // []const u8
    .{ "detail", h.vstr("example_detail") }, // []const u8
    .{ "title", h.vstr("example_title") }, // []const u8
    .{ "type", h.vstr("example_type") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## FileEntity

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

```zig
const file = client.file(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `binary` | `bool` | No | The file is not UTF-8 text; content is empty. |
| `content` | `[]const u8` | No | A text file's content (UTF-8). |
| `created` | `bool` | No | The file is new (201); false when it replaced one (200). |
| `entries` | `Value (array)` | No | A directory's entries, directories first, then by name. |
| `modTime` | `[]const u8` | No |  |
| `mode` | `[]const u8` | Yes | As ls -l, for example drwxr-xr-x. |
| `name` | `[]const u8` | No |  |
| `path` | `[]const u8` | No | The path read, with symbolic links resolved. |
| `sha256` | `[]const u8` | No | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | `i64` | Yes | Bytes; 0 for a directory. |
| `target` | `[]const u8` | No | A symbolic link's target, as stored. |
| `truncated` | `bool` | No | The directory has more entries, or the file more bytes, than returned. |
| `type` | `[]const u8` | No |  |

### Field Usage by Operation

| Field | load | list | update |
| --- | --- | --- | --- |
| `binary` | - | - | - |
| `content` | - | - | - |
| `created` | - | - | Yes |
| `entries` | - | - | - |
| `modTime` | Yes | Yes | - |
| `mode` | - | - | - |
| `name` | - | Yes | - |
| `path` | Yes | - | Yes |
| `sha256` | - | - | Yes |
| `size` | - | - | - |
| `target` | - | - | - |
| `truncated` | - | - | - |
| `type` | Yes | Yes | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `machine_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.file(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.file(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. `.ok` carries the updated entity.

```zig
switch (client.file(h.vnull()).update(h.jo(&.{
    .{ "machine_id", h.vstr("machine_id") },
    .{ "path", h.vstr("path") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

Sends its body unencoded, as `application/octet-stream`: pass it as `$body`, a string value holding the bytes.

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## GithubJobEntity

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

```zig
const github_job = client.github_job(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `actor` | `[]const u8` | No | The GitHub login that triggered its run; left out for a job recorded before it was. |
| `branch` | `[]const u8` | No | Its run's head branch; left out for a job recorded before it was. |
| `commit` | `[]const u8` | No | Its run's head commit SHA; left out for a job recorded before it was. |
| `completedAt` | `[]const u8` | No |  |
| `completionSource` | `[]const u8` | No | How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox… |
| `conclusion` | `[]const u8` | No | GitHub's conclusion once completed: success, failure, cancelled... |
| `createdAt` | `[]const u8` | Yes | When GitHub queued it. |
| `id` | `i64` | Yes | The GitHub workflow job ID. |
| `job` | `[]const u8` | No |  |
| `labels` | `Value (array)` | Yes | The job's runs-on labels. |
| `machineId` | `[]const u8` | No | The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box. |
| `ranOn` | `[]const u8` | No | The runner GitHub ran the job on. |
| `readyAt` | `[]const u8` | No | When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt). |
| `reason` | `[]const u8` | No | Why the job waits, was refused or failed. |
| `repo` | `[]const u8` | Yes | owner/name |
| `size` | `[]const u8` | No | The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them. |
| `snapshot` | `[]const u8` | No | The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g. |
| `startedAt` | `[]const u8` | No | When a runner took it; the wait is from createdAt. |
| `state` | `[]const u8` | Yes |  |
| `wait` | `[]const u8` | No | What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it… |
| `workflow` | `[]const u8` | No |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `org_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.github_job(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.github_job(h.vnull()).load(h.jo(&.{.{ "id", h.vnum(1) }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## GithubJobStatEntity

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

```zig
const github_job_stat = client.github_job_stat(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `buckets` | `Value (array)` | No | With step: every step from from, oldest first. |
| `bySize` | `Value (array)` | Yes | Each size with jobs, small to large. |
| `days` | `i64` | Yes | How many days, today included. |
| `jobs` | `i64` | Yes | Jobs queued. |
| `passed` | `i64` | Yes | Of those, jobs with conclusion `success`. |
| `perDay` | `Value (array)` | Yes | Every day, oldest first. |
| `ran` | `i64` | Yes | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | `Value (object)` | No | Seconds from a runner taking the job to its end. |
| `step` | `i64` | No | The step asked for, in seconds. |
| `wait` | `Value (object)` | No | Seconds from queued to a runner taking the job. |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.github_job_stat(h.vnull()).load(h.jo(&.{.{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## GpuQueueEntity

A request waiting in the queue for a GPU sandbox; remove cancels it.

```zig
const gpu_queue = client.gpu_queue(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cancelling` | `bool` | No | As in `MachineQueue`. |
| `enqueuedAt` | `[]const u8` | Yes |  |
| `expiresAt` | `[]const u8` | Yes |  |
| `gpuType` | `[]const u8` | Yes |  |
| `gpus` | `i64` | Yes |  |
| `id` | `[]const u8` | Yes |  |
| `kind` | `[]const u8` | Yes | As in `MachineQueue`. |
| `machineId` | `[]const u8` | Yes |  |
| `machineName` | `[]const u8` | No | The sandbox's name; absent once it is deleted. |
| `orgId` | `[]const u8` | Yes |  |
| `position` | `i64` | No | As in `MachineQueue`; absent unless queued. |
| `reason` | `[]const u8` | No | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | `[]const u8` | No | When the entry ended; absent while live. |
| `state` | `[]const u8` | Yes | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.gpu_queue(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.gpu_queue(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("gpu_queue_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## IdentityEntity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

```zig
const identity = client.identity(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `audience` | `[]const u8` | Yes | The tokens' aud claim. |
| `claimMetadata` | `Value (array)` | Yes | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` | `[]const u8` | Yes |  |
| `header` | `[]const u8` | Yes | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | `Value (array)` | Yes | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` | `[]const u8` | Yes |  |
| `name` | `[]const u8` | Yes | A machine identity's name, unique within an org. |
| `orgId` | `[]const u8` | Yes |  |
| `updatedAt` | `[]const u8` | Yes |  |
| `version` | `i64` | Yes |  |

### Field Usage by Operation

| Field | list | update | remove |
| --- | --- | --- | --- |
| `audience` | - | - | - |
| `claimMetadata` | - | Yes | - |
| `createdAt` | - | - | - |
| `header` | - | Yes | - |
| `hosts` | - | - | - |
| `id` | - | - | - |
| `name` | - | - | - |
| `orgId` | - | - | - |
| `updatedAt` | - | - | - |
| `version` | - | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `org_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.identity(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.identity(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("identity_id") },
    .{ "org_id", h.vstr("org_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.identity(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("identity_id") }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## InviteEntity

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

```zig
const invite = client.invite(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `[]const u8` | Yes |  |
| `createdBy` | `i64` | Yes |  |
| `email` | `[]const u8` | No | Where the invite was emailed, lowercased. |
| `expiresAt` | `[]const u8` | Yes |  |
| `id` | `[]const u8` | Yes |  |
| `orgId` | `[]const u8` | Yes |  |
| `redeemedAt` | `[]const u8` | No |  |
| `redeemedBy` | `i64` | No |  |
| `revokedAt` | `[]const u8` | No |  |
| `role` | `[]const u8` | Yes | The role the invitee joins with (default member). |

### Field Usage by Operation

| Field | list | create | remove |
| --- | --- | --- | --- |
| `createdAt` | - | - | - |
| `createdBy` | - | - | - |
| `email` | - | Yes | - |
| `expiresAt` | - | - | - |
| `id` | - | - | - |
| `orgId` | - | - | - |
| `redeemedAt` | - | - | - |
| `redeemedBy` | - | - | - |
| `revokedAt` | - | - | - |
| `role` | - | Yes | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `org_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.invite(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.invite(h.vnull()).create(h.jo(&.{
    .{ "org_id", h.vstr("example_org_id") }, // []const u8
    .{ "email", h.vstr("example_email") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.invite(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("invite_id") }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## InviteCodeEntity

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

```zig
const invite_code = client.invite_code(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `code` | `[]const u8` | Yes | The code to hand out. |
| `createdAt` | `[]const u8` | Yes |  |
| `maxUses` | `i64` | Yes | How many people the workspace's codes let in together. |
| `redeemers` | `Value (array)` | Yes | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `[]const u8` | Yes | `used`: nobody else can join with it. |
| `useCount` | `i64` | Yes | How many people joined with any of the workspace's codes. |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.invite_code(h.vnull()).load(h.jo(&.{.{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MacQueueEntity

A request waiting for a Mac sandbox; remove cancels it.

```zig
const mac_queue = client.mac_queue(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `[]const u8` | No |  |

### Operations

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.mac_queue(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("mac_queue_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MachineEntity

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

```zig
const machine = client.machine(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `abuseLock` | `Value (object)` | No | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | `bool` | No | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | `Value (array)` | No | Optional services to start for the selected app template. |
| `appTemplateId` | `[]const u8` | No | A released app template from the Dashboard catalog. |
| `apply` | `[]const u8` | No | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | `Value` | No | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | `i64` | No | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | `Value` | Yes | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | `[]const u8` | No | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `bool` | No | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | `Value (object)` | No | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `[]const u8` | No | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | `Value` | Yes | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` | `[]const u8` | Yes |  |
| `createdByApp` | `Value (object)` | No | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | `i64` | No | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | `Value` | No | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | `[]const u8` | Yes | Default: running. |
| `directSecrets` | `Value (array)` | No | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | `bool` | No | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | `Value (object)` | No | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | `Value (array)` | No | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | `Value (array)` | No | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` | `Value` | No |  |
| `failFast` | `bool` | No | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | `bool` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `[]const u8` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | `bool` | No | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | `[]const u8` | No | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | `i64` | No | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | `[]const u8` | Yes | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` | `[]const u8` | Yes |  |
| `identities` | `Value (array)` | No | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | `Value` | No | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | `[]const u8` | No | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` | `Value (object)` | No |  |
| `lastOom` | `Value (object)` | No | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | `Value` | No | The Mac lease a macOS sandbox runs under. |
| `machine` | `Value` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `[]const u8` | No |  |
| `maxRunMinutes` | `i64` | Yes | Maximum continuous runtime in minutes. |
| `memMiB` | `i64` | No | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | `Value (object)` | Yes | String labels. |
| `model` | `[]const u8` | No | Ignored: every Mac is the same. |
| `name` | `[]const u8` | Yes | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | `Value (object)` | No | The sandbox's outbound network policy. |
| `oomKills` | `i64` | No | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | `Value` | Yes | The active operation, if any. |
| `orgId` | `[]const u8` | Yes | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | `i64` | No | Storage (`/data`) size in GiB. |
| `phase` | `[]const u8` | No | Free text progress, e.g. |
| `pool` | `[]const u8` | No | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | `Value (object)` | No | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | `[]const u8` | No | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | `i64` | Yes | Increases with each accepted change. |
| `rootDiskGiB` | `i64` | No | System files size in GiB. |
| `runStartedAt` | `Value` | Yes | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` | `Value (object)` | Yes |  |
| `scheduledAt` | `[]const u8` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | `Value` | No | Proxy Secrets from this org. |
| `snapshot` | `Value (object)` | No |  |
| `snapshotId` | `[]const u8` | No | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | `Value (object)` | Yes | A sandbox's size. |
| `state` | `[]const u8` | Yes | `succeeded` and `failed` are terminal. |
| `storage` | `Value (object)` | Yes | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | `bool` | No | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` | `Value (object)` | Yes |  |
| `templateId` | `[]const u8` | No | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | `[]const u8` | No | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | `[]const u8` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Value` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `[]const u8` | No |  |
| `updatedAt` | `[]const u8` | Yes |  |
| `vault` | `bool` | Yes | Whether legacy Vault delivery is enabled. |
| `vcpus` | `i64` | No | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `abuseLock` | - | - | - | - | - |
| `acceptMinimumLease` | - | - | - | - | - |
| `appServices` | - | - | - | - | - |
| `appTemplateId` | - | - | - | - | - |
| `apply` | - | - | - | - | - |
| `archiveAt` | - | - | - | - | - |
| `archiveSeconds` | - | - | - | - | - |
| `autoSuspendAfterSeconds` | - | - | Yes | Yes | - |
| `autoSuspendedAt` | - | - | - | - | - |
| `cancelScheduled` | - | - | - | - | - |
| `ciJob` | - | - | - | - | - |
| `cooldownReason` | - | - | - | - | - |
| `cooldownUntil` | - | - | - | - | - |
| `createdAt` | - | - | - | - | - |
| `createdByApp` | - | - | - | - | - |
| `deleteAfterSeconds` | - | - | - | - | - |
| `deleteAt` | - | - | - | - | - |
| `desiredState` | - | - | Yes | - | - |
| `directSecrets` | - | - | - | - | - |
| `earlyAllowanceEnded` | - | - | - | - | - |
| `env` | - | - | - | - | - |
| `envNames` | - | - | - | - | - |
| `envSecrets` | - | - | - | - | - |
| `error` | - | - | Yes | - | - |
| `failFast` | - | - | - | - | - |
| `forkInherited` | - | - | - | - | - |
| `forkMade` | - | - | - | - | - |
| `free` | - | - | - | - | - |
| `gpu` | - | - | - | - | - |
| `gpuRuntimeExpiredMinutes` | - | - | - | - | - |
| `guestUser` | - | - | Yes | - | - |
| `id` | - | - | - | - | - |
| `identities` | - | - | - | - | - |
| `image` | - | - | - | - | - |
| `imageId` | - | - | - | - | - |
| `lastError` | - | - | - | - | - |
| `lastOom` | - | - | - | - | - |
| `lease` | - | - | - | - | - |
| `machine` | - | - | - | - | - |
| `machineId` | - | - | Yes | - | - |
| `maxRunMinutes` | - | - | Yes | Yes | - |
| `memMiB` | - | - | - | - | - |
| `metadata` | - | - | Yes | Yes | - |
| `model` | - | - | - | - | - |
| `name` | - | - | Yes | Yes | - |
| `networkPolicy` | - | - | - | - | - |
| `oomKills` | - | - | - | - | - |
| `operationId` | - | - | - | - | - |
| `orgId` | - | - | Yes | - | - |
| `persistentDiskGiB` | - | - | - | - | - |
| `phase` | - | - | - | - | - |
| `pool` | - | - | - | - | - |
| `queue` | - | - | - | - | - |
| `readyAt` | - | - | - | - | - |
| `revision` | - | - | - | - | - |
| `rootDiskGiB` | - | - | - | - | - |
| `runStartedAt` | - | - | - | - | - |
| `runtime` | - | - | - | - | - |
| `scheduledAt` | - | - | - | - | - |
| `secrets` | - | - | - | - | - |
| `snapshot` | - | - | - | - | - |
| `snapshotId` | - | - | - | - | - |
| `spec` | - | - | - | - | - |
| `state` | - | - | - | - | - |
| `storage` | - | - | - | - | - |
| `suspendable` | - | - | - | - | - |
| `template` | - | - | - | - | - |
| `templateId` | - | - | - | - | - |
| `templateVersion` | - | - | - | - | - |
| `trigger` | - | - | - | - | - |
| `twin` | - | - | - | - | - |
| `type` | - | - | Yes | - | - |
| `updatedAt` | - | - | - | - | - |
| `vault` | - | - | Yes | Yes | - |
| `vcpus` | - | - | - | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.machine(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.machine(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.machine(h.vnull()).create(h.jo(&.{
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.machine(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("machine_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.machine(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MachineIdentityEntity

Which of the workspace's machine identities a sandbox uses.

```zig
const machine_identity = client.machine_identity(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `identities` | `Value (array)` | Yes |  |
| `items` | `Value (array)` | Yes |  |
| `state` | `[]const u8` | Yes | none: no selection. |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.machine_identity(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. `.ok` carries the updated entity.

```zig
switch (client.machine_identity(h.vnull()).update(h.jo(&.{
    .{ "machine_id", h.vstr("machine_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MachineLogEntity

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

```zig
const machine_log = client.machine_log(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `console` | `[]const u8` | Yes | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `bool` | No | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | `bool` | No | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | `[]const u8` | No | Why there is no console output, e.g. |
| `cursor` | `i64` | Yes | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` | `[]const u8` | Yes |  |
| `operations` | `Value (array)` | Yes | The last 20 operations, oldest first. |
| `state` | `[]const u8` | Yes | The sandbox's state, as on Machine. |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.machine_log(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MachineMetricEntity

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

```zig
const machine_metric = client.machine_metric(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cpuCount` | `i64` | Yes | vCPUs. |
| `cpuUsedPct` | `f64` | Yes | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | `f64` | No | Storage reads, bytes per second over 90 s. |
| `diskTotal` | `i64` | Yes | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `i64` | No | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | `f64` | No | Storage writes, bytes per second over 90 s. |
| `gpuCount` | `i64` | No | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | `i64` | No | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | `i64` | No | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | `f64` | No | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | `i64` | Yes | Memory size. |
| `memUsed` | `i64` | Yes | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | `f64` | No | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | `f64` | No | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` | `[]const u8` | Yes |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `machine_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.machine_metric(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MachineSecretEntity

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

```zig
const machine_secret = client.machine_secret(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `directSecrets` | `Value (array)` | Yes | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | `Value (array)` | Yes | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | `Value (object)` | No | Managed environment and public CA installation. |
| `items` | `Value (array)` | Yes | Effective selected Secrets, including proxy all. |
| `proxy` | `Value (object)` | No | Last node acknowledgement, not continuous health. |
| `secrets` | `Value` | Yes | Proxy selection only. |
| `usage` | `Value (array)` | No | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | `i64` | Yes | Version of this sandbox's selection configuration. |

### Field Usage by Operation

| Field | load | create | update |
| --- | --- | --- | --- |
| `directSecrets` | - | - | Yes |
| `envSecrets` | - | - | Yes |
| `guest` | - | - | - |
| `items` | - | - | - |
| `proxy` | - | - | - |
| `secrets` | - | - | Yes |
| `usage` | - | - | - |
| `version` | - | - | - |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.machine_secret(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.machine_secret(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "directSecrets", h.olist() }, // Value (array)
    .{ "envSecrets", h.olist() }, // Value (array)
    .{ "items", h.olist() }, // Value (array)
    .{ "secrets", h.vstr("example_secrets") }, // Value
    .{ "version", h.vnum(1) }, // i64
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. `.ok` carries the updated entity.

```zig
switch (client.machine_secret(h.vnull()).update(h.jo(&.{
    .{ "machine_id", h.vstr("machine_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MachineVaultEntity

What the Vault writes into a sandbox; update writes the current items into it now.

```zig
const machine_vault = client.machine_vault(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `applied` | `Value` | No | The last write into the machine; null: none yet. |
| `at` | `[]const u8` | No |  |
| `enabled` | `bool` | No | The machine takes the Vault. |
| `env` | `Value (array)` | No | The variables exported. |
| `error` | `[]const u8` | No | Why the write failed, when it did. |
| `files` | `Value (array)` | No | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | `Value (array)` | No | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | `Value (array)` | No | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | `Value (array)` | No | Files of an earlier write removed because they no longer apply. |

### Field Usage by Operation

| Field | load | update |
| --- | --- | --- |
| `applied` | Yes | - |
| `at` | - | Yes |
| `enabled` | Yes | - |
| `env` | - | Yes |
| `error` | - | - |
| `files` | - | Yes |
| `items` | Yes | - |
| `kept` | - | - |
| `removed` | - | - |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.machine_vault(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. `.ok` carries the updated entity.

```zig
switch (client.machine_vault(h.vnull()).update(h.jo(&.{
    .{ "machine_id", h.vstr("machine_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MeEntity

The account the key belongs to, with the sandbox sizes it gets.

```zig
const me = client.me(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `activated` | `bool` | No | This account passed the invite gate (admins always have). |
| `admin` | `bool` | No | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | `[]const u8` | No | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | `Value (array)` | No | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | `bool` | No | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` | `[]const u8` | No |  |
| `billingEnabled` | `bool` | No | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | `[]const u8` | No | Browser sessions only. |
| `directSecretRefs` | `bool` | No | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | `bool` | No | An administrator disabled the account. |
| `diskResize` | `[]const u8` | No | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | `[]const u8` | No | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | `bool` | No | This server emails workspace invites (server.json `email`). |
| `exportOnly` | `bool` | No | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | `i64` | No | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | `Value (array)` | No | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | `bool` | No | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | `[]const u8` | No | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | `[]const u8` | Yes | GitHub login at last sign-in (display only). |
| `macQueue` | `bool` | No | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | `bool` | No | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | `bool` | No | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | `bool` | No | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` | `[]const u8` | No |  |
| `networkPolicy` | `bool` | No | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | `bool` | No | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | `Value` | No | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | `[]const u8` | No | Set for a workspace API key: its workspace. |
| `paidActivation` | `bool` | No | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | `Value (array)` | No | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | `bool` | No | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | `[]const u8` | No | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | `i64` | Yes | Instabox user ID. |
| `waitlist` | `Value (object)` | No | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | `bool` | No | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | `Value (array)` | No | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.me(h.vnull()).load(h.vnull(), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## MemberEntity

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

```zig
const member = client.member(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `[]const u8` | Yes | When they joined. |
| `email` | `[]const u8` | No | Verified email, when available. |
| `id` | `[]const u8` | No |  |
| `login` | `[]const u8` | Yes |  |
| `role` | `[]const u8` | Yes |  |
| `userId` | `i64` | Yes |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `org_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.member(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.member(h.vnull()).update(h.jo(&.{
    .{ "id", h.vnum(1) },
    .{ "org_id", h.vstr("org_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.member(h.vnull()).remove(h.jo(&.{.{ "id", h.vnum(1) }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## OomClaimEntity

The newest out-of-memory kill of a background job's processes in a sandbox.

```zig
const oom_claim = client.oom_claim(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `anonRssBytes` | `i64` | Yes | The anonymous part of rssBytes. |
| `at` | `[]const u8` | Yes | When it was killed (to about a second). |
| `bootId` | `[]const u8` | No | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | `bool` | Yes | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` | `i64` | Yes |  |
| `process` | `[]const u8` | Yes | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | `i64` | Yes | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | `i64` | No | The killed process's user ID, when the kernel logged it. |

### Field Usage by Operation

| Field | create |
| --- | --- |
| `anonRssBytes` | - |
| `at` | - |
| `bootId` | Yes |
| `cgroup` | - |
| `pid` | - |
| `process` | - |
| `rssBytes` | - |
| `uid` | - |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.oom_claim(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "bootId", h.vstr("example_bootId") }, // []const u8
    .{ "cgroup", h.vbool(true) }, // bool
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## OperationEntity

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

```zig
const operation = client.operation(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `[]const u8` | Yes |  |
| `error` | `Value` | Yes |  |
| `forkInherited` | `bool` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `[]const u8` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` | `[]const u8` | Yes |  |
| `machine` | `Value` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `[]const u8` | Yes |  |
| `phase` | `[]const u8` | No | Free text progress, e.g. |
| `scheduledAt` | `[]const u8` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `[]const u8` | Yes | `succeeded` and `failed` are terminal. |
| `trigger` | `[]const u8` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Value` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `[]const u8` | Yes |  |
| `updatedAt` | `[]const u8` | Yes |  |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.operation(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("operation_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## OrgEntity

A workspace (an org) you belong to, with its limits and this month's usage.

```zig
const org = client.org(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allowedSpecs` | `Value (array)` | No | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | `Value (object)` | No | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | `[]const u8` | No | Set while a workspace has no card on file. |
| `createdAt` | `[]const u8` | Yes |  |
| `disabledAt` | `[]const u8` | No | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` | `[]const u8` | Yes |  |
| `kind` | `[]const u8` | Yes | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` | `Value (object)` | No |  |
| `name` | `[]const u8` | Yes |  |
| `personal` | `bool` | Yes | `kind` is `personal`. |
| `purgeAt` | `[]const u8` | No | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | `[]const u8` | No | Your role in the org. |
| `tier` | `[]const u8` | Yes |  |
| `usage` | `Value (object)` | No | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.org(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.org(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.org(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("org_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## PortEntity

An HTTP port of a sandbox given an HTTPS URL, public or private.

```zig
const port = client.port(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `access` | `[]const u8` | Yes | `public`: anyone with the URL. |
| `address` | `[]const u8` | No | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` | `[]const u8` | Yes |  |
| `expiresAt` | `Value` | No | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | `[]const u8` | Yes | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` | `[]const u8` | Yes |  |
| `name` | `[]const u8` | Yes | Omitted: the current name, or "Port N" for a new port. |
| `port` | `i64` | Yes | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `[]const u8` | No | `http`: an HTTPS URL. |
| `rotateToken` | `bool` | No | With a private port: a new token, returned in the response; connections that used the old one close. |
| `token` | `[]const u8` | No | A private port's token (`ibp_...`), only in the publish response that created or rotated it. |
| `tokenUrl` | `[]const u8` | No | `url` with `?_token=<token>`: the link to share. |
| `url` | `[]const u8` | Yes | `https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`. |

### Field Usage by Operation

| Field | list | create | remove |
| --- | --- | --- | --- |
| `access` | - | Yes | - |
| `address` | - | - | - |
| `createdAt` | - | - | - |
| `expiresAt` | - | - | - |
| `id` | - | - | - |
| `machineId` | - | - | - |
| `name` | - | Yes | - |
| `port` | - | - | - |
| `protocol` | - | - | - |
| `rotateToken` | - | - | - |
| `token` | - | - | - |
| `tokenUrl` | - | - | - |
| `url` | - | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.port(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.port(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "port", h.vnum(1) }, // i64
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.port(h.vnull()).remove(h.jo(&.{.{ "id", h.vnum(1) }, .{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## ProcessEntity

A process in a sandbox, live or as last seen.

```zig
const process = client.process(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `[]const u8` | Yes | The full command line. |
| `cpuPercent` | `f64` | Yes |  |
| `elapsedSeconds` | `i64` | Yes |  |
| `memPercent` | `f64` | Yes |  |
| `pid` | `i64` | Yes |  |
| `ppid` | `i64` | Yes |  |
| `user` | `[]const u8` | Yes |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `machine_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.process(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## SecretEntity

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

```zig
const secret = client.secret(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `[]const u8` | Yes |  |
| `delivery` | `[]const u8` | Yes | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `Value (array)` | Yes | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | `[]const u8` | Yes | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | `[]const u8` | Yes | A unique environment variable name within an org. |
| `orgId` | `[]const u8` | Yes |  |
| `size` | `i64` | Yes | Raw value size in bytes. |
| `updatedAt` | `[]const u8` | Yes |  |
| `value` | `[]const u8` | No | UTF-8 text without NUL, at most 65536 bytes. |
| `version` | `i64` | Yes |  |

### Field Usage by Operation

| Field | list | update | remove |
| --- | --- | --- | --- |
| `createdAt` | - | - | - |
| `delivery` | - | - | - |
| `hosts` | - | Yes | - |
| `id` | - | - | - |
| `name` | - | - | - |
| `orgId` | - | - | - |
| `size` | - | - | - |
| `updatedAt` | - | - | - |
| `value` | - | Yes | - |
| `version` | - | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `org_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.secret(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.secret(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("secret_id") },
    .{ "org_id", h.vstr("org_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.secret(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("secret_id") }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## SecretImportEntity

A batch of workspace secrets created or replaced in one call.

```zig
const secret_import = client.secret_import(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `delivery` | `[]const u8` | No | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `Value (array)` | No | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` | `Value (array)` | Yes |  |
| `values` | `Value (object)` | No | Names and values to replace atomically; omitted names stay unchanged. |

### Field Usage by Operation

| Field | create |
| --- | --- |
| `delivery` | Yes |
| `hosts` | - |
| `items` | - |
| `values` | Yes |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.secret_import(h.vnull()).create(h.jo(&.{
    .{ "org_id", h.vstr("example_org_id") }, // []const u8
    .{ "delivery", h.vstr("example_delivery") }, // []const u8
    .{ "values", h.omap() }, // Value (object)
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## SnapshotEntity

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

```zig
const snapshot = client.snapshot(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `[]const u8` | Yes |  |
| `dataSizeBytes` | `i64` | No | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | `Value` | No | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` | `[]const u8` | No |  |
| `error` | `[]const u8` | No | Why a `failed` snapshot failed. |
| `exclusiveBytes` | `i64` | No | No longer computed; servers leave it out. |
| `forFork` | `bool` | No | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | `[]const u8` | No | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `[]const u8` | Yes | `sn_...` (`im_...` for older snapshots). |
| `name` | `[]const u8` | Yes | Unique among the org's live snapshots. |
| `orgId` | `[]const u8` | Yes | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | `[]const u8` | No | When the visibility became community or official. |
| `publisherLogin` | `[]const u8` | No | Who shared or published it. |
| `rootOnly` | `bool` | No | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | `i64` | Yes | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | `bool` | No | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` | `[]const u8` | Yes |  |
| `sourceSnapshotSeq` | `i64` | Yes | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `[]const u8` | Yes | `ready` can be used. |
| `template` | `Value (object)` | Yes |  |
| `visibility` | `[]const u8` | No | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.snapshot(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.snapshot(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("snapshot_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.snapshot(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "name", h.vstr("example_name") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.snapshot(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("snapshot_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## SshTokenEntity

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

```zig
const ssh_token = client.ssh_token(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `background` | `bool` | No | True for a background token. |
| `backgroundActive` | `bool` | No | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `[]const u8` | No | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` | `[]const u8` | No |  |
| `expiresAt` | `[]const u8` | No | Absent: the token does not expire (`noExpiry`). |
| `host` | `[]const u8` | No | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | `[]const u8` | No | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | `[]const u8` | Yes | Connection ID (`cn_…`) of the token's grant. |
| `machineId` | `[]const u8` | No |  |
| `moshCommand` | `[]const u8` | No | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | `[]const u8` | Yes | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | `bool` | No | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` | `i64` | No |  |
| `revokedAt` | `[]const u8` | No |  |
| `token` | `[]const u8` | No | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | `i64` | No | Default 604800 (7 days), max 2592000 (30 days). |

### Field Usage by Operation

| Field | list | create | remove |
| --- | --- | --- | --- |
| `background` | - | - | - |
| `backgroundActive` | - | - | - |
| `command` | - | Yes | - |
| `createdAt` | Yes | - | - |
| `expiresAt` | - | - | - |
| `host` | - | Yes | - |
| `hostKeyFingerprint` | - | Yes | - |
| `id` | - | - | - |
| `machineId` | - | Yes | - |
| `moshCommand` | - | - | - |
| `name` | - | Yes | - |
| `noExpiry` | - | - | - |
| `port` | - | Yes | - |
| `revokedAt` | - | - | - |
| `token` | - | Yes | - |
| `ttlSeconds` | - | - | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `machine_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.ssh_token(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.ssh_token(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.ssh_token(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("ssh_token_id") }, .{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## TemplateEntity

A template a sandbox can be created from.

```zig
const template = client.template(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `arch` | `[]const u8` | Yes |  |
| `capabilities` | `Value (array)` | No | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | `bool` | No | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | `bool` | No | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | `Value (object)` | Yes | A sandbox's size. |
| `description` | `[]const u8` | No |  |
| `digest` | `[]const u8` | Yes | sha256:<rootfs sha> |
| `gpu` | `bool` | No | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | `[]const u8` | No | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | `Value (array)` | No | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | `bool` | No | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` | `[]const u8` | Yes |  |
| `kernel` | `[]const u8` | No | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | `bool` | No | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | `Value` | No | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | `[]const u8` | No | The template's guest OS. |
| `ownSize` | `bool` | No | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | `[]const u8` | No | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | `bool` | No | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | `Value (array)` | No | The sizes `preboot` applies to. |
| `restricted` | `bool` | No | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | `Value (object)` | No | Software baked into the template, e.g. |
| `sizes` | `Value (array)` | No | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | `bool` | No | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` | `[]const u8` | Yes |  |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.template(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## UploadUrlEntity

A short-lived signed URL that uploads one file into a sandbox.

```zig
const upload_url = client.upload_url(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `[]const u8` | Yes |  |
| `expiresInSeconds` | `i64` | No | Lifetime; default 900. |
| `maxBytes` | `i64` | Yes | The largest body the URL takes (5 GiB). |
| `method` | `[]const u8` | Yes |  |
| `mode` | `[]const u8` | No | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | `bool` | No | Create missing parent directories. |
| `path` | `[]const u8` | Yes | Absolute path of the file to write. |
| `url` | `[]const u8` | Yes | PUT the file's raw bytes here; it carries its own credential. |

### Operations

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.upload_url(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "path", h.vstr("example_path") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## UsageEntity

The account's storage use, limits, this month's cost and credit balance.

```zig
const usage = client.usage(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allocatedDiskGiB` | `i64` | No | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | `Value` | Yes | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | `Value` | No | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | `i64` | Yes | No longer computed: always 0. |
| `images` | `i64` | Yes | Deprecated: `snapshots` (same value). |
| `limits` | `Value (object)` | Yes | Your limits. |
| `logicalBytes` | `i64` | Yes | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | `i64` | Yes | Your sandboxes, in any state. |
| `org` | `Value` | No | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | `i64` | Yes | Your snapshots. |
| `storage` | `Value` | No | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | `i64` | Yes | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

### Operations

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.usage(h.vnull()).load(h.vnull(), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## UsageMachineEntity

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

```zig
const usage_machine = client.usage_machine(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `computeUSD` | `f64` | Yes | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | `[]const u8` | No | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | `i64` | Yes | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | `f64` | Yes | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | `i64` | Yes | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | `f64` | Yes | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | `bool` | Yes | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | `i64` | No | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | `[]const u8` | No | Their GPU type; absent without one. |
| `gpuUSD` | `f64` | No | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | `i64` | No | The sandbox's GPUs; absent without one. |
| `id` | `[]const u8` | Yes |  |
| `memGiBSeconds` | `f64` | Yes | Memory GiB times running seconds. |
| `metadata` | `Value (object)` | Yes | The sandbox's metadata; `{}` without any. |
| `name` | `Value` | Yes | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | `i64` | Yes | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | `i64` | Yes | vCPUs times running seconds. |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match is optional — pass `h.vnull()` to list all records. `.ok` is a slice of entities, one per record.

```zig
switch (client.usage_machine(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## WebhookEntity

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

```zig
const webhook = client.webhook(h.vnull());
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `[]const u8` | Yes |  |
| `description` | `[]const u8` | Yes |  |
| `disabledReason` | `[]const u8` | No | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` | `bool` | Yes |  |
| `events` | `Value (array)` | Yes |  |
| `failingSince` | `[]const u8` | No | The first failed attempt since the last success. |
| `id` | `[]const u8` | Yes |  |
| `orgId` | `[]const u8` | Yes |  |
| `secret` | `[]const u8` | No | The signing secret (`whsec_` + base64 key), only in the responses of create and rotate. |
| `updatedAt` | `[]const u8` | Yes |  |
| `url` | `[]const u8` | Yes |  |

### Field Usage by Operation

| Field | load | list | create | update | remove |
| --- | --- | --- | --- | --- | --- |
| `createdAt` | - | - | - | - | - |
| `description` | - | - | Yes | Yes | - |
| `disabledReason` | - | - | - | - | - |
| `enabled` | - | - | Yes | Yes | - |
| `events` | - | - | - | Yes | - |
| `failingSince` | - | - | - | - | - |
| `id` | - | - | - | - | - |
| `orgId` | - | - | - | - | - |
| `secret` | - | - | - | - | - |
| `updatedAt` | - | - | - | - | - |
| `url` | - | - | - | Yes | - |

### Operations

#### `list(reqmatch: Value, ctrl: Value) EntListResult`

List entities matching the given criteria. The match must include `org_id`. `.ok` is a slice of entities, one per record.

```zig
switch (client.webhook(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |results| {
        for (results) |result| {
            std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### `load(reqmatch: Value, ctrl: Value) EntResult`

Load a single entity matching the given criteria. `.ok` carries the entity, whose record `asEntity().data(null)` reads, and `.err` the branded error.

```zig
switch (client.webhook(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("webhook_id") }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### `create(reqdata: Value, ctrl: Value) EntResult`

Create a new entity with the given data. `.ok` carries the created entity.

```zig
switch (client.webhook(h.vnull()).create(h.jo(&.{
    .{ "org_id", h.vstr("example_org_id") }, // []const u8
    .{ "events", h.olist() }, // Value (array)
    .{ "url", h.vstr("example_url") }, // []const u8
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### `update(reqdata: Value, ctrl: Value) EntResult`

Update an existing entity. The data must include the entity `id`. `.ok` carries the updated entity.

```zig
switch (client.webhook(h.vnull()).update(h.jo(&.{
    .{ "id", h.vstr("webhook_id") },
    .{ "org_id", h.vstr("org_id") },
    // Fields to update
}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}
```

#### `remove(reqmatch: Value, ctrl: Value) EntResult`

Remove the entity matching the given criteria. `.ok` carries the entity, marked as deleted, and `.err` the branded error.

```zig
switch (client.webhook(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("webhook_id") }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |result| std.debug.print("{s}\n", .{h.stringify(result.asEntity().data(null))}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```

### Common Methods

#### `data(args: ?Value) Value`

Get the entity data. Pass a map to set it.

#### `matchv(args: ?Value) Value`

Get the entity match criteria. Pass a map to set it.

#### `stream(action: []const u8, args: Value, callopts: Value) StreamResult`

Run an operation through the pipeline and materialise its result items.
`StreamResult` is `.ok` with the items, or `.err` with the error that
failed the operation, as an operation call reports it. Under `throw: false`
in `callopts.ctrl`, a failed stream is `.ok` with whatever data the
failure left.

#### `get_name() []const u8`

Return the entity name.


---

## Client options

A client takes these options when it is created. Where you leave one out, it
starts from the default shown: the SDK's own configuration where it sets one,
else the option schema's. The rows run by concern, from the credential to the
code a caller supplies, and by name within each.
A dotted name is a key inside a block, so `auth.basic` is the
`basic` key of `auth`.
A credential's default is never printed.

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `apikey` | string | none | The API key the client authenticates with. |
| `auth` | map | `{basic: false, in: '', name: '', prefix: 'Bearer', scheme: ''}` | How the client sends its credential, set key by key in the rows that follow it. Null sends no credential, even where one is set. |
| `auth.basic` | boolean | `false` | Whether the API key is sent as an HTTP Basic credential. |
| `auth.in` | string | `''` | Where the credential is sent: `header`, `query` or `cookie`. Empty is the header. |
| `auth.name` | string | `''` | The header, query parameter or cookie that carries the credential. Empty is the name the API declares. |
| `auth.prefix` | string | `'Bearer'` | The scheme word sent before the credential, such as `Bearer`. Empty sends the credential alone. |
| `auth.scheme` | string | `''` | The security scheme the client authenticates with, by the name the API declares or by a kind only one scheme has: basic, key or hmac. Empty is the scheme of the server the client uses, else the API's own. |
| `base` | string | `'https://api.instabox.sh'` | The base URL every request path is joined to. |
| `prefix` | string | `''` | A path added before every request path. |
| `server` | string \| map \| nil | none | The name of a declared server, or values for the variables in the base URL keyed by variable name. A non-empty base URL option wins. |
| `suffix` | string | `''` | A path added after every request path. |
| `headers` | map | `{content-type: 'application/json'}` | Headers sent with every request, keyed by header name. |
| `params` | map | none | Default values for path and query parameters, keyed by parameter name. A value given on the call or the entity wins, and an operation never receives a parameter it does not declare. |
| `maxBuffer` | number \| nil | none | The most bytes a response body read into memory may hold. Unset, the client allows 16 MiB. |
| `system.fetch` | any | none | A transport function the client sends every request through, in place of its own. |
| `test.active` | boolean | `false` | Whether the client is in test mode. |
| `test.entity` | map | none | Test-mode settings, keyed by entity name. |
| `tls.ca` | string | `''` | A PEM certificate authority, trusted in place of the system's. |
| `tls.fingerprint` | string | `''` | The SHA-256 fingerprint of the one server certificate to trust. |
| `allow.method` | string | `'GET,PUT,POST,PATCH,DELETE,OPTIONS'` | The HTTP methods the client may send, comma-separated. |
| `allow.op` | string | `'create,update,patch,load,list,remove,command,direct,graphql'` | The operations the client may call, comma-separated, each an operation key such as `load` or `<entity>.<op>`. |
| `clean.active` | boolean | `true` | Whether the client masks credentials in everything it emits. |
| `clean.hint` | string | `'0'` | How many trailing characters of a masked value stay visible. |
| `clean.keys` | string | `'key,secret,token,refresh,password,passwd,authorization,cookie,credential,signature'` | Field names whose values are masked, comma-separated, matched by containment ignoring case, `-` and `_`. |
| `clean.mask` | string | `'[redacted]'` | The text that replaces a masked value. |
| `clean.min` | string | `'4'` | The length of the shortest value the client registers for masking. |
| `clean.values` | string | `''` | Further values to mask wherever they appear, comma-separated. |
| `entity` | map | none | Settings per entity, keyed by entity name. |
| `feature` | map | none | Settings per feature, keyed by feature name. Each feature lists its own options. |


---

## Features

| Feature | Version | Description |
| --- | --- | --- |
| `debug` | 0.0.1 | Debug capture |
| `idempotency` | 0.0.1 | Idempotency |
| `metrics` | 0.0.1 | Metrics |
| `paging` | 0.0.1 | Paging |
| `ratelimit` | 0.0.1 | Rate limiting |
| `retry` | 0.0.1 | Retry |
| `secrets` | 0.1.0 | Secrets |
| `test` | 0.0.1 | Test transport |
| `timeout` | 0.0.1 | Timeout |


Features are activated via the `feature` option:

```zig
const client = switch (sdk.InstaboxSDK.new(h.jo(&.{
    .{ "feature", h.jo(&.{
        .{ "debug", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "idempotency", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "metrics", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "paging", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "ratelimit", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "retry", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "secrets", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "test", h.jo(&.{.{ "active", h.vbool(true) }}) },
        .{ "timeout", h.jo(&.{.{ "active", h.vbool(true) }}) },
    }) },
}))) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```


### Configuring features

Each feature is inactive until switched on, and an SDK with no feature
configured does no feature work at all.
Every option below keeps its default unless you name it.

The array form of `feature` is significant: several features wrap the
transport, and the order you list them in is the order they nest.

#### Ordering

`ratelimit`, `retry`, `secrets`, `timeout` wrap the transport. Each
wraps whatever is already installed, so **activation order is nesting order**:
a feature activated later sits OUTSIDE one activated earlier, and sees the call
first.

That decides behaviour, not just sequence: a feature that short-circuits the
call stops every feature nested inside it from
ever seeing that call.

`debug`, `idempotency`, `metrics`, `paging` attach to pipeline hooks
rather than the transport, so their order does not affect what they observe.

#### `debug`

Debug capture.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `max` | `100` |
| `redact` | `['authorization', 'cookie', 'set-cookie', 'api-key', 'apikey', 'x-api-key', 'idempotency-key']` |
| `trace` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `onEntry` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.debug.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `idempotency`

Idempotency.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

| Option | Type |
|---|---|
| `keygen` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.idempotency.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `metrics`

Metrics.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.metrics.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `paging`

Paging.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `afterVar` | `'after'` |
| `cursorParam` | `'cursor'` |
| `firstVar` | `'first'` |
| `limitParam` | `'limit'` |
| `next` | `'auto'` |
| `pageParam` | `'page'` |
| `startPage` | `1` |

| Option | Type |
|---|---|
| `limit` | number |
| `ops` | list |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.paging.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Attaches to pipeline hooks, not the transport, so activation order does
  not change what it observes.
- Inactive by default: leaving it out costs nothing at runtime.

#### `ratelimit`

Rate limiting.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `rate` | `5` |

| Option | Type |
|---|---|
| `burst` | number |
| `now` | function |
| `sleep` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.ratelimit.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

#### `retry`

Retry.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `factor` | `2` |
| `maxDelay` | `2000` |
| `minDelay` | `50` |
| `retries` | `2` |
| `statuses` | `[408, 425, 429, 500, 502, 503, 504]` |

| Option | Type |
|---|---|
| `jitter` | boolean |
| `sleep` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.retry.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

#### `secrets`

Secrets.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `cache` | `true` |
| `exchange` | `{active: false, clientid: '', clientsecret: '', grant: 'refresh_token', method: 'POST', path: 'auth/token', redirect: 'refuse', refresh: '', request: 'refresh_token', response: 'access_token', retries: 1, scope: '', statuses: [401], url: ''}` |
| `name` | `'apikey'` |
| `providers` | `[]` |

**Usage**

Set `feature.secrets.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Also attaches to pipeline hooks.
- Inactive by default: leaving it out costs nothing at runtime.

#### `test`

Test transport.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `binary` | map |
| `entity` | map |
| `net` | map |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.test.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Installs the BASE transport that the wrapping features wrap, so it must be
  activated before them.
- Also attaches to pipeline hooks.
- Inactive by default: leaving it out costs nothing at runtime.

#### `timeout`

Timeout.

**Configuration**

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

| Option | Type |
|---|---|
| `clearTimer` | function |
| `now` | function |
| `setTimer` | function |

These take no default: the feature behaves one way when you supply them and
another when you do not.

**Usage**

Set `feature.timeout.active` to true in the client options, and override any option above in the same entry. Every option keeps
its default unless you name it.

**Considerations**

- Wraps the transport: its place in the activation order decides what it
  sees. See [Ordering](#ordering) above.
- Inactive by default: leaving it out costs nothing at runtime.

