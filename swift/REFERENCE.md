# Instabox Swift SDK Reference

Complete API reference for the Instabox Swift SDK.


## InstaboxSDK

### Constructor

```swift
import InstaboxSdk

let client = InstaboxSDK(options)
```

Create a new SDK client instance. `options` is a `VMap` of `Value`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `VMap` | SDK configuration options, listed under [Client options](#client-options). |

### Static Methods

#### `InstaboxSDK.testSDK(testopts, sdkopts)`

Create a test client with mock features active. Both arguments may be `nil`.

```swift
let client = InstaboxSDK.testSDK(nil, nil)
```


### Instance Methods

#### `ActivityLease(entopts)`

Create a new `ActivityLease` entity instance, typed as `InstaboxEntityBase`; a cast to
`ActivityLeaseEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `App(entopts)`

Create a new `App` entity instance, typed as `InstaboxEntityBase`; a cast to
`AppEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AppTemplate(entopts)`

Create a new `AppTemplate` entity instance, typed as `InstaboxEntityBase`; a cast to
`AppTemplateEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Delivery(entopts)`

Create a new `Delivery` entity instance, typed as `InstaboxEntityBase`; a cast to
`DeliveryEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ExecHistoryEntry(entopts)`

Create a new `ExecHistoryEntry` entity instance, typed as `InstaboxEntityBase`; a cast to
`ExecHistoryEntryEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Export(entopts)`

Create a new `Export` entity instance, typed as `InstaboxEntityBase`; a cast to
`ExportEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ExportSource(entopts)`

Create a new `ExportSource` entity instance, typed as `InstaboxEntityBase`; a cast to
`ExportSourceEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `FeedbackReport(entopts)`

Create a new `FeedbackReport` entity instance, typed as `InstaboxEntityBase`; a cast to
`FeedbackReportEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `File(entopts)`

Create a new `File` entity instance, typed as `InstaboxEntityBase`; a cast to
`FileEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GithubJob(entopts)`

Create a new `GithubJob` entity instance, typed as `InstaboxEntityBase`; a cast to
`GithubJobEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GithubJobStat(entopts)`

Create a new `GithubJobStat` entity instance, typed as `InstaboxEntityBase`; a cast to
`GithubJobStatEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GpuQueue(entopts)`

Create a new `GpuQueue` entity instance, typed as `InstaboxEntityBase`; a cast to
`GpuQueueEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Identity(entopts)`

Create a new `Identity` entity instance, typed as `InstaboxEntityBase`; a cast to
`IdentityEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Invite(entopts)`

Create a new `Invite` entity instance, typed as `InstaboxEntityBase`; a cast to
`InviteEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `InviteCode(entopts)`

Create a new `InviteCode` entity instance, typed as `InstaboxEntityBase`; a cast to
`InviteCodeEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MacQueue(entopts)`

Create a new `MacQueue` entity instance, typed as `InstaboxEntityBase`; a cast to
`MacQueueEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Machine(entopts)`

Create a new `Machine` entity instance, typed as `InstaboxEntityBase`; a cast to
`MachineEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineIdentity(entopts)`

Create a new `MachineIdentity` entity instance, typed as `InstaboxEntityBase`; a cast to
`MachineIdentityEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineLog(entopts)`

Create a new `MachineLog` entity instance, typed as `InstaboxEntityBase`; a cast to
`MachineLogEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineMetric(entopts)`

Create a new `MachineMetric` entity instance, typed as `InstaboxEntityBase`; a cast to
`MachineMetricEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineSecret(entopts)`

Create a new `MachineSecret` entity instance, typed as `InstaboxEntityBase`; a cast to
`MachineSecretEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineVault(entopts)`

Create a new `MachineVault` entity instance, typed as `InstaboxEntityBase`; a cast to
`MachineVaultEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Me(entopts)`

Create a new `Me` entity instance, typed as `InstaboxEntityBase`; a cast to
`MeEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Member(entopts)`

Create a new `Member` entity instance, typed as `InstaboxEntityBase`; a cast to
`MemberEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `OomClaim(entopts)`

Create a new `OomClaim` entity instance, typed as `InstaboxEntityBase`; a cast to
`OomClaimEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Operation(entopts)`

Create a new `Operation` entity instance, typed as `InstaboxEntityBase`; a cast to
`OperationEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Org(entopts)`

Create a new `Org` entity instance, typed as `InstaboxEntityBase`; a cast to
`OrgEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Port(entopts)`

Create a new `Port` entity instance, typed as `InstaboxEntityBase`; a cast to
`PortEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Process(entopts)`

Create a new `Process` entity instance, typed as `InstaboxEntityBase`; a cast to
`ProcessEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Secret(entopts)`

Create a new `Secret` entity instance, typed as `InstaboxEntityBase`; a cast to
`SecretEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `SecretImport(entopts)`

Create a new `SecretImport` entity instance, typed as `InstaboxEntityBase`; a cast to
`SecretImportEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Snapshot(entopts)`

Create a new `Snapshot` entity instance, typed as `InstaboxEntityBase`; a cast to
`SnapshotEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `SshToken(entopts)`

Create a new `SshToken` entity instance, typed as `InstaboxEntityBase`; a cast to
`SshTokenEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Template(entopts)`

Create a new `Template` entity instance, typed as `InstaboxEntityBase`; a cast to
`TemplateEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `UploadUrl(entopts)`

Create a new `UploadUrl` entity instance, typed as `InstaboxEntityBase`; a cast to
`UploadUrlEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Usage(entopts)`

Create a new `Usage` entity instance, typed as `InstaboxEntityBase`; a cast to
`UsageEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `UsageMachine(entopts)`

Create a new `UsageMachine` entity instance, typed as `InstaboxEntityBase`; a cast to
`UsageMachineEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Webhook(entopts)`

Create a new `Webhook` entity instance, typed as `InstaboxEntityBase`; a cast to
`WebhookEntity` reaches the methods only that class declares.
Pass `nil` for none. Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `optionsMap() -> VMap`

Return a deep copy of the current SDK options.

#### `getUtility() -> Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs) -> VMap`

Make a direct HTTP request to any API endpoint. Returns a result `VMap`
with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure).
This escape hatch never throws — branch on `result.entries["ok"]`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `String` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `String` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `VMap` | Path parameter values. |
| `fetchargs["query"]` | `VMap` | Query string parameters. |
| `fetchargs["headers"]` | `VMap` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `Value` | Request body (maps are JSON-serialized). |

**Returns:** `VMap`

#### `prepare(fetchargs) throws -> VMap`

Prepare a fetch definition without sending. Returns the `fetchdef` and throws on error.


---

## ActivityLease

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

```swift
let activityLease = client.ActivityLease()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `String` | Yes |  |
| `id` | `String` | Yes |  |
| `machineId` | `String` | Yes |  |
| `ttlSeconds` | `Int` | No | 30-3600 seconds; 0 or absent uses 300. |

