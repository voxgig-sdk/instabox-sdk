# Instabox Python SDK Reference

Complete API reference for the Instabox Python SDK.


## InstaboxSDK

### Constructor

```python
from instabox_sdk import InstaboxSDK

client = InstaboxSDK(options)
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `dict` | SDK configuration options, listed under [Client options](#client-options). |

### Static Methods

#### `InstaboxSDK.test(testopts=None, sdkopts=None)`

Create a test client with mock features active. Both arguments may be `None`.

```python
client = InstaboxSDK.test()
```


### Instance Methods

#### `ActivityLease(data=None)`

Create a new `ActivityLeaseEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `App(data=None)`

Create a new `AppEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `AppTemplate(data=None)`

Create a new `AppTemplateEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Delivery(data=None)`

Create a new `DeliveryEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ExecHistoryEntry(data=None)`

Create a new `ExecHistoryEntryEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Export(data=None)`

Create a new `ExportEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `ExportSource(data=None)`

Create a new `ExportSourceEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `FeedbackReport(data=None)`

Create a new `FeedbackReportEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `File(data=None)`

Create a new `FileEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GithubJob(data=None)`

Create a new `GithubJobEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GithubJobStat(data=None)`

Create a new `GithubJobStatEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `GpuQueue(data=None)`

Create a new `GpuQueueEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Identity(data=None)`

Create a new `IdentityEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Invite(data=None)`

Create a new `InviteEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `InviteCode(data=None)`

Create a new `InviteCodeEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MacQueue(data=None)`

Create a new `MacQueueEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Machine(data=None)`

Create a new `MachineEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineIdentity(data=None)`

Create a new `MachineIdentityEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineLog(data=None)`

Create a new `MachineLogEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineMetric(data=None)`

Create a new `MachineMetricEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineSecret(data=None)`

Create a new `MachineSecretEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `MachineVault(data=None)`

Create a new `MachineVaultEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Me(data=None)`

Create a new `MeEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Member(data=None)`

Create a new `MemberEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `OomClaim(data=None)`

Create a new `OomClaimEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Operation(data=None)`

Create a new `OperationEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Org(data=None)`

Create a new `OrgEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Port(data=None)`

Create a new `PortEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Process(data=None)`

Create a new `ProcessEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Secret(data=None)`

Create a new `SecretEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `SecretImport(data=None)`

Create a new `SecretImportEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Snapshot(data=None)`

Create a new `SnapshotEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `SshToken(data=None)`

Create a new `SshTokenEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Template(data=None)`

Create a new `TemplateEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `UploadUrl(data=None)`

Create a new `UploadUrlEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Usage(data=None)`

Create a new `UsageEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `UsageMachine(data=None)`

Create a new `UsageMachineEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `Webhook(data=None)`

Create a new `WebhookEntity` instance. Pass `None` for none.
Its `active` member is an entity option; any other member starts the
entity's match, such as a parent path parameter.

#### `options_map() -> dict`

Return a deep copy of the current SDK options.

#### `get_utility() -> Utility`

Return a copy of the SDK utility object.

#### `direct(fetchargs=None) -> dict`

Make a direct HTTP request to any API endpoint. Returns a result `dict` with `ok`, `status`, `headers`, `data`, and `text` (or `err` on failure). This escape hatch never raises — branch on `result["ok"]`.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs["path"]` | `str` | URL path with optional `{param}` placeholders. |
| `fetchargs["method"]` | `str` | HTTP method (default: `"GET"`). |
| `fetchargs["params"]` | `dict` | Path parameter values. |
| `fetchargs["query"]` | `dict` | Query string parameters. |
| `fetchargs["headers"]` | `dict` | Request headers (merged with defaults). |
| `fetchargs["body"]` | `any` | Request body (dicts are JSON-serialized). |

**Returns:** `result_dict`

#### `prepare(fetchargs=None) -> dict`

Prepare a fetch definition without sending. Returns the `fetchdef` and raises on error.


---

## ActivityLeaseEntity

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

