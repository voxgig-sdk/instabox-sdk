# Instabox Ruby SDK Reference

Complete API reference for the Instabox Ruby SDK.


## InstaboxSDK

### Constructor

```ruby
require_relative 'Instabox_sdk'

client = InstaboxSDK.new(options)
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `Hash` | SDK configuration options, listed under [Client options](#client-options). |

### Static Methods

#### `InstaboxSDK.test(testopts = nil, sdkopts = nil)`

Create a test client with mock features active. Both arguments may be `nil`.

```ruby
client = InstaboxSDK.test
```


### Instance Methods

#### `ActivityLease(data = nil)`

Create a new `ActivityLease` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `App(data = nil)`

Create a new `App` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AppTemplate(data = nil)`

Create a new `AppTemplate` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Delivery(data = nil)`

Create a new `Delivery` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ExecHistoryEntry(data = nil)`

Create a new `ExecHistoryEntry` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Export(data = nil)`

Create a new `Export` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ExportSource(data = nil)`

Create a new `ExportSource` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `FeedbackReport(data = nil)`

Create a new `FeedbackReport` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `File(data = nil)`

Create a new `File` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GithubJob(data = nil)`

Create a new `GithubJob` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GithubJobStat(data = nil)`

Create a new `GithubJobStat` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GpuQueue(data = nil)`

Create a new `GpuQueue` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Identity(data = nil)`

Create a new `Identity` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Invite(data = nil)`

Create a new `Invite` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `InviteCode(data = nil)`

Create a new `InviteCode` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MacQueue(data = nil)`

Create a new `MacQueue` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Machine(data = nil)`

Create a new `Machine` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineIdentity(data = nil)`

Create a new `MachineIdentity` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineLog(data = nil)`

Create a new `MachineLog` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineMetric(data = nil)`

Create a new `MachineMetric` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineSecret(data = nil)`

Create a new `MachineSecret` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineVault(data = nil)`

Create a new `MachineVault` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Me(data = nil)`

Create a new `Me` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Member(data = nil)`

Create a new `Member` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `OomClaim(data = nil)`

Create a new `OomClaim` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Operation(data = nil)`

Create a new `Operation` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Org(data = nil)`

Create a new `Org` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Port(data = nil)`

Create a new `Port` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Process(data = nil)`

Create a new `Process` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Secret(data = nil)`

Create a new `Secret` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `SecretImport(data = nil)`

Create a new `SecretImport` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Snapshot(data = nil)`

Create a new `Snapshot` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `SshToken(data = nil)`

Create a new `SshToken` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Template(data = nil)`

Create a new `Template` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `UploadUrl(data = nil)`

Create a new `UploadUrl` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Usage(data = nil)`

Create a new `Usage` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `UsageMachine(data = nil)`

Create a new `UsageMachine` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Webhook(data = nil)`

Create a new `Webhook` entity instance. Pass `nil` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map -> Hash`

Return a deep copy of the current SDK options.

#### `get_utility -> Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs = {}) -> Hash`

Make a direct HTTP request to any API endpoint. Returns a result hash
(`{ "ok" => ..., "status" => ..., "data" => ..., "text" => ..., "err" => ... }`); it
does not raise — inspect `result["ok"]`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `String` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `String` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `Hash` | Path parameter values for `{param}` substitution. |
| `fetchargs["query"]` | `Hash` | Query string parameters. |
| `fetchargs["headers"]` | `Hash` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `any` | Request body (hashes are JSON-serialized). |
| `fetchargs["ctrl"]` | `Hash` | Control options (e.g. `{ "explain" => true }`). |

**Returns:** `Hash`

#### `prepare(fetchargs = {}) -> Hash`

Prepare a fetch definition without sending the request. Accepts the
same parameters as `direct()`. Raises on error.

**Returns:** `Hash` (the fetch definition; raises on error)


---

## ActivityLeaseEntity

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

