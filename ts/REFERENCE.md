# Instabox TypeScript SDK Reference

Complete API reference for the Instabox TypeScript SDK.


## InstaboxSDK

### Constructor

```ts
new InstaboxSDK(options?: object)
```

Create a new SDK client instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `options` | `object` | SDK configuration options, listed under [Client options](#client-options). |

### Static Methods

#### `InstaboxSDK.test(testopts?, sdkopts?)`

Create a test client with mock features active.

```ts
const client = InstaboxSDK.test()
```

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `testopts` | `object` | Test feature options. |
| `sdkopts` | `object` | Additional SDK options merged with test defaults. |

**Returns:** `InstaboxSDK` instance in test mode.


### Instance Methods

#### `ActivityLease(data?: object)`

Create a new `ActivityLease` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ActivityLeaseEntity` instance.

#### `App(data?: object)`

Create a new `App` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `AppEntity` instance.

#### `AppTemplate(data?: object)`

Create a new `AppTemplate` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `AppTemplateEntity` instance.

#### `Delivery(data?: object)`

Create a new `Delivery` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `DeliveryEntity` instance.

#### `ExecHistoryEntry(data?: object)`

Create a new `ExecHistoryEntry` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ExecHistoryEntryEntity` instance.

#### `Export(data?: object)`

Create a new `Export` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ExportEntity` instance.

#### `ExportSource(data?: object)`

Create a new `ExportSource` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ExportSourceEntity` instance.

#### `FeedbackReport(data?: object)`

Create a new `FeedbackReport` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `FeedbackReportEntity` instance.

#### `File(data?: object)`

Create a new `File` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `FileEntity` instance.

#### `GithubJob(data?: object)`

Create a new `GithubJob` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `GithubJobEntity` instance.

#### `GithubJobStat(data?: object)`

Create a new `GithubJobStat` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `GithubJobStatEntity` instance.

#### `GpuQueue(data?: object)`

Create a new `GpuQueue` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `GpuQueueEntity` instance.

#### `Identity(data?: object)`

Create a new `Identity` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `IdentityEntity` instance.

#### `Invite(data?: object)`

Create a new `Invite` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `InviteEntity` instance.

#### `InviteCode(data?: object)`

Create a new `InviteCode` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `InviteCodeEntity` instance.

#### `MacQueue(data?: object)`

Create a new `MacQueue` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MacQueueEntity` instance.

#### `Machine(data?: object)`

Create a new `Machine` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MachineEntity` instance.

#### `MachineIdentity(data?: object)`

Create a new `MachineIdentity` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MachineIdentityEntity` instance.

#### `MachineLog(data?: object)`

Create a new `MachineLog` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MachineLogEntity` instance.

#### `MachineMetric(data?: object)`

Create a new `MachineMetric` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MachineMetricEntity` instance.

#### `MachineSecret(data?: object)`

Create a new `MachineSecret` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MachineSecretEntity` instance.

#### `MachineVault(data?: object)`

Create a new `MachineVault` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MachineVaultEntity` instance.

#### `Me(data?: object)`

Create a new `Me` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MeEntity` instance.

#### `Member(data?: object)`

Create a new `Member` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `MemberEntity` instance.

#### `OomClaim(data?: object)`

Create a new `OomClaim` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `OomClaimEntity` instance.

#### `Operation(data?: object)`

Create a new `Operation` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `OperationEntity` instance.

#### `Org(data?: object)`

Create a new `Org` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `OrgEntity` instance.

#### `Port(data?: object)`

Create a new `Port` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `PortEntity` instance.

#### `Process(data?: object)`

Create a new `Process` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `ProcessEntity` instance.

#### `Secret(data?: object)`

Create a new `Secret` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `SecretEntity` instance.

#### `SecretImport(data?: object)`

Create a new `SecretImport` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `SecretImportEntity` instance.

#### `Snapshot(data?: object)`

Create a new `Snapshot` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `SnapshotEntity` instance.

#### `SshToken(data?: object)`

Create a new `SshToken` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `SshTokenEntity` instance.

#### `Template(data?: object)`

Create a new `Template` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `TemplateEntity` instance.

#### `UploadUrl(data?: object)`

Create a new `UploadUrl` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `UploadUrlEntity` instance.

#### `Usage(data?: object)`

Create a new `Usage` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `UsageEntity` instance.

#### `UsageMachine(data?: object)`

Create a new `UsageMachine` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `UsageMachineEntity` instance.

#### `Webhook(data?: object)`

Create a new `Webhook` entity instance.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `data` | `object` | Entity option `active`; any other member starts the entity's match, such as a parent path parameter. |

**Returns:** `WebhookEntity` instance.

#### `options()`

Return a deep copy of the current SDK options.

**Returns:** `object`

#### `utility()`

Return a copy of the SDK utility object.

**Returns:** `object`

#### `direct(fetchargs?: object)`

Make a direct HTTP request to any API endpoint.

**Parameters:**

| Name | Type | Description |
| --- | --- | --- |
| `fetchargs.path` | `string` | URL path with optional `{param}` placeholders. |
| `fetchargs.method` | `string` | HTTP method (default: `GET`). |
| `fetchargs.params` | `object` | Path parameter values for `{param}` substitution. |
| `fetchargs.query` | `object` | Query string parameters. |
| `fetchargs.headers` | `object` | Request headers (merged with defaults). |
| `fetchargs.body` | `any` | Request body (objects are JSON-serialized). |
| `fetchargs.ctrl` | `object` | Control options (e.g. `{ explain: true }`). |
| `fetchargs.ctrl.signal` | `AbortSignal` | Aborts the request in flight: `ok` is then `false` and `err.code` is `request_aborted`. |

**Returns:** `Promise<{ ok, status, headers, data, text }>`. On a failure
`ok` is `false` and `err` holds the error.

#### `prepare(fetchargs?: object)`

Prepare a fetch definition without sending the request. Accepts the
same parameters as `direct()`.

**Returns:** `Promise<{ url, method, headers, body } | Error>`

#### `tester(testopts?, sdkopts?)`

Alias for `InstaboxSDK.test()`.

**Returns:** `InstaboxSDK` instance in test mode.

#### Cancelling a call

Every entity operation takes an optional `ctrl` object after its match or
data, and an `AbortSignal` in `ctrl.signal` cancels the request in flight.
The operation then rejects with an error whose `code` is
`request_aborted` and whose `cause` is the signal's reason. A request
whose signal has already aborted is not sent. `stream()` takes the signal
as `callopts.signal`, and ends when it aborts.


---

## ActivityLeaseEntity

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

```ts
const activity_lease = client.ActivityLease()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `string` | Yes |  |
| `id` | `string` | Yes |  |
| `machineId` | `string` | Yes |  |
| `ttlSeconds` | `number` | No | 30-3600 seconds; 0 or absent uses 300. |

### Operations

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.ActivityLease().update({
  id: 'activity_lease_id',
  machine_id: 'machine_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.ActivityLease().remove({ id: 'activity_lease_id', machine_id: 'machine_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ActivityLeaseEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## AppEntity

The preparation status of the app a sandbox runs (null when it runs none).

```ts
const app = client.App()
```

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.App().load({ machine_id: 'machine_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `AppEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## AppTemplateEntity

A released app template the workspace can give a sandbox's app.

```ts
const app_template = client.AppTemplate()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `authorGithub` | `string` | No |  |
| `authors` | `any[]` | No |  |
| `availableGpu` | `string` | No |  |
| `extras` | `any[]` | No |  |
| `gpus` | `any[]` | Yes |  |
| `id` | `string` | Yes |  |
| `installCount` | `number` | No |  |
| `installScope` | `string` | No |  |
| `kind` | `string` | No |  |
| `recipeUrl` | `string` | No |  |
| `title` | `string` | Yes |  |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.AppTemplate().list()
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `AppTemplateEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## DeliveryEntity

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

```ts
const delivery = client.Delivery()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `attemptLog` | `any[]` | Yes |  |
| `attempts` | `number` | Yes |  |
| `createdAt` | `string` | Yes |  |
| `eventId` | `string` | Yes |  |
| `eventType` | `string` | Yes |  |
| `id` | `string` | Yes |  |
| `lastAttemptAt` | `string` | No |  |
| `lastError` | `string` | No |  |
| `lastStatus` | `number` | No |  |
| `nextAttemptAt` | `string` | No | Pending only. |
| `payload` | `Record<string, any>` | Yes | The body of every webhook request. |
| `retryable` | `boolean` | Yes | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` | `string` | Yes |  |

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `retry` | `/v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry` | `client.Delivery().update({ $action: 'retry', ... })` |

An action returns that action's OWN response, which is not necessarily a
Delivery record — check the API definition for its shape.

```ts
const result = await client.Delivery().update({
  $action: 'retry',
  /* ...the action's own arguments */
})
```

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Delivery().list({ org_id: "example", webhook_id: "example" })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `DeliveryEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ExecHistoryEntryEntity

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

```ts
const exec_history_entry = client.ExecHistoryEntry()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `string` | Yes | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | `string` | No | The request's `cwd` (absent: HOME). |
| `durationMs` | `number` | Yes |  |
| `endedAt` | `string` | Yes |  |
| `exitCode` | `number` | Yes | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | `string` | Yes | Command ID (`ex_…`). |
| `machineId` | `string` | Yes |  |
| `outputTruncated` | `boolean` | Yes | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | `string` | No | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` | `string` | Yes |  |
| `status` | `string` | Yes | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | `string` | No | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | `number` | Yes | Size of the stored stderr. |
| `stdout` | `string` | No | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | `number` | Yes | Size of the stored stdout. |
| `streamed` | `boolean` | Yes | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` | `boolean` | Yes |  |
| `truncated` | `boolean` | Yes | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | `number` | Yes | The account that ran it. |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.ExecHistoryEntry().list({ machine_id: "example" })
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.ExecHistoryEntry().load({ id: 'exec_history_entry_id', machine_id: 'machine_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ExecHistoryEntryEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ExportEntity

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

```ts
const export_ = client.Export()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `bytes` | `number` | Yes | The archive's size, once ready. |
| `createdAt` | `string` | Yes |  |
| `error` | `string` | No |  |
| `expiresAt` | `string` | No | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | `string` | Yes | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `string` | Yes | `exp_...` |
| `machineId` | `string` | No |  |
| `name` | `string` | Yes | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` | `string` | Yes |  |
| `readyAt` | `string` | No |  |
| `requestedBy` | `number` | No |  |
| `savedAt` | `string` | No | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | `string` | No | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` | `string` | No |  |
| `status` | `string` | Yes | `ready`: download it. |

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `download` | `/v1/exports/{id}/download` | `client.Export().load({ $action: 'download', ... })` |

An action returns that action's OWN response, which is not necessarily a
Export record — check the API definition for its shape.

```ts
const result = await client.Export().load({
  $action: 'download',
  /* ...the action's own arguments */
})
```

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Export().load({ id: 'export_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Export().create({
  org_id: 'example_org_id',
})
```

### Files

This entity keeps file content in a binary slot beside its record. A slot's
bytes never enter `data()`: they move through the slot's handle,
`export_.binary('download')`, and each call of the handle is one run
of the entity's own operation on the slot's endpoint, so every pipeline
hook and every active feature applies to it.

| Slot | Read by | Written by | Media type |
| --- | --- | --- | --- |
| `download` | `load` |  | `application/gzip` |

#### Handle methods

| Method | Resolves to | Description |
| --- | --- | --- |
| `bytes(opts?: object, ctrl?: object)` | `Promise<Uint8Array>` | The whole content, within `maxBuffer`. |
| `put(source: any, opts?: object, ctrl?: object)` | `Promise<ExportEntity>` | Sends a source as the content, and resolves to the entity. |

`bytes()` reads the whole content into memory, within the client's `maxBuffer` option, and `put()` sends content held in memory.
The control, `ctrl`, takes the caller's `signal`.
A slot the entity does not have fails with `binary_slot_unknown`, and a
read or a write the slot does not offer with `binary_slot_direction`.

Read a slot:

```ts
const export_ = client.Export()
export_.match({ id: 'export_id' })

const content = await export_.binary('download').bytes()
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ExportEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ExportSourceEntity

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

```ts
const export_source = client.ExportSource()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `dataSizeBytes` | `number` | Yes | The size of its `/data` disk. |
| `export` | `Record<string, any>` | No | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | `boolean` | No | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` | `string` | Yes |  |
| `kind` | `string` | Yes |  |
| `name` | `string` | Yes |  |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.ExportSource().list({ org_id: "example" })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ExportSourceEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## FeedbackReportEntity

A feedback report, filed with the account's support ticket.

```ts
const feedback_report = client.FeedbackReport()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `area` | `string` | No |  |
| `client_version` | `string` | No |  |
| `command` | `string` | No |  |
| `component` | `string` | No |  |
| `detail` | `string` | No |  |
| `doc_ref` | `string` | No |  |
| `error` | `string` | No |  |
| `expected` | `string` | No |  |
| `id` | `string` | Yes |  |
| `os` | `string` | No |  |
| `sandbox` | `string` | No |  |
| `severity` | `string` | No |  |
| `status` | `string` | Yes |  |
| `ticket` | `Record<string, any>` | No |  |
| `title` | `string` | No |  |
| `type` | `string` | No |  |
| `workaround` | `string` | No |  |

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

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.FeedbackReport().create({
  component: 'example_component',
  detail: 'example_detail',
  title: 'example_title',
  type: 'example_type',
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `FeedbackReportEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## FileEntity

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

```ts
const file = client.File()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `binary` | `boolean` | No | The file is not UTF-8 text; content is empty. |
| `content` | `string` | No | A text file's content (UTF-8). |
| `created` | `boolean` | No | The file is new (201); false when it replaced one (200). |
| `entries` | `any[]` | No | A directory's entries, directories first, then by name. |
| `modTime` | `string` | No |  |
| `mode` | `string` | Yes | As ls -l, for example drwxr-xr-x. |
| `name` | `string` | No |  |
| `path` | `string` | No | The path read, with symbolic links resolved. |
| `sha256` | `string` | No | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | `number` | Yes | Bytes; 0 for a directory. |
| `target` | `string` | No | A symbolic link's target, as stored. |
| `truncated` | `boolean` | No | The directory has more entries, or the file more bytes, than returned. |
| `type` | `string` | No |  |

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

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.File().list({ machine_id: "example" })
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.File().load({ machine_id: 'machine_id' })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. Resolves to the updated entity.

```ts
const result = await client.File().update({
  machine_id: 'machine_id',
  path: 'path',
  // Fields to update
})
```

Sends its body unencoded, as `application/octet-stream`: pass it as `$body`, a `Buffer`, `Uint8Array`, `ArrayBuffer`, `Blob`, stream or string. A stream is read in full before the request is sent, so that a retry sends the same bytes.

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `FileEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## GithubJobEntity

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

```ts
const github_job = client.GithubJob()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `actor` | `string` | No | The GitHub login that triggered its run; left out for a job recorded before it was. |
| `branch` | `string` | No | Its run's head branch; left out for a job recorded before it was. |
| `commit` | `string` | No | Its run's head commit SHA; left out for a job recorded before it was. |
| `completedAt` | `string` | No |  |
| `completionSource` | `string` | No | How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox… |
| `conclusion` | `string` | No | GitHub's conclusion once completed: success, failure, cancelled... |
| `createdAt` | `string` | Yes | When GitHub queued it. |
| `id` | `number` | Yes | The GitHub workflow job ID. |
| `job` | `string` | No |  |
| `labels` | `any[]` | Yes | The job's runs-on labels. |
| `machineId` | `string` | No | The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box. |
| `ranOn` | `string` | No | The runner GitHub ran the job on. |
| `readyAt` | `string` | No | When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt). |
| `reason` | `string` | No | Why the job waits, was refused or failed. |
| `repo` | `string` | Yes | owner/name |
| `size` | `string` | No | The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them. |
| `snapshot` | `string` | No | The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g. |
| `startedAt` | `string` | No | When a runner took it; the wait is from createdAt. |
| `state` | `string` | Yes |  |
| `wait` | `string` | No | What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it… |
| `workflow` | `string` | No |  |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.GithubJob().list({ org_id: "example" })
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.GithubJob().load({ id: 1, org_id: 'org_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `GithubJobEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## GithubJobStatEntity

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

```ts
const github_job_stat = client.GithubJobStat()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `buckets` | `any[]` | No | With step: every step from from, oldest first. |
| `bySize` | `any[]` | Yes | Each size with jobs, small to large. |
| `days` | `number` | Yes | How many days, today included. |
| `jobs` | `number` | Yes | Jobs queued. |
| `passed` | `number` | Yes | Of those, jobs with conclusion `success`. |
| `perDay` | `any[]` | Yes | Every day, oldest first. |
| `ran` | `number` | Yes | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | `Record<string, any>` | No | Seconds from a runner taking the job to its end. |
| `step` | `number` | No | The step asked for, in seconds. |
| `wait` | `Record<string, any>` | No | Seconds from queued to a runner taking the job. |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.GithubJobStat().load({ org_id: 'org_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `GithubJobStatEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## GpuQueueEntity

A request waiting in the queue for a GPU sandbox; remove cancels it.

```ts
const gpu_queue = client.GpuQueue()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cancelling` | `boolean` | No | As in `MachineQueue`. |
| `enqueuedAt` | `string` | Yes |  |
| `expiresAt` | `string` | Yes |  |
| `gpuType` | `string` | Yes |  |
| `gpus` | `number` | Yes |  |
| `id` | `string` | Yes |  |
| `kind` | `string` | Yes | As in `MachineQueue`. |
| `machineId` | `string` | Yes |  |
| `machineName` | `string` | No | The sandbox's name; absent once it is deleted. |
| `orgId` | `string` | Yes |  |
| `position` | `number` | No | As in `MachineQueue`; absent unless queued. |
| `reason` | `string` | No | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | `string` | No | When the entry ended; absent while live. |
| `state` | `string` | Yes | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.GpuQueue().list()
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.GpuQueue().remove({ id: 'gpu_queue_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `GpuQueueEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## IdentityEntity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

```ts
const identity = client.Identity()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `audience` | `string` | Yes | The tokens' aud claim. |
| `claimMetadata` | `any[]` | Yes | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` | `string` | Yes |  |
| `header` | `string` | Yes | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | `any[]` | Yes | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` | `string` | Yes |  |
| `name` | `string` | Yes | A machine identity's name, unique within an org. |
| `orgId` | `string` | Yes |  |
| `updatedAt` | `string` | Yes |  |
| `version` | `number` | Yes |  |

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

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Identity().list({ org_id: "example" })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Identity().update({
  id: 'identity_id',
  org_id: 'org_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Identity().remove({ id: 'identity_id', org_id: 'org_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `IdentityEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## InviteEntity

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

```ts
const invite = client.Invite()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes |  |
| `createdBy` | `number` | Yes |  |
| `email` | `string` | No | Where the invite was emailed, lowercased. |
| `expiresAt` | `string` | Yes |  |
| `id` | `string` | Yes |  |
| `orgId` | `string` | Yes |  |
| `redeemedAt` | `string` | No |  |
| `redeemedBy` | `number` | No |  |
| `revokedAt` | `string` | No |  |
| `role` | `string` | Yes | The role the invitee joins with (default member). |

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

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `resend` | `/v1/orgs/{id}/invites/{inviteId}/resend` | `client.Invite().create({ $action: 'resend', ... })` |

An action returns that action's OWN response, which is not necessarily a
Invite record — check the API definition for its shape.

```ts
const result = await client.Invite().create({
  $action: 'resend',
  /* ...the action's own arguments */
})
```

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Invite().list({ org_id: "example" })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Invite().create({
  org_id: 'example_org_id',
  email: 'example_email',
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Invite().remove({ id: 'invite_id', org_id: 'org_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `InviteEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## InviteCodeEntity

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

```ts
const invite_code = client.InviteCode()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `code` | `string` | Yes | The code to hand out. |
| `createdAt` | `string` | Yes |  |
| `maxUses` | `number` | Yes | How many people the workspace's codes let in together. |
| `redeemers` | `any[]` | Yes | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `string` | Yes | `used`: nobody else can join with it. |
| `useCount` | `number` | Yes | How many people joined with any of the workspace's codes. |

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `regenerate` | `/v1/orgs/{id}/invite-code/regenerate` | `client.InviteCode().update({ $action: 'regenerate', ... })` |

An action returns that action's OWN response, which is not necessarily a
InviteCode record — check the API definition for its shape.

```ts
const result = await client.InviteCode().update({
  $action: 'regenerate',
  /* ...the action's own arguments */
})
```

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.InviteCode().load({ org_id: 'org_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `InviteCodeEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MacQueueEntity

A request waiting for a Mac sandbox; remove cancels it.

```ts
const mac_queue = client.MacQueue()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `id` | `string` | No |  |

### Operations

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.MacQueue().remove({ id: 'mac_queue_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MacQueueEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MachineEntity

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

```ts
const machine = client.Machine()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `abuseLock` | `Record<string, any>` | No | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | `boolean` | No | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | `any[]` | No | Optional services to start for the selected app template. |
| `appTemplateId` | `string` | No | A released app template from the Dashboard catalog. |
| `apply` | `string` | No | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | `string \| null` | No | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | `number` | No | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | `number \| null` | Yes | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | `string` | No | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `boolean` | No | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | `Record<string, any>` | No | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `string` | No | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | `string \| null` | Yes | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` | `string` | Yes |  |
| `createdByApp` | `Record<string, any>` | No | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | `number` | No | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | `string \| null` | No | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | `string` | Yes | Default: running. |
| `directSecrets` | `any[]` | No | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | `boolean` | No | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | `Record<string, any>` | No | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | `any[]` | No | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | `any[]` | No | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` | `any` | No |  |
| `failFast` | `boolean` | No | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | `boolean` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `string` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | `boolean` | No | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | `string` | No | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | `number` | No | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | `string` | Yes | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` | `string` | Yes |  |
| `identities` | `any[]` | No | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | `any` | No | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | `string` | No | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` | `Record<string, any>` | No |  |
| `lastOom` | `Record<string, any>` | No | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | `any` | No | The Mac lease a macOS sandbox runs under. |
| `machine` | `any` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `string` | No |  |
| `maxRunMinutes` | `number` | Yes | Maximum continuous runtime in minutes. |
| `memMiB` | `number` | No | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | `Record<string, any>` | Yes | String labels. |
| `model` | `string` | No | Ignored: every Mac is the same. |
| `name` | `string` | Yes | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | `Record<string, any>` | No | The sandbox's outbound network policy. |
| `oomKills` | `number` | No | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | `string \| null` | Yes | The active operation, if any. |
| `orgId` | `string` | Yes | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | `number` | No | Storage (`/data`) size in GiB. |
| `phase` | `string` | No | Free text progress, e.g. |
| `pool` | `string` | No | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | `Record<string, any>` | No | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | `string` | No | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | `number` | Yes | Increases with each accepted change. |
| `rootDiskGiB` | `number` | No | System files size in GiB. |
| `runStartedAt` | `string \| null` | Yes | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` | `Record<string, any>` | Yes |  |
| `scheduledAt` | `string` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | `any` | No | Proxy Secrets from this org. |
| `snapshot` | `Record<string, any>` | No |  |
| `snapshotId` | `string` | No | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | `Record<string, any>` | Yes | A sandbox's size. |
| `state` | `string` | Yes | `succeeded` and `failed` are terminal. |
| `storage` | `Record<string, any>` | Yes | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | `boolean` | No | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` | `Record<string, any>` | Yes |  |
| `templateId` | `string` | No | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | `string` | No | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | `string` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `any` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `string` | No |  |
| `updatedAt` | `string` | Yes |  |
| `vault` | `boolean` | Yes | Whether legacy Vault delivery is enabled. |
| `vcpus` | `number` | No | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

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

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `access` | `/v1/machines/{id}/access` | `client.Machine().create({ $action: 'access', ... })` |
| `app_open` | `/v1/machines/{id}/app/open` | `client.Machine().create({ $action: 'app_open', ... })` |
| `app_retry` | `/v1/machines/{id}/app/retry` | `client.Machine().create({ $action: 'app_retry', ... })` |
| `connections` | `/v1/machines/{id}/connections` | `client.Machine().create({ $action: 'connections', ... })` |
| `desktop` | `/v1/machines/{id}/desktop` | `client.Machine().create({ $action: 'desktop', ... })` |
| `desktop_stream` | `/v1/machines/{id}/desktop/stream` | `client.Machine().create({ $action: 'desktop_stream', ... })` |
| `exec` | `/v1/machines/{id}/exec` | `client.Machine().create({ $action: 'exec', ... })` |
| `fork` | `/v1/machines/{id}/fork` | `client.Machine().create({ $action: 'fork', ... })` |
| `port_agent` | `/v1/machines/{id}/port-agent` | `client.Machine().create({ $action: 'port_agent', ... })` |
| `restore` | `/v1/machines/{id}/restore` | `client.Machine().create({ $action: 'restore', ... })` |
| `resume` | `/v1/machines/{id}/resume` | `client.Machine().create({ $action: 'resume', ... })` |
| `start` | `/v1/machines/{id}/start` | `client.Machine().create({ $action: 'start', ... })` |
| `stop` | `/v1/machines/{id}/stop` | `client.Machine().create({ $action: 'stop', ... })` |
| `suspend` | `/v1/machines/{id}/suspend` | `client.Machine().create({ $action: 'suspend', ... })` |
| `wake` | `/v1/machines/{id}/wake` | `client.Machine().create({ $action: 'wake', ... })` |
| `connection_info` | `/v1/machines/{id}/connection-info` | `client.Machine().load({ $action: 'connection_info', ... })` |
| `disk` | `/v1/machines/{id}/disk` | `client.Machine().load({ $action: 'disk', ... })` |
| `usage` | `/v1/machines/{id}/usage` | `client.Machine().load({ $action: 'usage', ... })` |
| `desktop_stream` | `/v1/machines/{id}/desktop/stream` | `client.Machine().remove({ $action: 'desktop_stream', ... })` |
| `ssh_tokens` | `/v1/machines/{id}/ssh-tokens` | `client.Machine().remove({ $action: 'ssh_tokens', ... })` |

An action returns that action's OWN response, which is not necessarily a
Machine record — check the API definition for its shape.

```ts
const result = await client.Machine().create({
  $action: 'access',
  /* ...the action's own arguments */
})
```

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Machine().list()
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Machine().load({ id: 'machine_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Machine().create({
})
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Machine().update({
  id: 'machine_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Machine().remove({ id: 'machine_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MachineEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MachineIdentityEntity

Which of the workspace's machine identities a sandbox uses.

```ts
const machine_identity = client.MachineIdentity()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `identities` | `any[]` | Yes |  |
| `items` | `any[]` | Yes |  |
| `state` | `string` | Yes | none: no selection. |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.MachineIdentity().load({ machine_id: 'machine_id' })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. Resolves to the updated entity.

```ts
const result = await client.MachineIdentity().update({
  machine_id: 'machine_id',
  // Fields to update
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MachineIdentityEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MachineLogEntity

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

```ts
const machine_log = client.MachineLog()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `console` | `string` | Yes | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `boolean` | No | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | `boolean` | No | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | `string` | No | Why there is no console output, e.g. |
| `cursor` | `number` | Yes | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` | `string` | Yes |  |
| `operations` | `any[]` | Yes | The last 20 operations, oldest first. |
| `state` | `string` | Yes | The sandbox's state, as on Machine. |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.MachineLog().load({ machine_id: 'machine_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MachineLogEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MachineMetricEntity

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

```ts
const machine_metric = client.MachineMetric()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `cpuCount` | `number` | Yes | vCPUs. |
| `cpuUsedPct` | `number` | Yes | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | `number` | No | Storage reads, bytes per second over 90 s. |
| `diskTotal` | `number` | Yes | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `number` | No | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | `number` | No | Storage writes, bytes per second over 90 s. |
| `gpuCount` | `number` | No | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | `number` | No | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | `number` | No | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | `number` | No | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | `number` | Yes | Memory size. |
| `memUsed` | `number` | Yes | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | `number` | No | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | `number` | No | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` | `string` | Yes |  |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.MachineMetric().list({ machine_id: "example" })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MachineMetricEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MachineSecretEntity

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

```ts
const machine_secret = client.MachineSecret()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `directSecrets` | `any[]` | Yes | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | `any[]` | Yes | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | `Record<string, any>` | No | Managed environment and public CA installation. |
| `items` | `any[]` | Yes | Effective selected Secrets, including proxy all. |
| `proxy` | `Record<string, any>` | No | Last node acknowledgement, not continuous health. |
| `secrets` | `any` | Yes | Proxy selection only. |
| `usage` | `any[]` | No | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | `number` | Yes | Version of this sandbox's selection configuration. |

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

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.MachineSecret().load({ machine_id: 'machine_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.MachineSecret().create({
  machine_id: 'example_machine_id',
  directSecrets: [],
  envSecrets: [],
  items: [],
  secrets: 'example_secrets',
  version: 1,
})
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. Resolves to the updated entity.

```ts
const result = await client.MachineSecret().update({
  machine_id: 'machine_id',
  // Fields to update
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MachineSecretEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MachineVaultEntity

What the Vault writes into a sandbox; update writes the current items into it now.

```ts
const machine_vault = client.MachineVault()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `applied` | `any` | No | The last write into the machine; null: none yet. |
| `at` | `string` | No |  |
| `enabled` | `boolean` | No | The machine takes the Vault. |
| `env` | `any[]` | No | The variables exported. |
| `error` | `string` | No | Why the write failed, when it did. |
| `files` | `any[]` | No | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | `any[]` | No | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | `any[]` | No | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | `any[]` | No | Files of an earlier write removed because they no longer apply. |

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

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.MachineVault().load({ machine_id: 'machine_id' })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. Resolves to the updated entity.

```ts
const result = await client.MachineVault().update({
  machine_id: 'machine_id',
  // Fields to update
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MachineVaultEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MeEntity

The account the key belongs to, with the sandbox sizes it gets.

```ts
const me = client.Me()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `activated` | `boolean` | No | This account passed the invite gate (admins always have). |
| `admin` | `boolean` | No | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | `string` | No | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | `any[]` | No | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | `boolean` | No | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` | `string` | No |  |
| `billingEnabled` | `boolean` | No | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | `string` | No | Browser sessions only. |
| `directSecretRefs` | `boolean` | No | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | `boolean` | No | An administrator disabled the account. |
| `diskResize` | `string` | No | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | `string` | No | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | `boolean` | No | This server emails workspace invites (server.json `email`). |
| `exportOnly` | `boolean` | No | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | `number` | No | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | `any[]` | No | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | `boolean` | No | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | `string` | No | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | `string` | Yes | GitHub login at last sign-in (display only). |
| `macQueue` | `boolean` | No | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | `boolean` | No | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | `boolean` | No | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | `boolean` | No | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` | `string` | No |  |
| `networkPolicy` | `boolean` | No | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | `boolean` | No | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | `any` | No | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | `string` | No | Set for a workspace API key: its workspace. |
| `paidActivation` | `boolean` | No | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | `any[]` | No | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | `boolean` | No | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | `string` | No | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | `number` | Yes | Instabox user ID. |
| `waitlist` | `Record<string, any>` | No | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | `boolean` | No | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | `any[]` | No | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Me().load()
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MeEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## MemberEntity

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

```ts
const member = client.Member()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes | When they joined. |
| `email` | `string` | No | Verified email, when available. |
| `id` | `string` | No |  |
| `login` | `string` | Yes |  |
| `role` | `string` | Yes |  |
| `userId` | `number` | Yes |  |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Member().list({ org_id: "example" })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Member().update({
  id: 1,
  org_id: 'org_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Member().remove({ id: 1, org_id: 'org_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `MemberEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## OomClaimEntity

The newest out-of-memory kill of a background job's processes in a sandbox.

```ts
const oom_claim = client.OomClaim()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `anonRssBytes` | `number` | Yes | The anonymous part of rssBytes. |
| `at` | `string` | Yes | When it was killed (to about a second). |
| `bootId` | `string` | No | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | `boolean` | Yes | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` | `number` | Yes |  |
| `process` | `string` | Yes | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | `number` | Yes | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | `number` | No | The killed process's user ID, when the kernel logged it. |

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

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.OomClaim().create({
  machine_id: 'example_machine_id',
  bootId: 'example_bootId',
  cgroup: true,
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `OomClaimEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## OperationEntity

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

```ts
const operation = client.Operation()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes |  |
| `error` | `any` | Yes |  |
| `forkInherited` | `boolean` | No | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `string` | No | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` | `string` | Yes |  |
| `machine` | `any` | No | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `string` | Yes |  |
| `phase` | `string` | No | Free text progress, e.g. |
| `scheduledAt` | `string` | No | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `string` | Yes | `succeeded` and `failed` are terminal. |
| `trigger` | `string` | No | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `any` | No | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `string` | Yes |  |
| `updatedAt` | `string` | Yes |  |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Operation().load({ id: 'operation_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `OperationEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## OrgEntity

A workspace (an org) you belong to, with its limits and this month's usage.

```ts
const org = client.Org()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allowedSpecs` | `any[]` | No | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | `Record<string, any>` | No | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | `string` | No | Set while a workspace has no card on file. |
| `createdAt` | `string` | Yes |  |
| `disabledAt` | `string` | No | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` | `string` | Yes |  |
| `kind` | `string` | Yes | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` | `Record<string, any>` | No |  |
| `name` | `string` | Yes |  |
| `personal` | `boolean` | Yes | `kind` is `personal`. |
| `purgeAt` | `string` | No | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | `string` | No | Your role in the org. |
| `tier` | `string` | Yes |  |
| `usage` | `Record<string, any>` | No | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Org().list()
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Org().load({ id: 'org_id' })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Org().update({
  id: 'org_id',
  // Fields to update
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `OrgEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## PortEntity

An HTTP port of a sandbox given an HTTPS URL, public or private.

```ts
const port = client.Port()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `access` | `string` | Yes | `public`: anyone with the URL. |
| `address` | `string` | No | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` | `string` | Yes |  |
| `expiresAt` | `null` | No | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | `string` | Yes | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` | `string` | Yes |  |
| `name` | `string` | Yes | Omitted: the current name, or "Port N" for a new port. |
| `port` | `number` | Yes | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `string` | No | `http`: an HTTPS URL. |
| `rotateToken` | `boolean` | No | With a private port: a new token, returned in the response; connections that used the old one close. |
| `token` | `string` | No | A private port's token (`ibp_...`), only in the publish response that created or rotated it. |
| `tokenUrl` | `string` | No | `url` with `?_token=<token>`: the link to share. |
| `url` | `string` | Yes | `https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`. |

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

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Port().list()
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Port().create({
  machine_id: 'example_machine_id',
  port: 1,
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Port().remove({ id: 1, machine_id: 'machine_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `PortEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## ProcessEntity

A process in a sandbox, live or as last seen.

```ts
const process_ = client.Process()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `command` | `string` | Yes | The full command line. |
| `cpuPercent` | `number` | Yes |  |
| `elapsedSeconds` | `number` | Yes |  |
| `memPercent` | `number` | Yes |  |
| `pid` | `number` | Yes |  |
| `ppid` | `number` | Yes |  |
| `user` | `string` | Yes |  |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Process().list({ machine_id: "example" })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `ProcessEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## SecretEntity

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

```ts
const secret = client.Secret()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes |  |
| `delivery` | `string` | Yes | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `any[]` | Yes | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | `string` | Yes | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | `string` | Yes | A unique environment variable name within an org. |
| `orgId` | `string` | Yes |  |
| `size` | `number` | Yes | Raw value size in bytes. |
| `updatedAt` | `string` | Yes |  |
| `value` | `string` | No | UTF-8 text without NUL, at most 65536 bytes. |
| `version` | `number` | Yes |  |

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

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Secret().list({ org_id: "example" })
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Secret().update({
  id: 'secret_id',
  org_id: 'org_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Secret().remove({ id: 'secret_id', org_id: 'org_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `SecretEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## SecretImportEntity

A batch of workspace secrets created or replaced in one call.

```ts
const secret_import = client.SecretImport()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `delivery` | `string` | No | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `any[]` | No | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` | `any[]` | Yes |  |
| `values` | `Record<string, any>` | No | Names and values to replace atomically; omitted names stay unchanged. |

### Field Usage by Operation

| Field | create |
| --- | --- |
| `delivery` | Yes |
| `hosts` | - |
| `items` | - |
| `values` | Yes |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.SecretImport().create({
  org_id: 'example_org_id',
  delivery: 'example_delivery',
  values: {},
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `SecretImportEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## SnapshotEntity

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

```ts
const snapshot = client.Snapshot()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes |  |
| `dataSizeBytes` | `number` | No | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | `any` | No | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` | `string` | No |  |
| `error` | `string` | No | Why a `failed` snapshot failed. |
| `exclusiveBytes` | `number` | No | No longer computed; servers leave it out. |
| `forFork` | `boolean` | No | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | `string` | No | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `string` | Yes | `sn_...` (`im_...` for older snapshots). |
| `name` | `string` | Yes | Unique among the org's live snapshots. |
| `orgId` | `string` | Yes | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | `string` | No | When the visibility became community or official. |
| `publisherLogin` | `string` | No | Who shared or published it. |
| `rootOnly` | `boolean` | No | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | `number` | Yes | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | `boolean` | No | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` | `string` | Yes |  |
| `sourceSnapshotSeq` | `number` | Yes | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `string` | Yes | `ready` can be used. |
| `template` | `Record<string, any>` | Yes |  |
| `visibility` | `string` | No | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Snapshot().list()
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Snapshot().load({ id: 'snapshot_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Snapshot().create({
  machine_id: 'example_machine_id',
  name: 'example_name',
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Snapshot().remove({ id: 'snapshot_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `SnapshotEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## SshTokenEntity

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

```ts
const ssh_token = client.SshToken()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `background` | `boolean` | No | True for a background token. |
| `backgroundActive` | `boolean` | No | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `string` | No | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` | `string` | No |  |
| `expiresAt` | `string` | No | Absent: the token does not expire (`noExpiry`). |
| `host` | `string` | No | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | `string` | No | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | `string` | Yes | Connection ID (`cn_…`) of the token's grant. |
| `machineId` | `string` | No |  |
| `moshCommand` | `string` | No | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | `string` | Yes | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | `boolean` | No | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` | `number` | No |  |
| `revokedAt` | `string` | No |  |
| `token` | `string` | No | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | `number` | No | Default 604800 (7 days), max 2592000 (30 days). |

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

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.SshToken().list({ machine_id: "example" })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.SshToken().create({
  machine_id: 'example_machine_id',
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.SshToken().remove({ id: 'ssh_token_id', machine_id: 'machine_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `SshTokenEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## TemplateEntity

A template a sandbox can be created from.

```ts
const template = client.Template()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `arch` | `string` | Yes |  |
| `capabilities` | `any[]` | No | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | `boolean` | No | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | `boolean` | No | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | `Record<string, any>` | Yes | A sandbox's size. |
| `description` | `string` | No |  |
| `digest` | `string` | Yes | sha256:<rootfs sha> |
| `gpu` | `boolean` | No | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | `string` | No | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | `any[]` | No | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | `boolean` | No | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` | `string` | Yes |  |
| `kernel` | `string` | No | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | `boolean` | No | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | `any` | No | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | `string` | No | The template's guest OS. |
| `ownSize` | `boolean` | No | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | `string` | No | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | `boolean` | No | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | `any[]` | No | The sizes `preboot` applies to. |
| `restricted` | `boolean` | No | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | `Record<string, any>` | No | Software baked into the template, e.g. |
| `sizes` | `any[]` | No | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | `boolean` | No | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` | `string` | Yes |  |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Template().list()
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `TemplateEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## UploadUrlEntity

A short-lived signed URL that uploads one file into a sandbox.

```ts
const upload_url = client.UploadUrl()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `expiresAt` | `string` | Yes |  |
| `expiresInSeconds` | `number` | No | Lifetime; default 900. |
| `maxBytes` | `number` | Yes | The largest body the URL takes (5 GiB). |
| `method` | `string` | Yes |  |
| `mode` | `string` | No | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | `boolean` | No | Create missing parent directories. |
| `path` | `string` | Yes | Absolute path of the file to write. |
| `url` | `string` | Yes | PUT the file's raw bytes here; it carries its own credential. |

### Operations

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.UploadUrl().create({
  machine_id: 'example_machine_id',
  path: 'example_path',
})
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `UploadUrlEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## UsageEntity

The account's storage use, limits, this month's cost and credit balance.

```ts
const usage = client.Usage()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `allocatedDiskGiB` | `number` | No | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | `string \| null` | Yes | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | `any` | No | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | `number` | Yes | No longer computed: always 0. |
| `images` | `number` | Yes | Deprecated: `snapshots` (same value). |
| `limits` | `Record<string, any>` | Yes | Your limits. |
| `logicalBytes` | `number` | Yes | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | `number` | Yes | Your sandboxes, in any state. |
| `org` | `any` | No | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | `number` | Yes | Your snapshots. |
| `storage` | `any` | No | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | `number` | Yes | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

### Operations

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Usage().load()
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `UsageEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## UsageMachineEntity

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

```ts
const usage_machine = client.UsageMachine()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `computeUSD` | `number` | Yes | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | `string` | No | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | `number` | Yes | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | `number` | Yes | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | `number` | Yes | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | `number` | Yes | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | `boolean` | Yes | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | `number` | No | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | `string` | No | Their GPU type; absent without one. |
| `gpuUSD` | `number` | No | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | `number` | No | The sandbox's GPUs; absent without one. |
| `id` | `string` | Yes |  |
| `memGiBSeconds` | `number` | Yes | Memory GiB times running seconds. |
| `metadata` | `Record<string, any>` | Yes | The sandbox's metadata; `{}` without any. |
| `name` | `string \| null` | Yes | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | `number` | Yes | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | `number` | Yes | vCPUs times running seconds. |

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.UsageMachine().list()
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `UsageMachineEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


---

## WebhookEntity

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

```ts
const webhook = client.Webhook()
```

### Fields

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `createdAt` | `string` | Yes |  |
| `description` | `string` | Yes |  |
| `disabledReason` | `string` | No | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` | `boolean` | Yes |  |
| `events` | `any[]` | Yes |  |
| `failingSince` | `string` | No | The first failed attempt since the last success. |
| `id` | `string` | Yes |  |
| `orgId` | `string` | Yes |  |
| `secret` | `string` | No | The signing secret (`whsec_` + base64 key), only in the responses of create and rotate. |
| `updatedAt` | `string` | Yes |  |
| `url` | `string` | Yes |  |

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

### Actions

This entity exposes custom API actions in addition to the standard
operations. Select one with `$action` in the call's argument; the
remaining keys are sent as that action's payload.

| Action | Route | Call |
| --- | --- | --- |
| `rotate` | `/v1/orgs/{id}/webhooks/{webhookId}/rotate` | `client.Webhook().create({ $action: 'rotate', ... })` |
| `test` | `/v1/orgs/{id}/webhooks/{webhookId}/test` | `client.Webhook().create({ $action: 'test', ... })` |

An action returns that action's OWN response, which is not necessarily a
Webhook record — check the API definition for its shape.

```ts
const result = await client.Webhook().create({
  $action: 'rotate',
  /* ...the action's own arguments */
})
```

### Operations

#### `list(match: object, ctrl?: object)`

List entities matching the given criteria. Resolves to an array of entities, one per record.

```ts
const results = await client.Webhook().list({ org_id: "example" })
```

#### `load(match: object, ctrl?: object)`

Load a single entity matching the given criteria. Resolves to the entity, whose record `data()` reads.

```ts
const result = await client.Webhook().load({ id: 'webhook_id', org_id: 'org_id' })
```

#### `create(data: object, ctrl?: object)`

Create a new entity with the given data. Resolves to the created entity.

```ts
const result = await client.Webhook().create({
  org_id: 'example_org_id',
  events: [],
  url: 'example_url',
})
```

#### `update(data: object, ctrl?: object)`

Update an existing entity. The data must include the entity `id`. Resolves to the updated entity.

```ts
const result = await client.Webhook().update({
  id: 'webhook_id',
  org_id: 'org_id',
  // Fields to update
})
```

#### `remove(match: object, ctrl?: object)`

Remove the entity matching the given criteria. Resolves to the entity, marked as deleted.

```ts
const result = await client.Webhook().remove({ id: 'webhook_id', org_id: 'org_id' })
```

### Common Methods

#### `data(data?: object)`

Get or set the entity data. When called with data, sets the entity's
internal data and returns the current data. When called without
arguments, returns a copy of the current data.

#### `match(match?: object)`

Get or set the entity match criteria. Works the same as `data()`.

#### `make()`

Create a new `WebhookEntity` instance with the same client and
options.

#### `client()`

Return the parent `InstaboxSDK` instance.

#### `entopts()`

Return a copy of the entity options.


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

```ts
const client = new InstaboxSDK({
  feature: {
    debug: { active: true },
    idempotency: { active: true },
    metrics: { active: true },
    paging: { active: true },
    ratelimit: { active: true },
    retry: { active: true },
    secrets: { active: true },
    test: { active: true },
    timeout: { active: true },
  }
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