```python
activity_lease = client.ActivityLease()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `str` | Yes |  |
| `id` | `str` | Yes |  |
| `machineId` | `str` | Yes |  |
| `ttlSeconds` | `int` | No | 30-3600 seconds; 0 or absent uses 300. |

### Operations

#### `update(reqdata, ctrl=None) -> ActivityLeaseEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.ActivityLease().update({
    "id": "activity_lease_id",
    "machine_id": "machine_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> ActivityLeaseEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.ActivityLease().remove({"id": "activity_lease_id", "machine_id": "machine_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ActivityLeaseEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## AppEntity

The preparation status of the app a sandbox runs (null when it runs none).

```python
app = client.App()
```

### Operations

#### `load(reqmatch, ctrl=None) -> AppEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.App().load({"machine_id": "machine_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `AppEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## AppTemplateEntity

A released app template the workspace can give a sandbox's app.

```python
app_template = client.AppTemplate()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `authorGithub` | `str` | No |  |
| `authors` | `list` | No |  |
| `availableGpu` | `str` | No |  |
| `extras` | `list` | No |  |
| `gpus` | `list` | Yes |  |
| `id` | `str` | Yes |  |
| `installCount` | `int` | No |  |
| `installScope` | `str` | No |  |
| `kind` | `str` | No |  |
| `recipeUrl` | `str` | No |  |
| `title` | `str` | Yes |  |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[AppTemplateEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.AppTemplate().list()
for app_template in results:
    print(app_template.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `AppTemplateEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## DeliveryEntity

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

```python
delivery = client.Delivery()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `attemptLog` | `list` | Yes |  |
| `attempts` | `int` | Yes |  |
| `createdAt` | `str` | Yes |  |
| `eventId` | `str` | Yes |  |
| `eventType` | `str` | Yes |  |
| `id` | `str` | Yes |  |
| `lastAttemptAt` | `str` | No |  |
| `lastError` | `str` | No |  |
| `lastStatus` | `int` | No |  |
| `nextAttemptAt` | `str` | No | Pending only. |
| `payload` | `dict` | Yes | The body of every webhook request. |
| `retryable` | `bool` | Yes | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` | `str` | Yes |  |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[DeliveryEntity]`

List entities matching the given criteria. The match must include `org_id`, `webhook_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Delivery().list({"org_id": "example", "webhook_id": "example"})
for delivery in results:
    print(delivery.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `DeliveryEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ExecHistoryEntryEntity

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

```python
exec_history_entry = client.ExecHistoryEntry()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `str` | Yes | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | `str` | No | The request's `cwd` (absent: HOME). |
| `durationMs` | `int` | Yes |  |
| `endedAt` | `str` | Yes |  |
| `exitCode` | `int` | Yes | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | `str` | Yes | Command ID (`ex_…`). |
| `machineId` | `str` | Yes |  |
| `outputTruncated` | `bool` | Yes | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | `str` | No | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` | `str` | Yes |  |
| `status` | `str` | Yes | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | `str` | No | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | `int` | Yes | Size of the stored stderr. |
| `stdout` | `str` | No | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | `int` | Yes | Size of the stored stdout. |
| `streamed` | `bool` | Yes | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` | `bool` | Yes |  |
| `truncated` | `bool` | Yes | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | `int` | Yes | The account that ran it. |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[ExecHistoryEntryEntity]`

List entities matching the given criteria. The match must include `machine_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.ExecHistoryEntry().list({"machine_id": "example"})
for exec_history_entry in results:
    print(exec_history_entry.data_get())
```

#### `load(reqmatch, ctrl=None) -> ExecHistoryEntryEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.ExecHistoryEntry().load({"id": "exec_history_entry_id", "machine_id": "machine_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ExecHistoryEntryEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ExportEntity

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

```python
export = client.Export()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `bytes` | `int` | Yes | The archive's size, once ready. |
| `createdAt` | `str` | Yes |  |
| `error` | `str` | No |  |
| `expiresAt` | `str` | No | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | `str` | Yes | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `str` | Yes | `exp_...` |
| `machineId` | `str` | No |  |
| `name` | `str` | Yes | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` | `str` | Yes |  |
| `readyAt` | `str` | No |  |
| `requestedBy` | `int` | No |  |
| `savedAt` | `str` | No | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | `str` | No | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` | `str` | No |  |
| `status` | `str` | Yes | `ready`: download it. |

### Operations

#### `load(reqmatch, ctrl=None) -> ExportEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Export().load({"id": "export_id"})
```

#### `create(reqdata, ctrl=None) -> ExportEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.Export().create({
    "org_id": "example_org_id",  # str
})
```

### Files

This entity keeps file content in a binary slot beside its record. A slot's
bytes never enter `data_get()`: they move through the slot's handle,
`export.binary("download")`, and each call of the handle is one run
of the entity's own operation on the slot's endpoint, so every pipeline
hook and every active feature applies to it.

| Slot | Read by | Written by | Media type |
| --- | --- | --- | --- |
| `download` | `load` |  | `application/gzip` |

#### Handle methods

| Method | Resolves to | Description |
| --- | --- | --- |
| `bytes(opts=None, ctrl=None)` | `bytes` | The whole content, within `maxBuffer`. |
| `put(source, opts=None, ctrl=None)` | `ExportEntity` | Sends a source as the content, and returns the entity. |

`bytes()` reads the whole content into memory, within the client's `maxBuffer` option, and `put()` sends content held in memory.
The control, `ctrl`, takes the caller's `"signal"`: a `threading.Event`, or any object with `is_set()`, set once the call is cancelled.
A slot the entity does not have fails with `binary_slot_unknown`, and a
read or a write the slot does not offer with `binary_slot_direction`.

Read a slot:

```python
export = client.Export()
export.match_set({"id": "export_id"})

content = export.binary("download").bytes()
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ExportEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ExportSourceEntity

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

```python
export_source = client.ExportSource()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `dataSizeBytes` | `int` | Yes | The size of its `/data` disk. |
| `export` | `dict` | No | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | `bool` | No | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` | `str` | Yes |  |
| `kind` | `str` | Yes |  |
| `name` | `str` | Yes |  |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[ExportSourceEntity]`

List entities matching the given criteria. The match must include `org_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.ExportSource().list({"org_id": "example"})
for export_source in results:
    print(export_source.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ExportSourceEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## FeedbackReportEntity

A feedback report, filed with the account's support ticket.

```python
feedback_report = client.FeedbackReport()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `area` | `str` | No |  |
| `client_version` | `str` | No |  |
| `command` | `str` | No |  |
| `component` | `str` | No |  |
| `detail` | `str` | No |  |
| `doc_ref` | `str` | No |  |
| `error` | `str` | No |  |
| `expected` | `str` | No |  |
| `id` | `str` | Yes |  |
| `os` | `str` | No |  |
| `sandbox` | `str` | No |  |
| `severity` | `str` | No |  |
| `status` | `str` | Yes |  |
| `ticket` | `dict` | No |  |
| `title` | `str` | No |  |
| `type` | `str` | No |  |
| `workaround` | `str` | No |  |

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

#### `create(reqdata, ctrl=None) -> FeedbackReportEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.FeedbackReport().create({
    "component": "example_component",  # str
    "detail": "example_detail",  # str
    "title": "example_title",  # str
    "type": "example_type",  # str
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `FeedbackReportEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## FileEntity

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

```python
file = client.File()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `binary` | `bool` | No | The file is not UTF-8 text; content is empty. |
| `content` | `str` | No | A text file's content (UTF-8). |
| `created` | `bool` | No | The file is new (201); false when it replaced one (200). |
| `entries` | `list` | No | A directory's entries, directories first, then by name. |
| `modTime` | `str` | No |  |
| `mode` | `str` | Yes | As ls -l, for example drwxr-xr-x. |
| `name` | `str` | No |  |
| `path` | `str` | No | The path read, with symbolic links resolved. |
| `sha256` | `str` | No | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | `int` | Yes | Bytes; 0 for a directory. |
| `target` | `str` | No | A symbolic link's target, as stored. |
| `truncated` | `bool` | No | The directory has more entries, or the file more bytes, than returned. |
| `type` | `str` | No |  |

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

#### `list(reqmatch=None, ctrl=None) -> list[FileEntity]`

List entities matching the given criteria. The match must include `machine_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.File().list({"machine_id": "example"})
for file in results:
    print(file.data_get())
```

#### `load(reqmatch, ctrl=None) -> FileEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.File().load({"machine_id": "machine_id"})
```

#### `update(reqdata, ctrl=None) -> FileEntity`

Update an existing entity. Returns the updated entity and raises on error.

```python
result = client.File().update({
    "machine_id": "machine_id",
    "path": "path",
    # Fields to update
})
```

Sends its body unencoded, as `application/octet-stream`: pass it as `$body`, `bytes`, `bytearray`, `memoryview`, a `str` or a file object. A file object is read in full before the request is sent, so that a retry sends the same bytes.

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `FileEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## GithubJobEntity

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

```python
github_job = client.GithubJob()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `actor` | `str` | No | The GitHub login that triggered its run; left out for a job recorded before it was. |
| `branch` | `str` | No | Its run's head branch; left out for a job recorded before it was. |
| `commit` | `str` | No | Its run's head commit SHA; left out for a job recorded before it was. |
| `completedAt` | `str` | No |  |
| `completionSource` | `str` | No | How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox… |
| `conclusion` | `str` | No | GitHub's conclusion once completed: success, failure, cancelled... |
| `createdAt` | `str` | Yes | When GitHub queued it. |
| `id` | `int` | Yes | The GitHub workflow job ID. |
| `job` | `str` | No |  |
| `labels` | `list` | Yes | The job's runs-on labels. |
| `machineId` | `str` | No | The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box. |
| `ranOn` | `str` | No | The runner GitHub ran the job on. |
| `readyAt` | `str` | No | When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt). |
| `reason` | `str` | No | Why the job waits, was refused or failed. |
| `repo` | `str` | Yes | owner/name |
| `size` | `str` | No | The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them. |
| `snapshot` | `str` | No | The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g. |
| `startedAt` | `str` | No | When a runner took it; the wait is from createdAt. |
| `state` | `str` | Yes |  |
| `wait` | `str` | No | What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it… |
| `workflow` | `str` | No |  |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[GithubJobEntity]`

List entities matching the given criteria. The match must include `org_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.GithubJob().list({"org_id": "example"})
for github_job in results:
    print(github_job.data_get())
```

#### `load(reqmatch, ctrl=None) -> GithubJobEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.GithubJob().load({"id": 1, "org_id": "org_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `GithubJobEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## GithubJobStatEntity

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

```python
github_job_stat = client.GithubJobStat()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `buckets` | `list` | No | With step: every step from from, oldest first. |
| `bySize` | `list` | Yes | Each size with jobs, small to large. |
| `days` | `int` | Yes | How many days, today included. |
| `jobs` | `int` | Yes | Jobs queued. |
| `passed` | `int` | Yes | Of those, jobs with conclusion `success`. |
| `perDay` | `list` | Yes | Every day, oldest first. |
| `ran` | `int` | Yes | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | `dict` | No | Seconds from a runner taking the job to its end. |
| `step` | `int` | No | The step asked for, in seconds. |
| `wait` | `dict` | No | Seconds from queued to a runner taking the job. |

### Operations

#### `load(reqmatch, ctrl=None) -> GithubJobStatEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.GithubJobStat().load({"org_id": "org_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `GithubJobStatEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## GpuQueueEntity

A request waiting in the queue for a GPU sandbox; remove cancels it.

```python
gpu_queue = client.GpuQueue()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cancelling` | `bool` | No | As in `MachineQueue`. |
| `enqueuedAt` | `str` | Yes |  |
| `expiresAt` | `str` | Yes |  |
| `gpuType` | `str` | Yes |  |
| `gpus` | `int` | Yes |  |
| `id` | `str` | Yes |  |
| `kind` | `str` | Yes | As in `MachineQueue`. |
| `machineId` | `str` | Yes |  |
| `machineName` | `str` | No | The sandbox's name; absent once it is deleted. |
| `orgId` | `str` | Yes |  |
| `position` | `int` | No | As in `MachineQueue`; absent unless queued. |
| `reason` | `str` | No | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | `str` | No | When the entry ended; absent while live. |
| `state` | `str` | Yes | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[GpuQueueEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.GpuQueue().list()
for gpu_queue in results:
    print(gpu_queue.data_get())
```

#### `remove(reqmatch, ctrl=None) -> GpuQueueEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.GpuQueue().remove({"id": "gpu_queue_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `GpuQueueEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## IdentityEntity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

```python
identity = client.Identity()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `audience` | `str` | Yes | The tokens' aud claim. |
| `claimMetadata` | `list` | Yes | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` | `str` | Yes |  |
| `header` | `str` | Yes | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | `list` | Yes | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` | `str` | Yes |  |
| `name` | `str` | Yes | A machine identity's name, unique within an org. |
| `orgId` | `str` | Yes |  |
| `updatedAt` | `str` | Yes |  |
| `version` | `int` | Yes |  |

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

#### `list(reqmatch=None, ctrl=None) -> list[IdentityEntity]`

List entities matching the given criteria. The match must include `org_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Identity().list({"org_id": "example"})
for identity in results:
    print(identity.data_get())
```

#### `update(reqdata, ctrl=None) -> IdentityEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.Identity().update({
    "id": "identity_id",
    "org_id": "org_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> IdentityEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Identity().remove({"id": "identity_id", "org_id": "org_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `IdentityEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## InviteEntity

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

```python
invite = client.Invite()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `str` | Yes |  |
| `createdBy` | `int` | Yes |  |
| `email` | `str` | No | Where the invite was emailed, lowercased. |
| `expiresAt` | `str` | Yes |  |
| `id` | `str` | Yes |  |
| `orgId` | `str` | Yes |  |
| `redeemedAt` | `str` | No |  |
| `redeemedBy` | `int` | No |  |
| `revokedAt` | `str` | No |  |
| `role` | `str` | Yes | The role the invitee joins with (default member). |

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

#### `list(reqmatch=None, ctrl=None) -> list[InviteEntity]`

List entities matching the given criteria. The match must include `org_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Invite().list({"org_id": "example"})
for invite in results:
    print(invite.data_get())
```

#### `create(reqdata, ctrl=None) -> InviteEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.Invite().create({
    "org_id": "example_org_id",  # str
    "email": "example_email",  # str
})
```

#### `remove(reqmatch, ctrl=None) -> InviteEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Invite().remove({"id": "invite_id", "org_id": "org_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `InviteEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## InviteCodeEntity

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

```python
invite_code = client.InviteCode()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `code` | `str` | Yes | The code to hand out. |
| `createdAt` | `str` | Yes |  |
| `maxUses` | `int` | Yes | How many people the workspace's codes let in together. |
| `redeemers` | `list` | Yes | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `str` | Yes | `used`: nobody else can join with it. |
| `useCount` | `int` | Yes | How many people joined with any of the workspace's codes. |

### Operations

#### `load(reqmatch, ctrl=None) -> InviteCodeEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.InviteCode().load({"org_id": "org_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `InviteCodeEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MacQueueEntity

A request waiting for a Mac sandbox; remove cancels it.

```python
mac_queue = client.MacQueue()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `str` | No |  |

### Operations

#### `remove(reqmatch, ctrl=None) -> MacQueueEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.MacQueue().remove({"id": "mac_queue_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MacQueueEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MachineEntity

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

```python
machine = client.Machine()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `abuseLock` | `dict` | No | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | `bool` | No | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | `list` | No | Optional services to start for the selected app template. |
| `appTemplateId` | `str` | No | A released app template from the Dashboard catalog. |
| `apply` | `str` | No | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | `str \| None` | No | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | `int` | No | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | `int \| None` | Yes | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | `str` | No | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `bool` | No | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | `dict` | No | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `str` | No | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | `str \| None` | Yes | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` | `str` | Yes |  |
| `createdByApp` | `dict` | No | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | `int` | No | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | `str \| None` | No | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | `str` | Yes | Default: running. |
| `directSecrets` | `list` | No | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | `bool` | No | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | `dict` | No | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | `list` | No | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | `list` | No | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` | `Any` | No |  |
| `failFast` | `bool` | No | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | `bool` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `str` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | `bool` | No | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | `str` | No | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | `int` | No | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | `str` | Yes | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` | `str` | Yes |  |
| `identities` | `list` | No | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | `Any` | No | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | `str` | No | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` | `dict` | No |  |
| `lastOom` | `dict` | No | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | `Any` | No | The Mac lease a macOS sandbox runs under. |
| `machine` | `Any` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `str` | No |  |
| `maxRunMinutes` | `int` | Yes | Maximum continuous runtime in minutes. |
| `memMiB` | `int` | No | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | `dict` | Yes | String labels. |
| `model` | `str` | No | Ignored: every Mac is the same. |
| `name` | `str` | Yes | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | `dict` | No | The sandbox's outbound network policy. |
| `oomKills` | `int` | No | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | `str \| None` | Yes | The active operation, if any. |
| `orgId` | `str` | Yes | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | `int` | No | Storage (`/data`) size in GiB. |
| `phase` | `str` | No | Free text progress, e.g. |
| `pool` | `str` | No | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | `dict` | No | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | `str` | No | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | `int` | Yes | Increases with each accepted change. |
| `rootDiskGiB` | `int` | No | System files size in GiB. |
| `runStartedAt` | `str \| None` | Yes | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` | `dict` | Yes |  |
| `scheduledAt` | `str` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | `Any` | No | Proxy Secrets from this org. |
| `snapshot` | `dict` | No |  |
| `snapshotId` | `str` | No | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | `dict` | Yes | A sandbox's size. |
| `state` | `str` | Yes | `succeeded` and `failed` are terminal. |
| `storage` | `dict` | Yes | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | `bool` | No | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` | `dict` | Yes |  |
| `templateId` | `str` | No | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | `str` | No | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | `str` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Any` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `str` | No |  |
| `updatedAt` | `str` | Yes |  |
| `vault` | `bool` | Yes | Whether legacy Vault delivery is enabled. |
| `vcpus` | `int` | No | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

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

#### `list(reqmatch=None, ctrl=None) -> list[MachineEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.Machine().list()
for machine in results:
    print(machine.data_get())
```

#### `load(reqmatch, ctrl=None) -> MachineEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Machine().load({"id": "machine_id"})
```

#### `create(reqdata, ctrl=None) -> MachineEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.Machine().create({
})
```

#### `update(reqdata, ctrl=None) -> MachineEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.Machine().update({
    "id": "machine_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> MachineEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Machine().remove({"id": "machine_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MachineIdentityEntity

Which of the workspace's machine identities a sandbox uses.

```python
machine_identity = client.MachineIdentity()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `identities` | `list` | Yes |  |
| `items` | `list` | Yes |  |
| `state` | `str` | Yes | none: no selection. |

### Operations

#### `load(reqmatch, ctrl=None) -> MachineIdentityEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.MachineIdentity().load({"machine_id": "machine_id"})
```

#### `update(reqdata, ctrl=None) -> MachineIdentityEntity`

Update an existing entity. Returns the updated entity and raises on error.

```python
result = client.MachineIdentity().update({
    "machine_id": "machine_id",
    # Fields to update
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineIdentityEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MachineLogEntity

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

```python
machine_log = client.MachineLog()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `console` | `str` | Yes | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `bool` | No | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | `bool` | No | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | `str` | No | Why there is no console output, e.g. |
| `cursor` | `int` | Yes | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` | `str` | Yes |  |
| `operations` | `list` | Yes | The last 20 operations, oldest first. |
| `state` | `str` | Yes | The sandbox's state, as on Machine. |

### Operations

#### `load(reqmatch, ctrl=None) -> MachineLogEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.MachineLog().load({"machine_id": "machine_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineLogEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MachineMetricEntity

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

```python
machine_metric = client.MachineMetric()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cpuCount` | `int` | Yes | vCPUs. |
| `cpuUsedPct` | `float` | Yes | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | `float` | No | Storage reads, bytes per second over 90 s. |
| `diskTotal` | `int` | Yes | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `int` | No | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | `float` | No | Storage writes, bytes per second over 90 s. |
| `gpuCount` | `int` | No | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | `int` | No | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | `int` | No | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | `float` | No | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | `int` | Yes | Memory size. |
| `memUsed` | `int` | Yes | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | `float` | No | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | `float` | No | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` | `str` | Yes |  |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[MachineMetricEntity]`

List entities matching the given criteria. The match must include `machine_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.MachineMetric().list({"machine_id": "example"})
for machine_metric in results:
    print(machine_metric.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineMetricEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MachineSecretEntity

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

```python
machine_secret = client.MachineSecret()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `directSecrets` | `list` | Yes | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | `list` | Yes | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | `dict` | No | Managed environment and public CA installation. |
| `items` | `list` | Yes | Effective selected Secrets, including proxy all. |
| `proxy` | `dict` | No | Last node acknowledgement, not continuous health. |
| `secrets` | `Any` | Yes | Proxy selection only. |
| `usage` | `list` | No | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | `int` | Yes | Version of this sandbox's selection configuration. |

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

#### `load(reqmatch, ctrl=None) -> MachineSecretEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.MachineSecret().load({"machine_id": "machine_id"})
```

#### `create(reqdata, ctrl=None) -> MachineSecretEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.MachineSecret().create({
    "machine_id": "example_machine_id",  # str
    "directSecrets": [],  # list
    "envSecrets": [],  # list
    "items": [],  # list
    "secrets": "example_secrets",  # Any
    "version": 1,  # int
})
```

#### `update(reqdata, ctrl=None) -> MachineSecretEntity`

Update an existing entity. Returns the updated entity and raises on error.

```python
result = client.MachineSecret().update({
    "machine_id": "machine_id",
    # Fields to update
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineSecretEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MachineVaultEntity

What the Vault writes into a sandbox; update writes the current items into it now.

```python
machine_vault = client.MachineVault()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `applied` | `Any` | No | The last write into the machine; null: none yet. |
| `at` | `str` | No |  |
| `enabled` | `bool` | No | The machine takes the Vault. |
| `env` | `list` | No | The variables exported. |
| `error` | `str` | No | Why the write failed, when it did. |
| `files` | `list` | No | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | `list` | No | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | `list` | No | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | `list` | No | Files of an earlier write removed because they no longer apply. |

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

#### `load(reqmatch, ctrl=None) -> MachineVaultEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.MachineVault().load({"machine_id": "machine_id"})
```

#### `update(reqdata, ctrl=None) -> MachineVaultEntity`

Update an existing entity. Returns the updated entity and raises on error.

```python
result = client.MachineVault().update({
    "machine_id": "machine_id",
    # Fields to update
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MachineVaultEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MeEntity

The account the key belongs to, with the sandbox sizes it gets.

```python
me = client.Me()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `activated` | `bool` | No | This account passed the invite gate (admins always have). |
| `admin` | `bool` | No | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | `str` | No | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | `list` | No | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | `bool` | No | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` | `str` | No |  |
| `billingEnabled` | `bool` | No | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | `str` | No | Browser sessions only. |
| `directSecretRefs` | `bool` | No | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | `bool` | No | An administrator disabled the account. |
| `diskResize` | `str` | No | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | `str` | No | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | `bool` | No | This server emails workspace invites (server.json `email`). |
| `exportOnly` | `bool` | No | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | `int` | No | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | `list` | No | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | `bool` | No | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | `str` | No | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | `str` | Yes | GitHub login at last sign-in (display only). |
| `macQueue` | `bool` | No | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | `bool` | No | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | `bool` | No | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | `bool` | No | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` | `str` | No |  |
| `networkPolicy` | `bool` | No | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | `bool` | No | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | `Any` | No | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | `str` | No | Set for a workspace API key: its workspace. |
| `paidActivation` | `bool` | No | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | `list` | No | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | `bool` | No | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | `str` | No | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | `int` | Yes | Instabox user ID. |
| `waitlist` | `dict` | No | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | `bool` | No | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | `list` | No | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

### Operations

#### `load(reqmatch, ctrl=None) -> MeEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Me().load()
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MeEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## MemberEntity

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

```python
member = client.Member()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `str` | Yes | When they joined. |
| `email` | `str` | No | Verified email, when available. |
| `id` | `str` | No |  |
| `login` | `str` | Yes |  |
| `role` | `str` | Yes |  |
| `userId` | `int` | Yes |  |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[MemberEntity]`

List entities matching the given criteria. The match must include `org_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Member().list({"org_id": "example"})
for member in results:
    print(member.data_get())
```

#### `update(reqdata, ctrl=None) -> MemberEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.Member().update({
    "id": 1,
    "org_id": "org_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> MemberEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Member().remove({"id": 1, "org_id": "org_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `MemberEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## OomClaimEntity

The newest out-of-memory kill of a background job's processes in a sandbox.

```python
oom_claim = client.OomClaim()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `anonRssBytes` | `int` | Yes | The anonymous part of rssBytes. |
| `at` | `str` | Yes | When it was killed (to about a second). |
| `bootId` | `str` | No | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | `bool` | Yes | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` | `int` | Yes |  |
| `process` | `str` | Yes | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | `int` | Yes | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | `int` | No | The killed process's user ID, when the kernel logged it. |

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

#### `create(reqdata, ctrl=None) -> OomClaimEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.OomClaim().create({
    "machine_id": "example_machine_id",  # str
    "bootId": "example_bootId",  # str
    "cgroup": True,  # bool
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `OomClaimEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## OperationEntity

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

```python
operation = client.Operation()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `str` | Yes |  |
| `error` | `Any` | Yes |  |
| `forkInherited` | `bool` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `str` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` | `str` | Yes |  |
| `machine` | `Any` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `str` | Yes |  |
| `phase` | `str` | No | Free text progress, e.g. |
| `scheduledAt` | `str` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `str` | Yes | `succeeded` and `failed` are terminal. |
| `trigger` | `str` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Any` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `str` | Yes |  |
| `updatedAt` | `str` | Yes |  |

### Operations

#### `load(reqmatch, ctrl=None) -> OperationEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Operation().load({"id": "operation_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `OperationEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## OrgEntity

A workspace (an org) you belong to, with its limits and this month's usage.

```python
org = client.Org()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allowedSpecs` | `list` | No | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | `dict` | No | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | `str` | No | Set while a workspace has no card on file. |
| `createdAt` | `str` | Yes |  |
| `disabledAt` | `str` | No | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` | `str` | Yes |  |
| `kind` | `str` | Yes | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` | `dict` | No |  |
| `name` | `str` | Yes |  |
| `personal` | `bool` | Yes | `kind` is `personal`. |
| `purgeAt` | `str` | No | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | `str` | No | Your role in the org. |
| `tier` | `str` | Yes |  |
| `usage` | `dict` | No | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[OrgEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.Org().list()
for org in results:
    print(org.data_get())
```

#### `load(reqmatch, ctrl=None) -> OrgEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Org().load({"id": "org_id"})
```

#### `update(reqdata, ctrl=None) -> OrgEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.Org().update({
    "id": "org_id",
    # Fields to update
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `OrgEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## PortEntity

An HTTP port of a sandbox given an HTTPS URL, public or private.

```python
port = client.Port()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `access` | `str` | Yes | `public`: anyone with the URL. |
| `address` | `str` | No | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` | `str` | Yes |  |
| `expiresAt` | `None` | No | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | `str` | Yes | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` | `str` | Yes |  |
| `name` | `str` | Yes | Omitted: the current name, or "Port N" for a new port. |
| `port` | `int` | Yes | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `str` | No | `http`: an HTTPS URL. |
| `rotateToken` | `bool` | No | With a private port: a new token, returned in the response; connections that used the old one close. |
| `token` | `str` | No | A private port's token (`ibp_...`), only in the publish response that created or rotated it. |
| `tokenUrl` | `str` | No | `url` with `?_token=<token>`: the link to share. |
| `url` | `str` | Yes | `https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`. |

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

#### `list(reqmatch=None, ctrl=None) -> list[PortEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.Port().list()
for port in results:
    print(port.data_get())
```

#### `create(reqdata, ctrl=None) -> PortEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.Port().create({
    "machine_id": "example_machine_id",  # str
    "port": 1,  # int
})
```

#### `remove(reqmatch, ctrl=None) -> PortEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Port().remove({"id": 1, "machine_id": "machine_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `PortEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## ProcessEntity

A process in a sandbox, live or as last seen.

```python
process = client.Process()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `str` | Yes | The full command line. |
| `cpuPercent` | `float` | Yes |  |
| `elapsedSeconds` | `int` | Yes |  |
| `memPercent` | `float` | Yes |  |
| `pid` | `int` | Yes |  |
| `ppid` | `int` | Yes |  |
| `user` | `str` | Yes |  |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[ProcessEntity]`

List entities matching the given criteria. The match must include `machine_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Process().list({"machine_id": "example"})
for process in results:
    print(process.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `ProcessEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## SecretEntity

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

```python
secret = client.Secret()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `str` | Yes |  |
| `delivery` | `str` | Yes | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `list` | Yes | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | `str` | Yes | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | `str` | Yes | A unique environment variable name within an org. |
| `orgId` | `str` | Yes |  |
| `size` | `int` | Yes | Raw value size in bytes. |
| `updatedAt` | `str` | Yes |  |
| `value` | `str` | No | UTF-8 text without NUL, at most 65536 bytes. |
| `version` | `int` | Yes |  |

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

#### `list(reqmatch=None, ctrl=None) -> list[SecretEntity]`

List entities matching the given criteria. The match must include `org_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Secret().list({"org_id": "example"})
for secret in results:
    print(secret.data_get())
```

#### `update(reqdata, ctrl=None) -> SecretEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.Secret().update({
    "id": "secret_id",
    "org_id": "org_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> SecretEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Secret().remove({"id": "secret_id", "org_id": "org_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `SecretEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## SecretImportEntity

A batch of workspace secrets created or replaced in one call.

```python
secret_import = client.SecretImport()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `delivery` | `str` | No | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `list` | No | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` | `list` | Yes |  |
| `values` | `dict` | No | Names and values to replace atomically; omitted names stay unchanged. |

### Field Usage by Operation

| Field | create |
| --- | --- |
| `delivery` | Yes |
| `hosts` | - |
| `items` | - |
| `values` | Yes |

### Operations

#### `create(reqdata, ctrl=None) -> SecretImportEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.SecretImport().create({
    "org_id": "example_org_id",  # str
    "delivery": "example_delivery",  # str
    "values": {},  # dict
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `SecretImportEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## SnapshotEntity

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

```python
snapshot = client.Snapshot()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `str` | Yes |  |
| `dataSizeBytes` | `int` | No | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | `Any` | No | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` | `str` | No |  |
| `error` | `str` | No | Why a `failed` snapshot failed. |
| `exclusiveBytes` | `int` | No | No longer computed; servers leave it out. |
| `forFork` | `bool` | No | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | `str` | No | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `str` | Yes | `sn_...` (`im_...` for older snapshots). |
| `name` | `str` | Yes | Unique among the org's live snapshots. |
| `orgId` | `str` | Yes | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | `str` | No | When the visibility became community or official. |
| `publisherLogin` | `str` | No | Who shared or published it. |
| `rootOnly` | `bool` | No | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | `int` | Yes | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | `bool` | No | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` | `str` | Yes |  |
| `sourceSnapshotSeq` | `int` | Yes | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `str` | Yes | `ready` can be used. |
| `template` | `dict` | Yes |  |
| `visibility` | `str` | No | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[SnapshotEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.Snapshot().list()
for snapshot in results:
    print(snapshot.data_get())
```

#### `load(reqmatch, ctrl=None) -> SnapshotEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Snapshot().load({"id": "snapshot_id"})
```

#### `create(reqdata, ctrl=None) -> SnapshotEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.Snapshot().create({
    "machine_id": "example_machine_id",  # str
    "name": "example_name",  # str
})
```

#### `remove(reqmatch, ctrl=None) -> SnapshotEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Snapshot().remove({"id": "snapshot_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `SnapshotEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## SshTokenEntity

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

```python
ssh_token = client.SshToken()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `background` | `bool` | No | True for a background token. |
| `backgroundActive` | `bool` | No | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `str` | No | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` | `str` | No |  |
| `expiresAt` | `str` | No | Absent: the token does not expire (`noExpiry`). |
| `host` | `str` | No | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | `str` | No | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | `str` | Yes | Connection ID (`cn_…`) of the token's grant. |
| `machineId` | `str` | No |  |
| `moshCommand` | `str` | No | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | `str` | Yes | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | `bool` | No | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` | `int` | No |  |
| `revokedAt` | `str` | No |  |
| `token` | `str` | No | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | `int` | No | Default 604800 (7 days), max 2592000 (30 days). |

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

#### `list(reqmatch=None, ctrl=None) -> list[SshTokenEntity]`

List entities matching the given criteria. The match must include `machine_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.SshToken().list({"machine_id": "example"})
for ssh_token in results:
    print(ssh_token.data_get())
```

#### `create(reqdata, ctrl=None) -> SshTokenEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.SshToken().create({
    "machine_id": "example_machine_id",  # str
})
```

#### `remove(reqmatch, ctrl=None) -> SshTokenEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.SshToken().remove({"id": "ssh_token_id", "machine_id": "machine_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `SshTokenEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## TemplateEntity

A template a sandbox can be created from.

```python
template = client.Template()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `arch` | `str` | Yes |  |
| `capabilities` | `list` | No | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | `bool` | No | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | `bool` | No | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | `dict` | Yes | A sandbox's size. |
| `description` | `str` | No |  |
| `digest` | `str` | Yes | sha256:<rootfs sha> |
| `gpu` | `bool` | No | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | `str` | No | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | `list` | No | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | `bool` | No | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` | `str` | Yes |  |
| `kernel` | `str` | No | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | `bool` | No | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | `Any` | No | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | `str` | No | The template's guest OS. |
| `ownSize` | `bool` | No | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | `str` | No | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | `bool` | No | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | `list` | No | The sizes `preboot` applies to. |
| `restricted` | `bool` | No | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | `dict` | No | Software baked into the template, e.g. |
| `sizes` | `list` | No | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | `bool` | No | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` | `str` | Yes |  |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[TemplateEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.Template().list()
for template in results:
    print(template.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `TemplateEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## UploadUrlEntity

A short-lived signed URL that uploads one file into a sandbox.

```python
upload_url = client.UploadUrl()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `str` | Yes |  |
| `expiresInSeconds` | `int` | No | Lifetime; default 900. |
| `maxBytes` | `int` | Yes | The largest body the URL takes (5 GiB). |
| `method` | `str` | Yes |  |
| `mode` | `str` | No | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | `bool` | No | Create missing parent directories. |
| `path` | `str` | Yes | Absolute path of the file to write. |
| `url` | `str` | Yes | PUT the file's raw bytes here; it carries its own credential. |

### Operations

#### `create(reqdata, ctrl=None) -> UploadUrlEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.UploadUrl().create({
    "machine_id": "example_machine_id",  # str
    "path": "example_path",  # str
})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `UploadUrlEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## UsageEntity

The account's storage use, limits, this month's cost and credit balance.

```python
usage = client.Usage()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allocatedDiskGiB` | `int` | No | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | `str \| None` | Yes | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | `Any` | No | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | `int` | Yes | No longer computed: always 0. |
| `images` | `int` | Yes | Deprecated: `snapshots` (same value). |
| `limits` | `dict` | Yes | Your limits. |
| `logicalBytes` | `int` | Yes | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | `int` | Yes | Your sandboxes, in any state. |
| `org` | `Any` | No | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | `int` | Yes | Your snapshots. |
| `storage` | `Any` | No | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | `int` | Yes | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

### Operations

#### `load(reqmatch, ctrl=None) -> UsageEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Usage().load()
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `UsageEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## UsageMachineEntity

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

```python
usage_machine = client.UsageMachine()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `computeUSD` | `float` | Yes | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | `str` | No | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | `int` | Yes | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | `float` | Yes | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | `int` | Yes | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | `float` | Yes | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | `bool` | Yes | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | `int` | No | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | `str` | No | Their GPU type; absent without one. |
| `gpuUSD` | `float` | No | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | `int` | No | The sandbox's GPUs; absent without one. |
| `id` | `str` | Yes |  |
| `memGiBSeconds` | `float` | Yes | Memory GiB times running seconds. |
| `metadata` | `dict` | Yes | The sandbox's metadata; `{}` without any. |
| `name` | `str \| None` | Yes | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | `int` | Yes | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | `int` | Yes | vCPUs times running seconds. |

### Operations

#### `list(reqmatch=None, ctrl=None) -> list[UsageMachineEntity]`

List entities matching the given criteria. The match is optional — call `list()` with no argument to list all records. Returns a list of entities, one per record, and raises on error.

```python
results = client.UsageMachine().list()
for usage_machine in results:
    print(usage_machine.data_get())
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `UsageMachineEntity` instance with the same options.

#### `get_name() -> str`

Return the entity name.


---

## WebhookEntity

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

```python
webhook = client.Webhook()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `str` | Yes |  |
| `description` | `str` | Yes |  |
| `disabledReason` | `str` | No | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` | `bool` | Yes |  |
| `events` | `list` | Yes |  |
| `failingSince` | `str` | No | The first failed attempt since the last success. |
| `id` | `str` | Yes |  |
| `orgId` | `str` | Yes |  |
| `secret` | `str` | No | The signing secret (`whsec_` + base64 key), only in the responses of create and rotate. |
| `updatedAt` | `str` | Yes |  |
| `url` | `str` | Yes |  |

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

#### `list(reqmatch=None, ctrl=None) -> list[WebhookEntity]`

List entities matching the given criteria. The match must include `org_id`. Returns a list of entities, one per record, and raises on error.

```python
results = client.Webhook().list({"org_id": "example"})
for webhook in results:
    print(webhook.data_get())
```

#### `load(reqmatch, ctrl=None) -> WebhookEntity`

Load a single entity matching the given criteria. Returns the entity, whose record `data_get()` reads, and raises on error.

```python
result = client.Webhook().load({"id": "webhook_id", "org_id": "org_id"})
```

#### `create(reqdata, ctrl=None) -> WebhookEntity`

Create a new entity with the given data. Returns the created entity and raises on error.

```python
result = client.Webhook().create({
    "org_id": "example_org_id",  # str
    "events": [],  # list
    "url": "example_url",  # str
})
```

#### `update(reqdata, ctrl=None) -> WebhookEntity`

Update an existing entity. The data must include the entity `id`. Returns the updated entity and raises on error.

```python
result = client.Webhook().update({
    "id": "webhook_id",
    "org_id": "org_id",
    # Fields to update
})
```

#### `remove(reqmatch, ctrl=None) -> WebhookEntity`

Remove the entity matching the given criteria. Returns the entity, marked as deleted, and raises on error.

```python
result = client.Webhook().remove({"id": "webhook_id", "org_id": "org_id"})
```

### Common Methods

#### `data_get() -> dict`

Get the entity data.

#### `data_set(data)`

Set the entity data.

#### `match_get() -> dict`

Get the entity match criteria.

#### `match_set(match)`

Set the entity match criteria.

#### `make() -> Entity`

Create a new `WebhookEntity` instance with the same options.

#### `get_name() -> str`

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

```python
client = InstaboxSDK({
    "feature": {
        "debug": {"active": True},
        "idempotency": {"active": True},
        "metrics": {"active": True},
        "paging": {"active": True},
        "ratelimit": {"active": True},
        "retry": {"active": True},
        "secrets": {"active": True},
        "test": {"active": True},
        "timeout": {"active": True},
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