### Operations

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.ActivityLease().update(VMap([
    ("id", .string("activity_lease_id")),
    ("machine_id", .string("machine_id"))
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.ActivityLease().remove(VMap([("id", .string("activity_lease_id")), ("machine_id", .string("machine_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ActivityLease` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## App

The preparation status of the app a sandbox runs (null when it runs none).

```swift
let app = client.App()
```

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.App().load(VMap([("machine_id", .string("machine_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `App` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## AppTemplate

A released app template the workspace can give a sandbox's app.

```swift
let appTemplate = client.AppTemplate()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `authorGithub` | `String` | No |  |
| `authors` | `[Value]` | No |  |
| `availableGpu` | `String` | No |  |
| `extras` | `[Value]` | No |  |
| `gpus` | `[Value]` | Yes |  |
| `id` | `String` | Yes |  |
| `installCount` | `Int` | No |  |
| `installScope` | `String` | No |  |
| `kind` | `String` | No |  |
| `recipeUrl` | `String` | No |  |
| `title` | `String` | Yes |  |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.AppTemplate().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `AppTemplate` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Delivery

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

```swift
let delivery = client.Delivery()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `attemptLog` | `[Value]` | Yes |  |
| `attempts` | `Int` | Yes |  |
| `createdAt` | `String` | Yes |  |
| `eventId` | `String` | Yes |  |
| `eventType` | `String` | Yes |  |
| `id` | `String` | Yes |  |
| `lastAttemptAt` | `String` | No |  |
| `lastError` | `String` | No |  |
| `lastStatus` | `Int` | No |  |
| `nextAttemptAt` | `String` | No | Pending only. |
| `payload` | `VMap` | Yes | The body of every webhook request. |
| `retryable` | `Bool` | Yes | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` | `String` | Yes |  |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `org_id`, `webhook_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Delivery().list(VMap([("org_id", .string("example")), ("webhook_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Delivery` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ExecHistoryEntry

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

```swift
let execHistoryEntry = client.ExecHistoryEntry()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `String` | Yes | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | `String` | No | The request's `cwd` (absent: HOME). |
| `durationMs` | `Int` | Yes |  |
| `endedAt` | `String` | Yes |  |
| `exitCode` | `Int` | Yes | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | `String` | Yes | Command ID (`ex_…`). |
| `machineId` | `String` | Yes |  |
| `outputTruncated` | `Bool` | Yes | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | `String` | No | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` | `String` | Yes |  |
| `status` | `String` | Yes | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | `String` | No | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | `Int` | Yes | Size of the stored stderr. |
| `stdout` | `String` | No | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | `Int` | Yes | Size of the stored stdout. |
| `streamed` | `Bool` | Yes | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` | `Bool` | Yes |  |
| `truncated` | `Bool` | Yes | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | `Int` | Yes | The account that ran it. |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `machine_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.ExecHistoryEntry().list(VMap([("machine_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.ExecHistoryEntry().load(VMap([("id", .string("exec_history_entry_id")), ("machine_id", .string("machine_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ExecHistoryEntry` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Export

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

```swift
let export = client.Export()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `bytes` | `Int` | Yes | The archive's size, once ready. |
| `createdAt` | `String` | Yes |  |
| `error` | `String` | No |  |
| `expiresAt` | `String` | No | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | `String` | Yes | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `String` | Yes | `exp_...` |
| `machineId` | `String` | No |  |
| `name` | `String` | Yes | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` | `String` | Yes |  |
| `readyAt` | `String` | No |  |
| `requestedBy` | `Int` | No |  |
| `savedAt` | `String` | No | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | `String` | No | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` | `String` | No |  |
| `status` | `String` | Yes | `ready`: download it. |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Export().load(VMap([("id", .string("export_id"))]), nil)
```

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Export().create(VMap([
    ("org_id", .string("example_org_id"))  // String
]), nil)
```

### Files

This entity keeps file content in a binary slot beside its record. A slot's
bytes never enter `data()`: they move through the slot's handle,
`export.binary("download")`, and each call of the handle is one run
of the entity's own operation on the slot's endpoint, so every pipeline
hook and every active feature applies to it.

| Slot | Read by | Written by | Media type |
| --- | --- | --- | --- |
| `download` | `load` |  | `application/gzip` |

#### Handle methods

| Method | Resolves to | Description |
| --- | --- | --- |
| `bytes(opts, ctrl) throws` | `Data` | The whole content, within `maxBuffer`. |
| `put(source, opts, ctrl) throws` | `ExportEntity` | Sends a source as the content, and returns the entity. |

`bytes()` reads the whole content into memory, within the client's `maxBuffer` option, and `put()` sends content held in memory.
The options, `opts`, and the control, `ctrl`, are each a `VMap` or `nil`, and both default to `nil`. The control takes the caller's `"signal"`, a `() -> Bool` as a `.nat` value that answers `true` once the call is to stop.
A slot the entity does not have fails with `binary_slot_unknown`, and a
read or a write the slot does not offer with `binary_slot_direction`.

Read a slot:

```swift
import Foundation
import InstaboxSdk

let client = InstaboxSDK(nil)
let export = client.Export() as! ExportEntity
export.matchv(.map(VMap([("id", .string("export_id"))])))

let content: Data = try export.binary("download").bytes()
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Export` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## ExportSource

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

```swift
let exportSource = client.ExportSource()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `dataSizeBytes` | `Int` | Yes | The size of its `/data` disk. |
| `export` | `VMap` | No | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | `Bool` | No | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` | `String` | Yes |  |
| `kind` | `String` | Yes |  |
| `name` | `String` | Yes |  |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `org_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.ExportSource().list(VMap([("org_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `ExportSource` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## FeedbackReport

A feedback report, filed with the account's support ticket.

```swift
let feedbackReport = client.FeedbackReport()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `area` | `String` | No |  |
| `client_version` | `String` | No |  |
| `command` | `String` | No |  |
| `component` | `String` | No |  |
| `detail` | `String` | No |  |
| `doc_ref` | `String` | No |  |
| `error` | `String` | No |  |
| `expected` | `String` | No |  |
| `id` | `String` | Yes |  |
| `os` | `String` | No |  |
| `sandbox` | `String` | No |  |
| `severity` | `String` | No |  |
| `status` | `String` | Yes |  |
| `ticket` | `VMap` | No |  |
| `title` | `String` | No |  |
| `type` | `String` | No |  |
| `workaround` | `String` | No |  |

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

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.FeedbackReport().create(VMap([
    ("component", .string("example_component")),  // String
    ("detail", .string("example_detail")),  // String
    ("title", .string("example_title")),  // String
    ("type", .string("example_type"))  // String
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `FeedbackReport` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## File

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

```swift
let file = client.File()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `binary` | `Bool` | No | The file is not UTF-8 text; content is empty. |
| `content` | `String` | No | A text file's content (UTF-8). |
| `created` | `Bool` | No | The file is new (201); false when it replaced one (200). |
| `entries` | `[Value]` | No | A directory's entries, directories first, then by name. |
| `modTime` | `String` | No |  |
| `mode` | `String` | Yes | As ls -l, for example drwxr-xr-x. |
| `name` | `String` | No |  |
| `path` | `String` | No | The path read, with symbolic links resolved. |
| `sha256` | `String` | No | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | `Int` | Yes | Bytes; 0 for a directory. |
| `target` | `String` | No | A symbolic link's target, as stored. |
| `truncated` | `Bool` | No | The directory has more entries, or the file more bytes, than returned. |
| `type` | `String` | No |  |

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

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `machine_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.File().list(VMap([("machine_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.File().load(VMap([("machine_id", .string("machine_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. Returns the updated entity and throws on error.

```swift
let result = try client.File().update(VMap([
    ("machine_id", .string("machine_id")),
    ("path", .string("path"))
]), nil)
```

Sends its body unencoded, as `application/octet-stream`: pass it as `$body`, a `String`, or `Data` or `[UInt8]` as a `.nat` value.

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `File` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## GithubJob

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

```swift
let githubJob = client.GithubJob()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `actor` | `String` | No | The GitHub login that triggered its run; left out for a job recorded before it was. |
| `branch` | `String` | No | Its run's head branch; left out for a job recorded before it was. |
| `commit` | `String` | No | Its run's head commit SHA; left out for a job recorded before it was. |
| `completedAt` | `String` | No |  |
| `completionSource` | `String` | No | How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox… |
| `conclusion` | `String` | No | GitHub's conclusion once completed: success, failure, cancelled... |
| `createdAt` | `String` | Yes | When GitHub queued it. |
| `id` | `Int` | Yes | The GitHub workflow job ID. |
| `job` | `String` | No |  |
| `labels` | `[Value]` | Yes | The job's runs-on labels. |
| `machineId` | `String` | No | The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box. |
| `ranOn` | `String` | No | The runner GitHub ran the job on. |
| `readyAt` | `String` | No | When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt). |
| `reason` | `String` | No | Why the job waits, was refused or failed. |
| `repo` | `String` | Yes | owner/name |
| `size` | `String` | No | The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them. |
| `snapshot` | `String` | No | The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g. |
| `startedAt` | `String` | No | When a runner took it; the wait is from createdAt. |
| `state` | `String` | Yes |  |
| `wait` | `String` | No | What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it… |
| `workflow` | `String` | No |  |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `org_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.GithubJob().list(VMap([("org_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.GithubJob().load(VMap([("id", .int(1)), ("org_id", .string("org_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `GithubJob` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## GithubJobStat

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

```swift
let githubJobStat = client.GithubJobStat()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `buckets` | `[Value]` | No | With step: every step from from, oldest first. |
| `bySize` | `[Value]` | Yes | Each size with jobs, small to large. |
| `days` | `Int` | Yes | How many days, today included. |
| `jobs` | `Int` | Yes | Jobs queued. |
| `passed` | `Int` | Yes | Of those, jobs with conclusion `success`. |
| `perDay` | `[Value]` | Yes | Every day, oldest first. |
| `ran` | `Int` | Yes | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | `VMap` | No | Seconds from a runner taking the job to its end. |
| `step` | `Int` | No | The step asked for, in seconds. |
| `wait` | `VMap` | No | Seconds from queued to a runner taking the job. |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.GithubJobStat().load(VMap([("org_id", .string("org_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `GithubJobStat` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## GpuQueue

A request waiting in the queue for a GPU sandbox; remove cancels it.

```swift
let gpuQueue = client.GpuQueue()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cancelling` | `Bool` | No | As in `MachineQueue`. |
| `enqueuedAt` | `String` | Yes |  |
| `expiresAt` | `String` | Yes |  |
| `gpuType` | `String` | Yes |  |
| `gpus` | `Int` | Yes |  |
| `id` | `String` | Yes |  |
| `kind` | `String` | Yes | As in `MachineQueue`. |
| `machineId` | `String` | Yes |  |
| `machineName` | `String` | No | The sandbox's name; absent once it is deleted. |
| `orgId` | `String` | Yes |  |
| `position` | `Int` | No | As in `MachineQueue`; absent unless queued. |
| `reason` | `String` | No | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | `String` | No | When the entry ended; absent while live. |
| `state` | `String` | Yes | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.GpuQueue().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.GpuQueue().remove(VMap([("id", .string("gpu_queue_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `GpuQueue` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Identity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

```swift
let identity = client.Identity()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `audience` | `String` | Yes | The tokens' aud claim. |
| `claimMetadata` | `[Value]` | Yes | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` | `String` | Yes |  |
| `header` | `String` | Yes | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | `[Value]` | Yes | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` | `String` | Yes |  |
| `name` | `String` | Yes | A machine identity's name, unique within an org. |
| `orgId` | `String` | Yes |  |
| `updatedAt` | `String` | Yes |  |
| `version` | `Int` | Yes |  |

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

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `org_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Identity().list(VMap([("org_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.Identity().update(VMap([
    ("id", .string("identity_id")),
    ("org_id", .string("org_id"))
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Identity().remove(VMap([("id", .string("identity_id")), ("org_id", .string("org_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Identity` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Invite

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

```swift
let invite = client.Invite()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `createdBy` | `Int` | Yes |  |
| `email` | `String` | No | Where the invite was emailed, lowercased. |
| `expiresAt` | `String` | Yes |  |
| `id` | `String` | Yes |  |
| `orgId` | `String` | Yes |  |
| `redeemedAt` | `String` | No |  |
| `redeemedBy` | `Int` | No |  |
| `revokedAt` | `String` | No |  |
| `role` | `String` | Yes | The role the invitee joins with (default member). |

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

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `org_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Invite().list(VMap([("org_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Invite().create(VMap([
    ("org_id", .string("example_org_id")),  // String
    ("email", .string("example_email"))  // String
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Invite().remove(VMap([("id", .string("invite_id")), ("org_id", .string("org_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Invite` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## InviteCode

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

```swift
let inviteCode = client.InviteCode()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `code` | `String` | Yes | The code to hand out. |
| `createdAt` | `String` | Yes |  |
| `maxUses` | `Int` | Yes | How many people the workspace's codes let in together. |
| `redeemers` | `[Value]` | Yes | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `String` | Yes | `used`: nobody else can join with it. |
| `useCount` | `Int` | Yes | How many people joined with any of the workspace's codes. |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.InviteCode().load(VMap([("org_id", .string("org_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `InviteCode` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## MacQueue

A request waiting for a Mac sandbox; remove cancels it.

```swift
let macQueue = client.MacQueue()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.MacQueue().remove(VMap([("id", .string("mac_queue_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `MacQueue` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Machine

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

```swift
let machine = client.Machine()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `abuseLock` | `VMap` | No | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | `Bool` | No | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | `[Value]` | No | Optional services to start for the selected app template. |
| `appTemplateId` | `String` | No | A released app template from the Dashboard catalog. |
| `apply` | `String` | No | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | `Value` | No | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | `Int` | No | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | `Value` | Yes | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | `String` | No | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `Bool` | No | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | `VMap` | No | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `String` | No | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | `Value` | Yes | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` | `String` | Yes |  |
| `createdByApp` | `VMap` | No | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | `Int` | No | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | `Value` | No | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | `String` | Yes | Default: running. |
| `directSecrets` | `[Value]` | No | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | `Bool` | No | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | `VMap` | No | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | `[Value]` | No | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | `[Value]` | No | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` | `Value` | No |  |
| `failFast` | `Bool` | No | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | `Bool` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `String` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | `Bool` | No | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | `String` | No | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | `Int` | No | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | `String` | Yes | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` | `String` | Yes |  |
| `identities` | `[Value]` | No | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | `Value` | No | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | `String` | No | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` | `VMap` | No |  |
| `lastOom` | `VMap` | No | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | `Value` | No | The Mac lease a macOS sandbox runs under. |
| `machine` | `Value` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `String` | No |  |
| `maxRunMinutes` | `Int` | Yes | Maximum continuous runtime in minutes. |
| `memMiB` | `Int` | No | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | `VMap` | Yes | String labels. |
| `model` | `String` | No | Ignored: every Mac is the same. |
| `name` | `String` | Yes | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | `VMap` | No | The sandbox's outbound network policy. |
| `oomKills` | `Int` | No | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | `Value` | Yes | The active operation, if any. |
| `orgId` | `String` | Yes | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | `Int` | No | Storage (`/data`) size in GiB. |
| `phase` | `String` | No | Free text progress, e.g. |
| `pool` | `String` | No | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | `VMap` | No | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | `String` | No | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | `Int` | Yes | Increases with each accepted change. |
| `rootDiskGiB` | `Int` | No | System files size in GiB. |
| `runStartedAt` | `Value` | Yes | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` | `VMap` | Yes |  |
| `scheduledAt` | `String` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | `Value` | No | Proxy Secrets from this org. |
| `snapshot` | `VMap` | No |  |
| `snapshotId` | `String` | No | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | `VMap` | Yes | A sandbox's size. |
| `state` | `String` | Yes | `succeeded` and `failed` are terminal. |
| `storage` | `VMap` | Yes | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | `Bool` | No | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` | `VMap` | Yes |  |
| `templateId` | `String` | No | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | `String` | No | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | `String` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Value` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `String` | No |  |
| `updatedAt` | `String` | Yes |  |
| `vault` | `Bool` | Yes | Whether legacy Vault delivery is enabled. |
| `vcpus` | `Int` | No | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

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

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Machine().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Machine().load(VMap([("id", .string("machine_id"))]), nil)
```

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Machine().create(VMap([
]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.Machine().update(VMap([
    ("id", .string("machine_id"))
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Machine().remove(VMap([("id", .string("machine_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Machine` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## MachineIdentity

Which of the workspace's machine identities a sandbox uses.

```swift
let machineIdentity = client.MachineIdentity()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `identities` | `[Value]` | Yes |  |
| `items` | `[Value]` | Yes |  |
| `state` | `String` | Yes | none: no selection. |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.MachineIdentity().load(VMap([("machine_id", .string("machine_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. Returns the updated entity and throws on error.

```swift
let result = try client.MachineIdentity().update(VMap([
    ("machine_id", .string("machine_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineIdentity` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## MachineLog

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

```swift
let machineLog = client.MachineLog()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `console` | `String` | Yes | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `Bool` | No | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | `Bool` | No | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | `String` | No | Why there is no console output, e.g. |
| `cursor` | `Int` | Yes | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` | `String` | Yes |  |
| `operations` | `[Value]` | Yes | The last 20 operations, oldest first. |
| `state` | `String` | Yes | The sandbox's state, as on Machine. |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.MachineLog().load(VMap([("machine_id", .string("machine_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineLog` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## MachineMetric

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

```swift
let machineMetric = client.MachineMetric()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cpuCount` | `Int` | Yes | vCPUs. |
| `cpuUsedPct` | `Double` | Yes | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | `Double` | No | Storage reads, bytes per second over 90 s. |
| `diskTotal` | `Int` | Yes | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `Int` | No | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | `Double` | No | Storage writes, bytes per second over 90 s. |
| `gpuCount` | `Int` | No | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | `Int` | No | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | `Int` | No | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | `Double` | No | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | `Int` | Yes | Memory size. |
| `memUsed` | `Int` | Yes | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | `Double` | No | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | `Double` | No | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` | `String` | Yes |  |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `machine_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.MachineMetric().list(VMap([("machine_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineMetric` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## MachineSecret

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

```swift
let machineSecret = client.MachineSecret()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `directSecrets` | `[Value]` | Yes | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | `[Value]` | Yes | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | `VMap` | No | Managed environment and public CA installation. |
| `items` | `[Value]` | Yes | Effective selected Secrets, including proxy all. |
| `proxy` | `VMap` | No | Last node acknowledgement, not continuous health. |
| `secrets` | `Value` | Yes | Proxy selection only. |
| `usage` | `[Value]` | No | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | `Int` | Yes | Version of this sandbox's selection configuration. |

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

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.MachineSecret().load(VMap([("machine_id", .string("machine_id"))]), nil)
```

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.MachineSecret().create(VMap([
    ("machine_id", .string("example_machine_id")),  // String
    ("directSecrets", .list([])),  // [Value]
    ("envSecrets", .list([])),  // [Value]
    ("items", .list([])),  // [Value]
    ("secrets", .string("example_secrets")),  // Value
    ("version", .int(1))  // Int
]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. Returns the updated entity and throws on error.

```swift
let result = try client.MachineSecret().update(VMap([
    ("machine_id", .string("machine_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineSecret` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## MachineVault

What the Vault writes into a sandbox; update writes the current items into it now.

```swift
let machineVault = client.MachineVault()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `applied` | `Value` | No | The last write into the machine; null: none yet. |
| `at` | `String` | No |  |
| `enabled` | `Bool` | No | The machine takes the Vault. |
| `env` | `[Value]` | No | The variables exported. |
| `error` | `String` | No | Why the write failed, when it did. |
| `files` | `[Value]` | No | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | `[Value]` | No | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | `[Value]` | No | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | `[Value]` | No | Files of an earlier write removed because they no longer apply. |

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

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.MachineVault().load(VMap([("machine_id", .string("machine_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. Returns the updated entity and throws on error.

```swift
let result = try client.MachineVault().update(VMap([
    ("machine_id", .string("machine_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineVault` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Me

The account the key belongs to, with the sandbox sizes it gets.

```swift
let me = client.Me()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `activated` | `Bool` | No | This account passed the invite gate (admins always have). |
| `admin` | `Bool` | No | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | `String` | No | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | `[Value]` | No | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | `Bool` | No | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` | `String` | No |  |
| `billingEnabled` | `Bool` | No | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | `String` | No | Browser sessions only. |
| `directSecretRefs` | `Bool` | No | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | `Bool` | No | An administrator disabled the account. |
| `diskResize` | `String` | No | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | `String` | No | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | `Bool` | No | This server emails workspace invites (server.json `email`). |
| `exportOnly` | `Bool` | No | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | `Int` | No | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | `[Value]` | No | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | `Bool` | No | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | `String` | No | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | `String` | Yes | GitHub login at last sign-in (display only). |
| `macQueue` | `Bool` | No | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | `Bool` | No | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | `Bool` | No | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | `Bool` | No | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` | `String` | No |  |
| `networkPolicy` | `Bool` | No | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | `Bool` | No | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | `Value` | No | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | `String` | No | Set for a workspace API key: its workspace. |
| `paidActivation` | `Bool` | No | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | `[Value]` | No | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | `Bool` | No | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | `String` | No | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | `Int` | Yes | Instabox user ID. |
| `waitlist` | `VMap` | No | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | `Bool` | No | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | `[Value]` | No | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Me().load(nil, nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Me` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Member

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

```swift
let member = client.Member()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes | When they joined. |
| `email` | `String` | No | Verified email, when available. |
| `id` | `String` | No |  |
| `login` | `String` | Yes |  |
| `role` | `String` | Yes |  |
| `userId` | `Int` | Yes |  |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `org_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Member().list(VMap([("org_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.Member().update(VMap([
    ("id", .int(1)),
    ("org_id", .string("org_id"))
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Member().remove(VMap([("id", .int(1)), ("org_id", .string("org_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Member` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## OomClaim

The newest out-of-memory kill of a background job's processes in a sandbox.

```swift
let oomClaim = client.OomClaim()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `anonRssBytes` | `Int` | Yes | The anonymous part of rssBytes. |
| `at` | `String` | Yes | When it was killed (to about a second). |
| `bootId` | `String` | No | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | `Bool` | Yes | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` | `Int` | Yes |  |
| `process` | `String` | Yes | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | `Int` | Yes | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | `Int` | No | The killed process's user ID, when the kernel logged it. |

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

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.OomClaim().create(VMap([
    ("machine_id", .string("example_machine_id")),  // String
    ("bootId", .string("example_bootId")),  // String
    ("cgroup", .bool(true))  // Bool
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `OomClaim` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Operation

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

```swift
let operation = client.Operation()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `error` | `Value` | Yes |  |
| `forkInherited` | `Bool` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `String` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` | `String` | Yes |  |
| `machine` | `Value` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `String` | Yes |  |
| `phase` | `String` | No | Free text progress, e.g. |
| `scheduledAt` | `String` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `String` | Yes | `succeeded` and `failed` are terminal. |
| `trigger` | `String` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Value` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `String` | Yes |  |
| `updatedAt` | `String` | Yes |  |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Operation().load(VMap([("id", .string("operation_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Operation` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Org

A workspace (an org) you belong to, with its limits and this month's usage.

```swift
let org = client.Org()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allowedSpecs` | `[Value]` | No | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | `VMap` | No | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | `String` | No | Set while a workspace has no card on file. |
| `createdAt` | `String` | Yes |  |
| `disabledAt` | `String` | No | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` | `String` | Yes |  |
| `kind` | `String` | Yes | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` | `VMap` | No |  |
| `name` | `String` | Yes |  |
| `personal` | `Bool` | Yes | `kind` is `personal`. |
| `purgeAt` | `String` | No | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | `String` | No | Your role in the org. |
| `tier` | `String` | Yes |  |
| `usage` | `VMap` | No | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Org().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Org().load(VMap([("id", .string("org_id"))]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.Org().update(VMap([
    ("id", .string("org_id"))
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Org` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Port

An HTTP port of a sandbox given an HTTPS URL, public or private.

```swift
let port = client.Port()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `access` | `String` | Yes | `public`: anyone with the URL. |
| `address` | `String` | No | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` | `String` | Yes |  |
| `expiresAt` | `Value` | No | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | `String` | Yes | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` | `String` | Yes |  |
| `name` | `String` | Yes | Omitted: the current name, or "Port N" for a new port. |
| `port` | `Int` | Yes | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `String` | No | `http`: an HTTPS URL. |
| `rotateToken` | `Bool` | No | With a private port: a new token, returned in the response; connections that used the old one close. |
| `token` | `String` | No | A private port's token (`ibp_...`), only in the publish response that created or rotated it. |
| `tokenUrl` | `String` | No | `url` with `?_token=<token>`: the link to share. |
| `url` | `String` | Yes | `https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`. |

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

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Port().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Port().create(VMap([
    ("machine_id", .string("example_machine_id")),  // String
    ("port", .int(1))  // Int
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Port().remove(VMap([("id", .int(1)), ("machine_id", .string("machine_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Port` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Process

A process in a sandbox, live or as last seen.

```swift
let process = client.Process()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `String` | Yes | The full command line. |
| `cpuPercent` | `Double` | Yes |  |
| `elapsedSeconds` | `Int` | Yes |  |
| `memPercent` | `Double` | Yes |  |
| `pid` | `Int` | Yes |  |
| `ppid` | `Int` | Yes |  |
| `user` | `String` | Yes |  |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `machine_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Process().list(VMap([("machine_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Process` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Secret

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

```swift
let secret = client.Secret()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `delivery` | `String` | Yes | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `[Value]` | Yes | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | `String` | Yes | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | `String` | Yes | A unique environment variable name within an org. |
| `orgId` | `String` | Yes |  |
| `size` | `Int` | Yes | Raw value size in bytes. |
| `updatedAt` | `String` | Yes |  |
| `value` | `String` | No | UTF-8 text without NUL, at most 65536 bytes. |
| `version` | `Int` | Yes |  |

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

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `org_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Secret().list(VMap([("org_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.Secret().update(VMap([
    ("id", .string("secret_id")),
    ("org_id", .string("org_id"))
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Secret().remove(VMap([("id", .string("secret_id")), ("org_id", .string("org_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Secret` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## SecretImport

A batch of workspace secrets created or replaced in one call.

```swift
let secretImport = client.SecretImport()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `delivery` | `String` | No | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `[Value]` | No | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` | `[Value]` | Yes |  |
| `values` | `VMap` | No | Names and values to replace atomically; omitted names stay unchanged. |

### Field Usage by Operation

| Field | create |
| --- | --- |
| `delivery` | Yes |
| `hosts` | - |
| `items` | - |
| `values` | Yes |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.SecretImport().create(VMap([
    ("org_id", .string("example_org_id")),  // String
    ("delivery", .string("example_delivery")),  // String
    ("values", .map(VMap()))  // VMap
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `SecretImport` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Snapshot

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

```swift
let snapshot = client.Snapshot()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `dataSizeBytes` | `Int` | No | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | `Value` | No | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` | `String` | No |  |
| `error` | `String` | No | Why a `failed` snapshot failed. |
| `exclusiveBytes` | `Int` | No | No longer computed; servers leave it out. |
| `forFork` | `Bool` | No | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | `String` | No | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `String` | Yes | `sn_...` (`im_...` for older snapshots). |
| `name` | `String` | Yes | Unique among the org's live snapshots. |
| `orgId` | `String` | Yes | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | `String` | No | When the visibility became community or official. |
| `publisherLogin` | `String` | No | Who shared or published it. |
| `rootOnly` | `Bool` | No | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | `Int` | Yes | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | `Bool` | No | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` | `String` | Yes |  |
| `sourceSnapshotSeq` | `Int` | Yes | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `String` | Yes | `ready` can be used. |
| `template` | `VMap` | Yes |  |
| `visibility` | `String` | No | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Snapshot().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Snapshot().load(VMap([("id", .string("snapshot_id"))]), nil)
```

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Snapshot().create(VMap([
    ("machine_id", .string("example_machine_id")),  // String
    ("name", .string("example_name"))  // String
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Snapshot().remove(VMap([("id", .string("snapshot_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Snapshot` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## SshToken

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

```swift
let sshToken = client.SshToken()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `background` | `Bool` | No | True for a background token. |
| `backgroundActive` | `Bool` | No | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `String` | No | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` | `String` | No |  |
| `expiresAt` | `String` | No | Absent: the token does not expire (`noExpiry`). |
| `host` | `String` | No | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | `String` | No | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | `String` | Yes | Connection ID (`cn_…`) of the token's grant. |
| `machineId` | `String` | No |  |
| `moshCommand` | `String` | No | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | `String` | Yes | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | `Bool` | No | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` | `Int` | No |  |
| `revokedAt` | `String` | No |  |
| `token` | `String` | No | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | `Int` | No | Default 604800 (7 days), max 2592000 (30 days). |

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

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `machine_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.SshToken().list(VMap([("machine_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.SshToken().create(VMap([
    ("machine_id", .string("example_machine_id"))  // String
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.SshToken().remove(VMap([("id", .string("ssh_token_id")), ("machine_id", .string("machine_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `SshToken` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Template

A template a sandbox can be created from.

```swift
let template = client.Template()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `arch` | `String` | Yes |  |
| `capabilities` | `[Value]` | No | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | `Bool` | No | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | `Bool` | No | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | `VMap` | Yes | A sandbox's size. |
| `description` | `String` | No |  |
| `digest` | `String` | Yes | sha256:<rootfs sha> |
| `gpu` | `Bool` | No | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | `String` | No | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | `[Value]` | No | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | `Bool` | No | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` | `String` | Yes |  |
| `kernel` | `String` | No | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | `Bool` | No | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | `Value` | No | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | `String` | No | The template's guest OS. |
| `ownSize` | `Bool` | No | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | `String` | No | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | `Bool` | No | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | `[Value]` | No | The sizes `preboot` applies to. |
| `restricted` | `Bool` | No | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | `VMap` | No | Software baked into the template, e.g. |
| `sizes` | `[Value]` | No | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | `Bool` | No | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` | `String` | Yes |  |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Template().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Template` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## UploadUrl

A short-lived signed URL that uploads one file into a sandbox.

```swift
let uploadUrl = client.UploadUrl()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `String` | Yes |  |
| `expiresInSeconds` | `Int` | No | Lifetime; default 900. |
| `maxBytes` | `Int` | Yes | The largest body the URL takes (5 GiB). |
| `method` | `String` | Yes |  |
| `mode` | `String` | No | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | `Bool` | No | Create missing parent directories. |
| `path` | `String` | Yes | Absolute path of the file to write. |
| `url` | `String` | Yes | PUT the file's raw bytes here; it carries its own credential. |

### Operations

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.UploadUrl().create(VMap([
    ("machine_id", .string("example_machine_id")),  // String
    ("path", .string("example_path"))  // String
]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `UploadUrl` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Usage

The account's storage use, limits, this month's cost and credit balance.

```swift
let usage = client.Usage()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allocatedDiskGiB` | `Int` | No | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | `Value` | Yes | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | `Value` | No | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | `Int` | Yes | No longer computed: always 0. |
| `images` | `Int` | Yes | Deprecated: `snapshots` (same value). |
| `limits` | `VMap` | Yes | Your limits. |
| `logicalBytes` | `Int` | Yes | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | `Int` | Yes | Your sandboxes, in any state. |
| `org` | `Value` | No | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | `Int` | Yes | Your snapshots. |
| `storage` | `Value` | No | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | `Int` | Yes | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

### Operations

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Usage().load(nil, nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Usage` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## UsageMachine

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

```swift
let usageMachine = client.UsageMachine()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `computeUSD` | `Double` | Yes | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | `String` | No | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | `Int` | Yes | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | `Double` | Yes | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | `Int` | Yes | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | `Double` | Yes | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | `Bool` | Yes | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | `Int` | No | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | `String` | No | Their GPU type; absent without one. |
| `gpuUSD` | `Double` | No | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | `Int` | No | The sandbox's GPUs; absent without one. |
| `id` | `String` | Yes |  |
| `memGiBSeconds` | `Double` | Yes | Memory GiB times running seconds. |
| `metadata` | `VMap` | Yes | The sandbox's metadata; `{}` without any. |
| `name` | `Value` | Yes | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | `Int` | Yes | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | `Int` | Yes | vCPUs times running seconds. |

### Operations

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match is optional — call `list(nil, nil)` to list all records. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.UsageMachine().list(nil, nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `UsageMachine` entity instance with the same options.

#### `getName() -> String`

Return the entity name.


---

## Webhook

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

```swift
let webhook = client.Webhook()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `description` | `String` | Yes |  |
| `disabledReason` | `String` | No | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` | `Bool` | Yes |  |
| `events` | `[Value]` | Yes |  |
| `failingSince` | `String` | No | The first failed attempt since the last success. |
| `id` | `String` | Yes |  |
| `orgId` | `String` | Yes |  |
| `secret` | `String` | No | The signing secret (`whsec_` + base64 key), only in the responses of create and rotate. |
| `updatedAt` | `String` | Yes |  |
| `url` | `String` | Yes |  |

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

#### `list(reqmatch, ctrl) throws -> Value`

List entities matching the given criteria. The match must include `org_id`. Returns a `Value` list of entities, one per record, and throws on error.

```swift
let results = try client.Webhook().list(VMap([("org_id", .string("example"))]), nil)
for item in results.asList?.items ?? [] {
    if let entity = item.asNative as? Entity {
        print(entity.data())
    }
}
```

#### `load(reqmatch, ctrl) throws -> Value`

Load a single entity matching the given criteria. Returns the entity, whose record `data()` reads, as a native `Value` that `asNative as? Entity` unwraps, and throws on error.

```swift
let result = try client.Webhook().load(VMap([("id", .string("webhook_id")), ("org_id", .string("org_id"))]), nil)
```

#### `create(reqdata, ctrl) throws -> Value`

Create a new entity with the given data. Returns the created entity and throws on error.

```swift
let result = try client.Webhook().create(VMap([
    ("org_id", .string("example_org_id")),  // String
    ("events", .list([])),  // [Value]
    ("url", .string("example_url"))  // String
]), nil)
```

#### `update(reqdata, ctrl) throws -> Value`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and throws on error.

```swift
let result = try client.Webhook().update(VMap([
    ("id", .string("webhook_id")),
    ("org_id", .string("org_id"))
]), nil)
```

#### `remove(reqmatch, ctrl) throws -> Value`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and throws on error.

```swift
let result = try client.Webhook().remove(VMap([("id", .string("webhook_id")), ("org_id", .string("org_id"))]), nil)
```

### Common Methods

#### `data(newdata?) -> Value`

Get or set the entity data.

#### `matchv(newmatch?) -> Value`

Get or set the entity match criteria.

#### `make() -> Entity`

Create a new `Webhook` entity instance with the same options.

#### `getName() -> String`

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
| `extend` | any | none | Feature instances to add to the client, beside those its options switch on. |
| `feature` | map | none | Settings per feature, keyed by feature name. Each feature lists its own options. |
| `utility` | map | none | Utilities to use in place of the client's own, keyed by utility name. |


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

```swift
let feature = VMap()
feature.entries["debug"] = .map([("active", .bool(true))])
feature.entries["idempotency"] = .map([("active", .bool(true))])
feature.entries["metrics"] = .map([("active", .bool(true))])
feature.entries["paging"] = .map([("active", .bool(true))])
feature.entries["ratelimit"] = .map([("active", .bool(true))])
feature.entries["retry"] = .map([("active", .bool(true))])
feature.entries["secrets"] = .map([("active", .bool(true))])
feature.entries["test"] = .map([("active", .bool(true))])
feature.entries["timeout"] = .map([("active", .bool(true))])
let options = VMap()
options.entries["feature"] = .map(feature)
let client = InstaboxSDK(options)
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