```ruby
activity_lease = client.ActivityLease
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `String` | Yes |  |
| `id` | `String` | Yes |  |
| `machineId` | `String` | Yes |  |
| `ttlSeconds` | `Integer` | No | 30-3600 seconds; 0 or absent uses 300. |

### Operations

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```ruby
result = client.ActivityLease.update({
  "id" => "activity_lease_id",
  "machine_id" => "machine_id",
  # Fields to update
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.ActivityLease.remove({ "id" => "activity_lease_id", "machine_id" => "machine_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `ActivityLeaseEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## AppEntity

The preparation status of the app a sandbox runs (null when it runs none).

```ruby
app = client.App
```

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.App.load({ "machine_id" => "machine_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `AppEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## AppTemplateEntity

A released app template the workspace can give a sandbox's app.

```ruby
app_template = client.AppTemplate
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `authorGithub` | `String` | No |  |
| `authors` | `Array` | No |  |
| `availableGpu` | `String` | No |  |
| `extras` | `Array` | No |  |
| `gpus` | `Array` | Yes |  |
| `id` | `String` | Yes |  |
| `installCount` | `Integer` | No |  |
| `installScope` | `String` | No |  |
| `kind` | `String` | No |  |
| `recipeUrl` | `String` | No |  |
| `title` | `String` | Yes |  |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.AppTemplate.list
results.each { |item| puts item.data_get }
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `AppTemplateEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## DeliveryEntity

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

```ruby
delivery = client.Delivery
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `attemptLog` | `Array` | Yes |  |
| `attempts` | `Integer` | Yes |  |
| `createdAt` | `String` | Yes |  |
| `eventId` | `String` | Yes |  |
| `eventType` | `String` | Yes |  |
| `id` | `String` | Yes |  |
| `lastAttemptAt` | `String` | No |  |
| `lastError` | `String` | No |  |
| `lastStatus` | `Integer` | No |  |
| `nextAttemptAt` | `String` | No | Pending only. |
| `payload` | `Hash` | Yes | The body of every webhook request. |
| `retryable` | `Boolean` | Yes | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` | `String` | Yes |  |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `org_id`, `webhook_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Delivery.list({ "org_id" => "example", "webhook_id" => "example" })
results.each { |item| puts item.data_get }
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `DeliveryEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## ExecHistoryEntryEntity

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

```ruby
exec_history_entry = client.ExecHistoryEntry
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `String` | Yes | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | `String` | No | The request's `cwd` (absent: HOME). |
| `durationMs` | `Integer` | Yes |  |
| `endedAt` | `String` | Yes |  |
| `exitCode` | `Integer` | Yes | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | `String` | Yes | Command ID (`ex_…`). |
| `machineId` | `String` | Yes |  |
| `outputTruncated` | `Boolean` | Yes | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | `String` | No | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` | `String` | Yes |  |
| `status` | `String` | Yes | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | `String` | No | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | `Integer` | Yes | Size of the stored stderr. |
| `stdout` | `String` | No | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | `Integer` | Yes | Size of the stored stdout. |
| `streamed` | `Boolean` | Yes | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` | `Boolean` | Yes |  |
| `truncated` | `Boolean` | Yes | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | `Integer` | Yes | The account that ran it. |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `machine_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.ExecHistoryEntry.list({ "machine_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.ExecHistoryEntry.load({ "id" => "exec_history_entry_id", "machine_id" => "machine_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `ExecHistoryEntryEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## ExportEntity

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

```ruby
export = client.Export
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `bytes` | `Integer` | Yes | The archive's size, once ready. |
| `createdAt` | `String` | Yes |  |
| `error` | `String` | No |  |
| `expiresAt` | `String` | No | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | `String` | Yes | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `String` | Yes | `exp_...` |
| `machineId` | `String` | No |  |
| `name` | `String` | Yes | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` | `String` | Yes |  |
| `readyAt` | `String` | No |  |
| `requestedBy` | `Integer` | No |  |
| `savedAt` | `String` | No | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | `String` | No | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` | `String` | No |  |
| `status` | `String` | Yes | `ready`: download it. |

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.Export.load({ "id" => "export_id" })
```

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.Export.create({
  "org_id" => "example_org_id", # String
})
```

### Files

This entity keeps file content in a binary slot beside its record. A slot's
bytes never enter `data_get`: they move through the slot's handle,
`export.binary("download")`, and each call of the handle is one run
of the entity's own operation on the slot's endpoint, so every pipeline
hook and every active feature applies to it.

| Slot | Read by | Written by | Media type |
| --- | --- | --- | --- |
| `download` | `load` |  | `application/gzip` |

#### Handle methods

| Method | Resolves to | Description |
| --- | --- | --- |
| `bytes(opts = nil, ctrl = nil)` | `String` | The whole content as a binary `String`, within `maxBuffer`. |
| `put(source, opts = nil, ctrl = nil)` | `ExportEntity` | Sends a source as the content, and returns the entity. |

`bytes` reads the whole content into memory, within the client's `maxBuffer` option, and `put` sends content held in memory.
The control, `ctrl`, takes the caller's `"signal"`: a callable answering true once the call is cancelled, or an object answering `aborted?`.
A slot the entity does not have fails with `binary_slot_unknown`, and a
read or a write the slot does not offer with `binary_slot_direction`.

Read a slot:

```ruby
export = client.Export
export.match_set({ "id" => "export_id" })

content = export.binary("download").bytes
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `ExportEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## ExportSourceEntity

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

```ruby
export_source = client.ExportSource
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `dataSizeBytes` | `Integer` | Yes | The size of its `/data` disk. |
| `export` | `Hash` | No | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | `Boolean` | No | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` | `String` | Yes |  |
| `kind` | `String` | Yes |  |
| `name` | `String` | Yes |  |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `org_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.ExportSource.list({ "org_id" => "example" })
results.each { |item| puts item.data_get }
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `ExportSourceEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## FeedbackReportEntity

A feedback report, filed with the account's support ticket.

```ruby
feedback_report = client.FeedbackReport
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
| `ticket` | `Hash` | No |  |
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

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.FeedbackReport.create({
  "component" => "example_component", # String
  "detail" => "example_detail", # String
  "title" => "example_title", # String
  "type" => "example_type", # String
})
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `FeedbackReportEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## FileEntity

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

```ruby
file = client.File
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `binary` | `Boolean` | No | The file is not UTF-8 text; content is empty. |
| `content` | `String` | No | A text file's content (UTF-8). |
| `created` | `Boolean` | No | The file is new (201); false when it replaced one (200). |
| `entries` | `Array` | No | A directory's entries, directories first, then by name. |
| `modTime` | `String` | No |  |
| `mode` | `String` | Yes | As ls -l, for example drwxr-xr-x. |
| `name` | `String` | No |  |
| `path` | `String` | No | The path read, with symbolic links resolved. |
| `sha256` | `String` | No | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | `Integer` | Yes | Bytes; 0 for a directory. |
| `target` | `String` | No | A symbolic link's target, as stored. |
| `truncated` | `Boolean` | No | The directory has more entries, or the file more bytes, than returned. |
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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `machine_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.File.list({ "machine_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.File.load({ "machine_id" => "machine_id" })
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. Returns the updated entity and raises on error.

```ruby
result = client.File.update({
  "machine_id" => "machine_id",
  "path" => "path",
  # Fields to update
})
```

Sends its body unencoded, as `application/octet-stream`: pass it as `$body`, a `String`, or an IO that responds to `read`. An IO is read in full before the request is sent, so that a retry sends the same bytes.

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `FileEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## GithubJobEntity

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

```ruby
github_job = client.GithubJob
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
| `id` | `Integer` | Yes | The GitHub workflow job ID. |
| `job` | `String` | No |  |
| `labels` | `Array` | Yes | The job's runs-on labels. |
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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `org_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.GithubJob.list({ "org_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.GithubJob.load({ "id" => 1, "org_id" => "org_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `GithubJobEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## GithubJobStatEntity

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

```ruby
github_job_stat = client.GithubJobStat
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `buckets` | `Array` | No | With step: every step from from, oldest first. |
| `bySize` | `Array` | Yes | Each size with jobs, small to large. |
| `days` | `Integer` | Yes | How many days, today included. |
| `jobs` | `Integer` | Yes | Jobs queued. |
| `passed` | `Integer` | Yes | Of those, jobs with conclusion `success`. |
| `perDay` | `Array` | Yes | Every day, oldest first. |
| `ran` | `Integer` | Yes | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | `Hash` | No | Seconds from a runner taking the job to its end. |
| `step` | `Integer` | No | The step asked for, in seconds. |
| `wait` | `Hash` | No | Seconds from queued to a runner taking the job. |

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.GithubJobStat.load({ "org_id" => "org_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `GithubJobStatEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## GpuQueueEntity

A request waiting in the queue for a GPU sandbox; remove cancels it.

```ruby
gpu_queue = client.GpuQueue
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cancelling` | `Boolean` | No | As in `MachineQueue`. |
| `enqueuedAt` | `String` | Yes |  |
| `expiresAt` | `String` | Yes |  |
| `gpuType` | `String` | Yes |  |
| `gpus` | `Integer` | Yes |  |
| `id` | `String` | Yes |  |
| `kind` | `String` | Yes | As in `MachineQueue`. |
| `machineId` | `String` | Yes |  |
| `machineName` | `String` | No | The sandbox's name; absent once it is deleted. |
| `orgId` | `String` | Yes |  |
| `position` | `Integer` | No | As in `MachineQueue`; absent unless queued. |
| `reason` | `String` | No | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | `String` | No | When the entry ended; absent while live. |
| `state` | `String` | Yes | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.GpuQueue.list
results.each { |item| puts item.data_get }
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.GpuQueue.remove({ "id" => "gpu_queue_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `GpuQueueEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## IdentityEntity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

```ruby
identity = client.Identity
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `audience` | `String` | Yes | The tokens' aud claim. |
| `claimMetadata` | `Array` | Yes | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` | `String` | Yes |  |
| `header` | `String` | Yes | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | `Array` | Yes | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` | `String` | Yes |  |
| `name` | `String` | Yes | A machine identity's name, unique within an org. |
| `orgId` | `String` | Yes |  |
| `updatedAt` | `String` | Yes |  |
| `version` | `Integer` | Yes |  |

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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `org_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Identity.list({ "org_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```ruby
result = client.Identity.update({
  "id" => "identity_id",
  "org_id" => "org_id",
  # Fields to update
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.Identity.remove({ "id" => "identity_id", "org_id" => "org_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `IdentityEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## InviteEntity

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

```ruby
invite = client.Invite
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `createdBy` | `Integer` | Yes |  |
| `email` | `String` | No | Where the invite was emailed, lowercased. |
| `expiresAt` | `String` | Yes |  |
| `id` | `String` | Yes |  |
| `orgId` | `String` | Yes |  |
| `redeemedAt` | `String` | No |  |
| `redeemedBy` | `Integer` | No |  |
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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `org_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Invite.list({ "org_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.Invite.create({
  "org_id" => "example_org_id", # String
  "email" => "example_email", # String
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.Invite.remove({ "id" => "invite_id", "org_id" => "org_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `InviteEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## InviteCodeEntity

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

```ruby
invite_code = client.InviteCode
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `code` | `String` | Yes | The code to hand out. |
| `createdAt` | `String` | Yes |  |
| `maxUses` | `Integer` | Yes | How many people the workspace's codes let in together. |
| `redeemers` | `Array` | Yes | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `String` | Yes | `used`: nobody else can join with it. |
| `useCount` | `Integer` | Yes | How many people joined with any of the workspace's codes. |

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.InviteCode.load({ "org_id" => "org_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `InviteCodeEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MacQueueEntity

A request waiting for a Mac sandbox; remove cancels it.

```ruby
mac_queue = client.MacQueue
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `String` | No |  |

### Operations

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.MacQueue.remove({ "id" => "mac_queue_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MacQueueEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MachineEntity

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

```ruby
machine = client.Machine
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `abuseLock` | `Hash` | No | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | `Boolean` | No | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | `Array` | No | Optional services to start for the selected app template. |
| `appTemplateId` | `String` | No | A released app template from the Dashboard catalog. |
| `apply` | `String` | No | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | `Object` | No | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | `Integer` | No | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | `Object` | Yes | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | `String` | No | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `Boolean` | No | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | `Hash` | No | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `String` | No | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | `Object` | Yes | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` | `String` | Yes |  |
| `createdByApp` | `Hash` | No | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | `Integer` | No | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | `Object` | No | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | `String` | Yes | Default: running. |
| `directSecrets` | `Array` | No | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | `Boolean` | No | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | `Hash` | No | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | `Array` | No | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | `Array` | No | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` | `Object` | No |  |
| `failFast` | `Boolean` | No | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | `Boolean` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `String` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | `Boolean` | No | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | `String` | No | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | `Integer` | No | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | `String` | Yes | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` | `String` | Yes |  |
| `identities` | `Array` | No | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | `Object` | No | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | `String` | No | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` | `Hash` | No |  |
| `lastOom` | `Hash` | No | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | `Object` | No | The Mac lease a macOS sandbox runs under. |
| `machine` | `Object` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `String` | No |  |
| `maxRunMinutes` | `Integer` | Yes | Maximum continuous runtime in minutes. |
| `memMiB` | `Integer` | No | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | `Hash` | Yes | String labels. |
| `model` | `String` | No | Ignored: every Mac is the same. |
| `name` | `String` | Yes | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | `Hash` | No | The sandbox's outbound network policy. |
| `oomKills` | `Integer` | No | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | `Object` | Yes | The active operation, if any. |
| `orgId` | `String` | Yes | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | `Integer` | No | Storage (`/data`) size in GiB. |
| `phase` | `String` | No | Free text progress, e.g. |
| `pool` | `String` | No | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | `Hash` | No | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | `String` | No | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | `Integer` | Yes | Increases with each accepted change. |
| `rootDiskGiB` | `Integer` | No | System files size in GiB. |
| `runStartedAt` | `Object` | Yes | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` | `Hash` | Yes |  |
| `scheduledAt` | `String` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | `Object` | No | Proxy Secrets from this org. |
| `snapshot` | `Hash` | No |  |
| `snapshotId` | `String` | No | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | `Hash` | Yes | A sandbox's size. |
| `state` | `String` | Yes | `succeeded` and `failed` are terminal. |
| `storage` | `Hash` | Yes | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | `Boolean` | No | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` | `Hash` | Yes |  |
| `templateId` | `String` | No | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | `String` | No | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | `String` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Object` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `String` | No |  |
| `updatedAt` | `String` | Yes |  |
| `vault` | `Boolean` | Yes | Whether legacy Vault delivery is enabled. |
| `vcpus` | `Integer` | No | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Machine.list
results.each { |item| puts item.data_get }
```

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.Machine.load({ "id" => "machine_id" })
```

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.Machine.create({
})
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```ruby
result = client.Machine.update({
  "id" => "machine_id",
  # Fields to update
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.Machine.remove({ "id" => "machine_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MachineEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MachineIdentityEntity

Which of the workspace's machine identities a sandbox uses.

```ruby
machine_identity = client.MachineIdentity
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `identities` | `Array` | Yes |  |
| `items` | `Array` | Yes |  |
| `state` | `String` | Yes | none: no selection. |

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.MachineIdentity.load({ "machine_id" => "machine_id" })
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. Returns the updated entity and raises on error.

```ruby
result = client.MachineIdentity.update({
  "machine_id" => "machine_id",
  # Fields to update
})
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MachineIdentityEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MachineLogEntity

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

```ruby
machine_log = client.MachineLog
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `console` | `String` | Yes | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `Boolean` | No | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | `Boolean` | No | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | `String` | No | Why there is no console output, e.g. |
| `cursor` | `Integer` | Yes | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` | `String` | Yes |  |
| `operations` | `Array` | Yes | The last 20 operations, oldest first. |
| `state` | `String` | Yes | The sandbox's state, as on Machine. |

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.MachineLog.load({ "machine_id" => "machine_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MachineLogEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MachineMetricEntity

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

```ruby
machine_metric = client.MachineMetric
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cpuCount` | `Integer` | Yes | vCPUs. |
| `cpuUsedPct` | `Float` | Yes | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | `Float` | No | Storage reads, bytes per second over 90 s. |
| `diskTotal` | `Integer` | Yes | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `Integer` | No | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | `Float` | No | Storage writes, bytes per second over 90 s. |
| `gpuCount` | `Integer` | No | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | `Integer` | No | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | `Integer` | No | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | `Float` | No | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | `Integer` | Yes | Memory size. |
| `memUsed` | `Integer` | Yes | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | `Float` | No | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | `Float` | No | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` | `String` | Yes |  |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `machine_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.MachineMetric.list({ "machine_id" => "example" })
results.each { |item| puts item.data_get }
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MachineMetricEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MachineSecretEntity

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

```ruby
machine_secret = client.MachineSecret
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `directSecrets` | `Array` | Yes | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | `Array` | Yes | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | `Hash` | No | Managed environment and public CA installation. |
| `items` | `Array` | Yes | Effective selected Secrets, including proxy all. |
| `proxy` | `Hash` | No | Last node acknowledgement, not continuous health. |
| `secrets` | `Object` | Yes | Proxy selection only. |
| `usage` | `Array` | No | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | `Integer` | Yes | Version of this sandbox's selection configuration. |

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

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.MachineSecret.load({ "machine_id" => "machine_id" })
```

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.MachineSecret.create({
  "machine_id" => "example_machine_id", # String
  "directSecrets" => [], # Array
  "envSecrets" => [], # Array
  "items" => [], # Array
  "secrets" => "example_secrets", # Object
  "version" => 1, # Integer
})
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. Returns the updated entity and raises on error.

```ruby
result = client.MachineSecret.update({
  "machine_id" => "machine_id",
  # Fields to update
})
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MachineSecretEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MachineVaultEntity

What the Vault writes into a sandbox; update writes the current items into it now.

```ruby
machine_vault = client.MachineVault
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `applied` | `Object` | No | The last write into the machine; null: none yet. |
| `at` | `String` | No |  |
| `enabled` | `Boolean` | No | The machine takes the Vault. |
| `env` | `Array` | No | The variables exported. |
| `error` | `String` | No | Why the write failed, when it did. |
| `files` | `Array` | No | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | `Array` | No | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | `Array` | No | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | `Array` | No | Files of an earlier write removed because they no longer apply. |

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

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.MachineVault.load({ "machine_id" => "machine_id" })
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. Returns the updated entity and raises on error.

```ruby
result = client.MachineVault.update({
  "machine_id" => "machine_id",
  # Fields to update
})
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MachineVaultEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MeEntity

The account the key belongs to, with the sandbox sizes it gets.

```ruby
me = client.Me
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `activated` | `Boolean` | No | This account passed the invite gate (admins always have). |
| `admin` | `Boolean` | No | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | `String` | No | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | `Array` | No | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | `Boolean` | No | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` | `String` | No |  |
| `billingEnabled` | `Boolean` | No | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | `String` | No | Browser sessions only. |
| `directSecretRefs` | `Boolean` | No | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | `Boolean` | No | An administrator disabled the account. |
| `diskResize` | `String` | No | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | `String` | No | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | `Boolean` | No | This server emails workspace invites (server.json `email`). |
| `exportOnly` | `Boolean` | No | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | `Integer` | No | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | `Array` | No | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | `Boolean` | No | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | `String` | No | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | `String` | Yes | GitHub login at last sign-in (display only). |
| `macQueue` | `Boolean` | No | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | `Boolean` | No | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | `Boolean` | No | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | `Boolean` | No | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` | `String` | No |  |
| `networkPolicy` | `Boolean` | No | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | `Boolean` | No | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | `Object` | No | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | `String` | No | Set for a workspace API key: its workspace. |
| `paidActivation` | `Boolean` | No | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | `Array` | No | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | `Boolean` | No | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | `String` | No | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | `Integer` | Yes | Instabox user ID. |
| `waitlist` | `Hash` | No | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | `Boolean` | No | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | `Array` | No | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.Me.load()
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MeEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## MemberEntity

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

```ruby
member = client.Member
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes | When they joined. |
| `email` | `String` | No | Verified email, when available. |
| `id` | `String` | No |  |
| `login` | `String` | Yes |  |
| `role` | `String` | Yes |  |
| `userId` | `Integer` | Yes |  |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `org_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Member.list({ "org_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```ruby
result = client.Member.update({
  "id" => 1,
  "org_id" => "org_id",
  # Fields to update
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.Member.remove({ "id" => 1, "org_id" => "org_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `MemberEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## OomClaimEntity

The newest out-of-memory kill of a background job's processes in a sandbox.

```ruby
oom_claim = client.OomClaim
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `anonRssBytes` | `Integer` | Yes | The anonymous part of rssBytes. |
| `at` | `String` | Yes | When it was killed (to about a second). |
| `bootId` | `String` | No | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | `Boolean` | Yes | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` | `Integer` | Yes |  |
| `process` | `String` | Yes | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | `Integer` | Yes | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | `Integer` | No | The killed process's user ID, when the kernel logged it. |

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

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.OomClaim.create({
  "machine_id" => "example_machine_id", # String
  "bootId" => "example_bootId", # String
  "cgroup" => true, # Boolean
})
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `OomClaimEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## OperationEntity

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

```ruby
operation = client.Operation
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `error` | `Object` | Yes |  |
| `forkInherited` | `Boolean` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `String` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` | `String` | Yes |  |
| `machine` | `Object` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `String` | Yes |  |
| `phase` | `String` | No | Free text progress, e.g. |
| `scheduledAt` | `String` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `String` | Yes | `succeeded` and `failed` are terminal. |
| `trigger` | `String` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Object` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `String` | Yes |  |
| `updatedAt` | `String` | Yes |  |

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.Operation.load({ "id" => "operation_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `OperationEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## OrgEntity

A workspace (an org) you belong to, with its limits and this month's usage.

```ruby
org = client.Org
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allowedSpecs` | `Array` | No | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | `Hash` | No | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | `String` | No | Set while a workspace has no card on file. |
| `createdAt` | `String` | Yes |  |
| `disabledAt` | `String` | No | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` | `String` | Yes |  |
| `kind` | `String` | Yes | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` | `Hash` | No |  |
| `name` | `String` | Yes |  |
| `personal` | `Boolean` | Yes | `kind` is `personal`. |
| `purgeAt` | `String` | No | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | `String` | No | Your role in the org. |
| `tier` | `String` | Yes |  |
| `usage` | `Hash` | No | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Org.list
results.each { |item| puts item.data_get }
```

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.Org.load({ "id" => "org_id" })
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```ruby
result = client.Org.update({
  "id" => "org_id",
  # Fields to update
})
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `OrgEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## PortEntity

An HTTP port of a sandbox given an HTTPS URL, public or private.

```ruby
port = client.Port
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `access` | `String` | Yes | `public`: anyone with the URL. |
| `address` | `String` | No | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` | `String` | Yes |  |
| `expiresAt` | `NilClass` | No | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | `String` | Yes | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` | `String` | Yes |  |
| `name` | `String` | Yes | Omitted: the current name, or "Port N" for a new port. |
| `port` | `Integer` | Yes | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `String` | No | `http`: an HTTPS URL. |
| `rotateToken` | `Boolean` | No | With a private port: a new token, returned in the response; connections that used the old one close. |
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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Port.list
results.each { |item| puts item.data_get }
```

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.Port.create({
  "machine_id" => "example_machine_id", # String
  "port" => 1, # Integer
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.Port.remove({ "id" => 1, "machine_id" => "machine_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `PortEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## ProcessEntity

A process in a sandbox, live or as last seen.

```ruby
process = client.Process
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `String` | Yes | The full command line. |
| `cpuPercent` | `Float` | Yes |  |
| `elapsedSeconds` | `Integer` | Yes |  |
| `memPercent` | `Float` | Yes |  |
| `pid` | `Integer` | Yes |  |
| `ppid` | `Integer` | Yes |  |
| `user` | `String` | Yes |  |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `machine_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Process.list({ "machine_id" => "example" })
results.each { |item| puts item.data_get }
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `ProcessEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## SecretEntity

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

```ruby
secret = client.Secret
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `delivery` | `String` | Yes | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `Array` | Yes | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | `String` | Yes | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | `String` | Yes | A unique environment variable name within an org. |
| `orgId` | `String` | Yes |  |
| `size` | `Integer` | Yes | Raw value size in bytes. |
| `updatedAt` | `String` | Yes |  |
| `value` | `String` | No | UTF-8 text without NUL, at most 65536 bytes. |
| `version` | `Integer` | Yes |  |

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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `org_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Secret.list({ "org_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```ruby
result = client.Secret.update({
  "id" => "secret_id",
  "org_id" => "org_id",
  # Fields to update
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.Secret.remove({ "id" => "secret_id", "org_id" => "org_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `SecretEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## SecretImportEntity

A batch of workspace secrets created or replaced in one call.

```ruby
secret_import = client.SecretImport
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `delivery` | `String` | No | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `Array` | No | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` | `Array` | Yes |  |
| `values` | `Hash` | No | Names and values to replace atomically; omitted names stay unchanged. |

### Field Usage by Operation

| Field | create |
| --- | --- |
| `delivery` | Yes |
| `hosts` | - |
| `items` | - |
| `values` | Yes |

### Operations

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.SecretImport.create({
  "org_id" => "example_org_id", # String
  "delivery" => "example_delivery", # String
  "values" => {}, # Hash
})
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `SecretImportEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## SnapshotEntity

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

```ruby
snapshot = client.Snapshot
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `dataSizeBytes` | `Integer` | No | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | `Object` | No | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` | `String` | No |  |
| `error` | `String` | No | Why a `failed` snapshot failed. |
| `exclusiveBytes` | `Integer` | No | No longer computed; servers leave it out. |
| `forFork` | `Boolean` | No | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | `String` | No | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `String` | Yes | `sn_...` (`im_...` for older snapshots). |
| `name` | `String` | Yes | Unique among the org's live snapshots. |
| `orgId` | `String` | Yes | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | `String` | No | When the visibility became community or official. |
| `publisherLogin` | `String` | No | Who shared or published it. |
| `rootOnly` | `Boolean` | No | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | `Integer` | Yes | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | `Boolean` | No | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` | `String` | Yes |  |
| `sourceSnapshotSeq` | `Integer` | Yes | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `String` | Yes | `ready` can be used. |
| `template` | `Hash` | Yes |  |
| `visibility` | `String` | No | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Snapshot.list
results.each { |item| puts item.data_get }
```

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.Snapshot.load({ "id" => "snapshot_id" })
```

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.Snapshot.create({
  "machine_id" => "example_machine_id", # String
  "name" => "example_name", # String
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.Snapshot.remove({ "id" => "snapshot_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `SnapshotEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## SshTokenEntity

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

```ruby
ssh_token = client.SshToken
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `background` | `Boolean` | No | True for a background token. |
| `backgroundActive` | `Boolean` | No | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `String` | No | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` | `String` | No |  |
| `expiresAt` | `String` | No | Absent: the token does not expire (`noExpiry`). |
| `host` | `String` | No | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | `String` | No | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | `String` | Yes | Connection ID (`cn_…`) of the token's grant. |
| `machineId` | `String` | No |  |
| `moshCommand` | `String` | No | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | `String` | Yes | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | `Boolean` | No | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` | `Integer` | No |  |
| `revokedAt` | `String` | No |  |
| `token` | `String` | No | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | `Integer` | No | Default 604800 (7 days), max 2592000 (30 days). |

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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `machine_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.SshToken.list({ "machine_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.SshToken.create({
  "machine_id" => "example_machine_id", # String
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.SshToken.remove({ "id" => "ssh_token_id", "machine_id" => "machine_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `SshTokenEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## TemplateEntity

A template a sandbox can be created from.

```ruby
template = client.Template
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `arch` | `String` | Yes |  |
| `capabilities` | `Array` | No | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | `Boolean` | No | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | `Boolean` | No | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | `Hash` | Yes | A sandbox's size. |
| `description` | `String` | No |  |
| `digest` | `String` | Yes | sha256:<rootfs sha> |
| `gpu` | `Boolean` | No | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | `String` | No | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | `Array` | No | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | `Boolean` | No | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` | `String` | Yes |  |
| `kernel` | `String` | No | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | `Boolean` | No | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | `Object` | No | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | `String` | No | The template's guest OS. |
| `ownSize` | `Boolean` | No | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | `String` | No | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | `Boolean` | No | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | `Array` | No | The sizes `preboot` applies to. |
| `restricted` | `Boolean` | No | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | `Hash` | No | Software baked into the template, e.g. |
| `sizes` | `Array` | No | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | `Boolean` | No | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` | `String` | Yes |  |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Template.list
results.each { |item| puts item.data_get }
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `TemplateEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## UploadUrlEntity

A short-lived signed URL that uploads one file into a sandbox.

```ruby
upload_url = client.UploadUrl
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `String` | Yes |  |
| `expiresInSeconds` | `Integer` | No | Lifetime; default 900. |
| `maxBytes` | `Integer` | Yes | The largest body the URL takes (5 GiB). |
| `method` | `String` | Yes |  |
| `mode` | `String` | No | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | `Boolean` | No | Create missing parent directories. |
| `path` | `String` | Yes | Absolute path of the file to write. |
| `url` | `String` | Yes | PUT the file's raw bytes here; it carries its own credential. |

### Operations

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.UploadUrl.create({
  "machine_id" => "example_machine_id", # String
  "path" => "example_path", # String
})
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `UploadUrlEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## UsageEntity

The account's storage use, limits, this month's cost and credit balance.

```ruby
usage = client.Usage
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allocatedDiskGiB` | `Integer` | No | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | `Object` | Yes | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | `Object` | No | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | `Integer` | Yes | No longer computed: always 0. |
| `images` | `Integer` | Yes | Deprecated: `snapshots` (same value). |
| `limits` | `Hash` | Yes | Your limits. |
| `logicalBytes` | `Integer` | Yes | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | `Integer` | Yes | Your sandboxes, in any state. |
| `org` | `Object` | No | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | `Integer` | Yes | Your snapshots. |
| `storage` | `Object` | No | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | `Integer` | Yes | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

### Operations

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.Usage.load()
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `UsageEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## UsageMachineEntity

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

```ruby
usage_machine = client.UsageMachine
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `computeUSD` | `Float` | Yes | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | `String` | No | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | `Integer` | Yes | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | `Float` | Yes | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | `Integer` | Yes | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | `Float` | Yes | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | `Boolean` | Yes | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | `Integer` | No | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | `String` | No | Their GPU type; absent without one. |
| `gpuUSD` | `Float` | No | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | `Integer` | No | The sandbox's GPUs; absent without one. |
| `id` | `String` | Yes |  |
| `memGiBSeconds` | `Float` | Yes | Memory GiB times running seconds. |
| `metadata` | `Hash` | Yes | The sandbox's metadata; `{}` without any. |
| `name` | `Object` | Yes | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | `Integer` | Yes | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | `Integer` | Yes | vCPUs times running seconds. |

### Operations

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria (call with no argument to list all). Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.UsageMachine.list
results.each { |item| puts item.data_get }
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `UsageMachineEntity` instance with the same client and
options.

#### `get_name -> String`

Return the entity name.


---

## WebhookEntity

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

```ruby
webhook = client.Webhook
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `String` | Yes |  |
| `description` | `String` | Yes |  |
| `disabledReason` | `String` | No | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` | `Boolean` | Yes |  |
| `events` | `Array` | Yes |  |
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

#### `list(reqmatch = nil, ctrl = nil) -> Array`

List entities matching the given criteria. The match must include `org_id`. Returns an array of entities, one per record; `data_get` reads each record. Raises on error.

```ruby
results = client.Webhook.list({ "org_id" => "example" })
results.each { |item| puts item.data_get }
```

#### `load(reqmatch, ctrl = nil) -> result`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get` reads, and raises on error.

```ruby
result = client.Webhook.load({ "id" => "webhook_id", "org_id" => "org_id" })
```

#### `create(reqdata, ctrl = nil) -> result`

Create a new entity with the given data. Returns the created entity and raises on error.

```ruby
result = client.Webhook.create({
  "org_id" => "example_org_id", # String
  "events" => [], # Array
  "url" => "example_url", # String
})
```

#### `update(reqdata, ctrl = nil) -> result`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```ruby
result = client.Webhook.update({
  "id" => "webhook_id",
  "org_id" => "org_id",
  # Fields to update
})
```

#### `remove(reqmatch, ctrl = nil) -> result`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```ruby
result = client.Webhook.remove({ "id" => "webhook_id", "org_id" => "org_id" })
```

### Common Methods

#### `data_get -> Hash`

Get the entity data. Returns a copy of the current data.

#### `data_set(data)`

Set the entity data.

#### `match_get -> Hash`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make -> Entity`

Create a new `WebhookEntity` instance with the same client and
options.

#### `get_name -> String`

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

```ruby
client = InstaboxSDK.new({
  "feature" => {
    "debug" => { "active" => true },
    "idempotency" => { "active" => true },
    "metrics" => { "active" => true },
    "paging" => { "active" => true },
    "ratelimit" => { "active" => true },
    "retry" => { "active" => true },
    "secrets" => { "active" => true },
    "test" => { "active" => true },
    "timeout" => { "active" => true },
  },
})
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

