# Instabox Zig SDK



The Zig SDK for the Instabox API — an entity-oriented client following idiomatic Zig conventions.

The SDK exposes the API as semantic **Entities** — for example `client.activity_lease(h.vnull())` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
Zig has no central package registry, so this package is distributed as a
git tag (`zig/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/instabox-sdk/tags)). Add it to
your `build.zig.zon` dependencies, or build from a source checkout:

```bash
cd zig && zig build
```

To depend on it from another project, add the tagged archive to
`build.zig.zon`:

```zig
.dependencies = .{
    .sdk = .{
        .url = "https://github.com/voxgig-sdk/instabox-sdk/archive/refs/tags/zig/vX.Y.Z.tar.gz",
        // .hash = "...", // filled in by `zig fetch`
    },
},
```


### On Windows

The Makefile's `clean` and `test` recipes run Unix shell commands: on Windows, run
them from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the InstaBox API SDK for Zig to this project.
Install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. Its test client is `sdk.test_sdk(h.vnull(), h.vnull())`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

// init is the std.process.Init that main receives.
const client = switch (sdk.InstaboxSDK.new(h.jo(&.{
    .{ "apikey", h.vstr(init.environ_map.get("INSTABOX_APIKEY") orelse "") },
}))) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

### 2. Load an app

App is nested under machine, so provide the `machine_id`.
`load()`'s `.ok` carries the entity; `asEntity().data(null)` reads its
record.

```zig
switch (client.app(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("example_machine_id") }}), h.vnull())) {
    .ok => |app| std.debug.print("{s}\n", .{h.stringify(app.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

### 3. Update and remove

```zig
// Update
switch (client.activity_lease(h.vnull()).update(h.jo(&.{.{ "id", h.vstr("example_id") }, .{ "machine_id", h.vstr("example_machine_id") }, .{ "ttlSeconds", h.vnum(1) }}), h.vnull())) {
    .ok => |updated| std.debug.print("{s}\n", .{h.stringify(updated.asEntity().data(null))}),
    .err => |e| std.debug.print("update failed: {s}\n", .{e.msg}),
}

// Remove
switch (client.activity_lease(h.vnull()).remove(h.jo(&.{.{ "id", h.vstr("example_id") }, .{ "machine_id", h.vstr("example_machine_id") }}), h.vnull())) {
    .ok => std.debug.print("removed\n", .{}),
    .err => |e| std.debug.print("remove failed: {s}\n", .{e.msg}),
}
```


## Error handling

Entity operations return a union of `.ok` and `.err`, so `switch` on the result:

```zig
switch (client.gpu_queue(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |gpu_queue_list| {
        for (gpu_queue_list) |gpu_queue| {
            std.debug.print("{s}\n", .{h.stringify(gpu_queue.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

An operation answered `401` or `403` fails with the code
`request_status` and that status. Where the client put no credential on
the request and its `apikey` option is not set, the message ends by saying
so:
`request: 401: Unauthorized: the apikey option is not set`.
With auth switched off, it ends `auth is switched off for this client`
instead. The ending states a fact about the client's options, not about
what reached the server, so a credential added another way, such as
another header, a cookie, a hook or the caller's own transport, does not
change it. A request gets neither ending where the client put a credential
on it, from its options or from a header the call passed, or where it
carries a header the caller set in the `headers` option under the
scheme's own header name.
Nor does a client whose `secrets` feature is active, since the feature
places its credential after the step that decides the ending.

`direct()` does **not** fail on an error response — it
returns the result map. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```zig
const result = client.direct(h.jo(&.{
    .{ "path", h.vstr("/v1/machines/{id}/app") },
    .{ "method", h.vstr("GET") },
    .{ "params", h.jo(&.{.{ "id", h.vstr("example_id") }}) },
}));

if (!(h.get_bool(result, "ok") orelse false)) {
    std.debug.print("request failed: {d} {s}\n", .{
        h.to_int(h.getp(result, "status")), h.stringify(h.getp(result, "err")),
    });
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```zig
const result = client.direct(h.jo(&.{
    .{ "path", h.vstr("/v1/machines/{id}/app") },
    .{ "method", h.vstr("GET") },
    .{ "params", h.jo(&.{.{ "id", h.vstr("example") }}) },
}));

if (h.get_bool(result, "ok") orelse false) {
    std.debug.print("{d}\n", .{h.to_int(h.getp(result, "status"))}); // 200
    std.debug.print("{s}\n", .{h.stringify(h.getp(result, "data"))}); // response body
} else {
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present.
    std.debug.print("{s}\n", .{h.get_str(result, "err") orelse ""});
}
```

### Prepare a request without sending it

```zig
// prepare() returns the fetch definition (an error union — use `catch`/`try`).
const fetchdef = client.prepare(h.jo(&.{
    .{ "path", h.vstr("/v1/machines/{id}/app") },
    .{ "method", h.vstr("GET") },
    .{ "params", h.jo(&.{.{ "id", h.vstr("example") }}) },
})) catch unreachable;

std.debug.print("{s}\n", .{h.get_str(fetchdef, "url") orelse ""});
std.debug.print("{s}\n", .{h.get_str(fetchdef, "method") orelse ""});
std.debug.print("{s}\n", .{h.stringify(h.getp(fetchdef, "headers"))});
```

### Use test mode

Create a mock client for unit testing — no server required:

```zig
const client = sdk.test_sdk(h.vnull(), h.vnull());

// list's .ok is one entity per mock record, .err the error.
switch (client.gpu_queue(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |gpu_queue_list| {
        for (gpu_queue_list) |gpu_queue| {
            std.debug.print("{s}\n", .{h.stringify(gpu_queue.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

### Point at a different server

Override the base URL to reach a local or staging server:

```zig
const client = switch (sdk.InstaboxSDK.new(h.jo(&.{
    .{ "base", h.vstr("http://localhost:8080") },
}))) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

### Run the test suite

The generated suite runs offline, against the mock transport. This SDK
has no live tests.

```bash
cd zig && zig build test
```


## Reference

### InstaboxSDK

```zig
const std = @import("std");
const sdk = @import("sdk");
const h = sdk.h;

const client = switch (sdk.InstaboxSDK.new(options)) {
    .ok => |c| c,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
```

Creates a new SDK client. `options` is a `Value` map (`h.vnull()` for
none) carrying any of the following keys:

| Option | Value type | Description |
| --- | --- | --- |
| `apikey` | string | The API key the client authenticates with. |
| `auth` | map | How the client sends its credential, set key by key in the rows that follow it. Null sends no credential, even where one is set. |
| `auth.basic` | boolean | Whether the API key is sent as an HTTP Basic credential. |
| `auth.in` | string | Where the credential is sent: `header`, `query` or `cookie`. Empty is the header. |
| `auth.name` | string | The header, query parameter or cookie that carries the credential. Empty is the name the API declares. |
| `auth.prefix` | string | The scheme word sent before the credential, such as `Bearer`. Empty sends the credential alone. |
| `auth.scheme` | string | The security scheme the client authenticates with, by the name the API declares or by a kind only one scheme has: basic, key or hmac. Empty is the scheme of the server the client uses, else the API's own. |
| `base` | string | The base URL every request path is joined to. |
| `prefix` | string | A path added before every request path. |
| `server` | string \| map \| nil | The name of a declared server, or values for the variables in the base URL keyed by variable name. A non-empty base URL option wins. |
| `suffix` | string | A path added after every request path. |
| `headers` | map | Headers sent with every request, keyed by header name. |
| `params` | map | Default values for path and query parameters, keyed by parameter name. A value given on the call or the entity wins, and an operation never receives a parameter it does not declare. |
| `maxBuffer` | number \| nil | The most bytes a response body read into memory may hold. Unset, the client allows 16 MiB. |
| `system.fetch` | any | A transport function the client sends every request through, in place of its own. |
| `test.active` | boolean | Whether the client is in test mode. |
| `test.entity` | map | Test-mode settings, keyed by entity name. |
| `tls.ca` | string | A PEM certificate authority, trusted in place of the system's. |
| `tls.fingerprint` | string | The SHA-256 fingerprint of the one server certificate to trust. |
| `allow.method` | string | The HTTP methods the client may send, comma-separated. |
| `allow.op` | string | The operations the client may call, comma-separated, each an operation key such as `load` or `<entity>.<op>`. |
| `clean.active` | boolean | Whether the client masks credentials in everything it emits. |
| `clean.hint` | string | How many trailing characters of a masked value stay visible. |
| `clean.keys` | string | Field names whose values are masked, comma-separated, matched by containment ignoring case, `-` and `_`. |
| `clean.mask` | string | The text that replaces a masked value. |
| `clean.min` | string | The length of the shortest value the client registers for masking. |
| `clean.values` | string | Further values to mask wherever they appear, comma-separated. |
| `entity` | map | Settings per entity, keyed by entity name. |
| `feature` | map | Settings per feature, keyed by feature name. Each feature lists its own options. |

### test_sdk

```zig
const client = sdk.test_sdk(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be
`h.vnull()`.

### InstaboxSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options_map` | `() Value` | Deep copy of the current SDK options. |
| `get_utility` | `() *Utility` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs: Value) E!Value` | Build an HTTP request definition without sending. |
| `direct` | `(fetchargs: Value) Value` | Build and send an HTTP request. Returns a result map (branch on `ok`). |
| `activity_lease` | `(entopts: Value) *ActivityLeaseEntity` | Create an ActivityLease entity instance. |
| `app` | `(entopts: Value) *AppEntity` | Create an App entity instance. |
| `app_template` | `(entopts: Value) *AppTemplateEntity` | Create an AppTemplate entity instance. |
| `delivery` | `(entopts: Value) *DeliveryEntity` | Create a Delivery entity instance. |
| `exec_history_entry` | `(entopts: Value) *ExecHistoryEntryEntity` | Create an ExecHistoryEntry entity instance. |
| `export_` | `(entopts: Value) *ExportEntity` | Create an Export entity instance. |
| `export_source` | `(entopts: Value) *ExportSourceEntity` | Create an ExportSource entity instance. |
| `feedback_report` | `(entopts: Value) *FeedbackReportEntity` | Create a FeedbackReport entity instance. |
| `file` | `(entopts: Value) *FileEntity` | Create a File entity instance. |
| `github_job` | `(entopts: Value) *GithubJobEntity` | Create a GithubJob entity instance. |
| `github_job_stat` | `(entopts: Value) *GithubJobStatEntity` | Create a GithubJobStat entity instance. |
| `gpu_queue` | `(entopts: Value) *GpuQueueEntity` | Create a GpuQueue entity instance. |
| `identity` | `(entopts: Value) *IdentityEntity` | Create an Identity entity instance. |
| `invite` | `(entopts: Value) *InviteEntity` | Create an Invite entity instance. |
| `invite_code` | `(entopts: Value) *InviteCodeEntity` | Create an InviteCode entity instance. |
| `mac_queue` | `(entopts: Value) *MacQueueEntity` | Create a MacQueue entity instance. |
| `machine` | `(entopts: Value) *MachineEntity` | Create a Machine entity instance. |
| `machine_identity` | `(entopts: Value) *MachineIdentityEntity` | Create a MachineIdentity entity instance. |
| `machine_log` | `(entopts: Value) *MachineLogEntity` | Create a MachineLog entity instance. |
| `machine_metric` | `(entopts: Value) *MachineMetricEntity` | Create a MachineMetric entity instance. |
| `machine_secret` | `(entopts: Value) *MachineSecretEntity` | Create a MachineSecret entity instance. |
| `machine_vault` | `(entopts: Value) *MachineVaultEntity` | Create a MachineVault entity instance. |
| `me` | `(entopts: Value) *MeEntity` | Create a Me entity instance. |
| `member` | `(entopts: Value) *MemberEntity` | Create a Member entity instance. |
| `oom_claim` | `(entopts: Value) *OomClaimEntity` | Create an OomClaim entity instance. |
| `operation` | `(entopts: Value) *OperationEntity` | Create an Operation entity instance. |
| `org` | `(entopts: Value) *OrgEntity` | Create an Org entity instance. |
| `port` | `(entopts: Value) *PortEntity` | Create a Port entity instance. |
| `process` | `(entopts: Value) *ProcessEntity` | Create a Process entity instance. |
| `secret` | `(entopts: Value) *SecretEntity` | Create a Secret entity instance. |
| `secret_import` | `(entopts: Value) *SecretImportEntity` | Create a SecretImport entity instance. |
| `snapshot` | `(entopts: Value) *SnapshotEntity` | Create a Snapshot entity instance. |
| `ssh_token` | `(entopts: Value) *SshTokenEntity` | Create a SshToken entity instance. |
| `template` | `(entopts: Value) *TemplateEntity` | Create a Template entity instance. |
| `upload_url` | `(entopts: Value) *UploadUrlEntity` | Create an UploadUrl entity instance. |
| `usage` | `(entopts: Value) *UsageEntity` | Create an Usage entity instance. |
| `usage_machine` | `(entopts: Value) *UsageMachineEntity` | Create an UsageMachine entity instance. |
| `webhook` | `(entopts: Value) *WebhookEntity` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch: Value, ctrl: Value) EntResult` | Load a single entity by match criteria. |
| `list` | `(reqmatch: Value, ctrl: Value) EntListResult` | List entities matching the criteria (`.ok` is a slice of entities, one per record). |
| `create` | `(reqdata: Value, ctrl: Value) EntResult` | Create a new entity. |
| `update` | `(reqdata: Value, ctrl: Value) EntResult` | Update an existing entity. |
| `remove` | `(reqmatch: Value, ctrl: Value) EntResult` | Remove an entity, which is returned marked as deleted. |
| `stream` | `(action: []const u8, args: Value, callopts: Value) StreamResult` | Run an op through the pipeline: `.ok` with its result items, or `.err` with the error that failed it. |
| `data` | `(args: ?Value) Value` | Get entity data (pass a map to set). |
| `matchv` | `(args: ?Value) Value` | Get entity match criteria (pass a map to set). |
| `get_name` | `() []const u8` | Return the entity name. |

### Result shape

Entity operations return a result union — `switch` on it: `.ok` carries
the entity (`EntResult`), or for `list` a slice of entities, one per record
(`EntListResult`), and `asEntity().data(null)` reads an entity's record;
`.err` carries the branded error pointer.

The `direct()` escape hatch returns a result `Value` map directly (no
error union) — even on a non-2xx response — that you branch on via
`h.get_bool(result, "ok")`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `number` | HTTP status code. |
| `headers` | `map` | Response headers. |
| `data` | `any` | Parsed JSON response body. |
| `text` | `string` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` carries the error message.

### Entities

#### ActivityLease

| Field | Description |
| --- | --- |
| `expiresAt` |  |
| `id` |  |
| `machineId` |  |
| `ttlSeconds` | 30-3600 seconds; 0 or absent uses 300. |

Operations: update, remove.

API path: `/v1/machines/{id}/activity-leases/{leaseID}`

#### App


Operations: load.

API path: `/v1/machines/{id}/app`

#### AppTemplate

| Field | Description |
| --- | --- |
| `authorGithub` |  |
| `authors` |  |
| `availableGpu` |  |
| `extras` |  |
| `gpus` |  |
| `id` |  |
| `installCount` |  |
| `installScope` |  |
| `kind` |  |
| `recipeUrl` |  |
| `title` |  |

Operations: list.

API path: `/v1/app-templates`

#### Delivery

| Field | Description |
| --- | --- |
| `attemptLog` |  |
| `attempts` |  |
| `createdAt` |  |
| `eventId` |  |
| `eventType` |  |
| `id` |  |
| `lastAttemptAt` |  |
| `lastError` |  |
| `lastStatus` |  |
| `nextAttemptAt` | Pending only. |
| `payload` | The body of every webhook request. |
| `retryable` | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` |  |

Operations: list.

API path: `/v1/orgs/{id}/webhooks/{webhookId}/deliveries`

#### ExecHistoryEntry

| Field | Description |
| --- | --- |
| `command` | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | The request's `cwd` (absent: HOME). |
| `durationMs` |  |
| `endedAt` |  |
| `exitCode` | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | Command ID (`ex_…`). |
| `machineId` |  |
| `outputTruncated` | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` |  |
| `status` | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | Size of the stored stderr. |
| `stdout` | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | Size of the stored stdout. |
| `streamed` | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` |  |
| `truncated` | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | The account that ran it. |

Operations: list, load.

API path: `/v1/machines/{id}/history`

#### Export

| Field | Description |
| --- | --- |
| `bytes` | The archive's size, once ready. |
| `createdAt` |  |
| `error` |  |
| `expiresAt` | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `exp_...` |
| `machineId` |  |
| `name` | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` |  |
| `readyAt` |  |
| `requestedBy` |  |
| `savedAt` | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` |  |
| `status` | `ready`: download it. |

Operations: load, create.

API path: `/v1/exports/{id}`

#### ExportSource

| Field | Description |
| --- | --- |
| `dataSizeBytes` | The size of its `/data` disk. |
| `export` | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` |  |
| `kind` |  |
| `name` |  |

Operations: list.

API path: `/v1/orgs/{id}/exports`

#### FeedbackReport

| Field | Description |
| --- | --- |
| `area` |  |
| `client_version` |  |
| `command` |  |
| `component` |  |
| `detail` |  |
| `doc_ref` |  |
| `error` |  |
| `expected` |  |
| `id` |  |
| `os` |  |
| `sandbox` |  |
| `severity` |  |
| `status` |  |
| `ticket` |  |
| `title` |  |
| `type` |  |
| `workaround` |  |

Operations: create.

API path: `/v1/feedback`

#### File

| Field | Description |
| --- | --- |
| `binary` | The file is not UTF-8 text; content is empty. |
| `content` | A text file's content (UTF-8). |
| `created` | The file is new (201); false when it replaced one (200). |
| `entries` | A directory's entries, directories first, then by name. |
| `modTime` |  |
| `mode` | As ls -l, for example drwxr-xr-x. |
| `name` |  |
| `path` | The path read, with symbolic links resolved. |
| `sha256` | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | Bytes; 0 for a directory. |
| `target` | A symbolic link's target, as stored. |
| `truncated` | The directory has more entries, or the file more bytes, than returned. |
| `type` |  |

Operations: list, load, update.

API path: `/v1/machines/{id}/files`

#### GithubJob

| Field | Description |
| --- | --- |
| `actor` | The GitHub login that triggered its run; left out for a job recorded before it was. |
| `branch` | Its run's head branch; left out for a job recorded before it was. |
| `commit` | Its run's head commit SHA; left out for a job recorded before it was. |
| `completedAt` |  |
| `completionSource` | How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox… |
| `conclusion` | GitHub's conclusion once completed: success, failure, cancelled... |
| `createdAt` | When GitHub queued it. |
| `id` | The GitHub workflow job ID. |
| `job` |  |
| `labels` | The job's runs-on labels. |
| `machineId` | The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box. |
| `ranOn` | The runner GitHub ran the job on. |
| `readyAt` | When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt). |
| `reason` | Why the job waits, was refused or failed. |
| `repo` | owner/name |
| `size` | The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them. |
| `snapshot` | The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g. |
| `startedAt` | When a runner took it; the wait is from createdAt. |
| `state` |  |
| `wait` | What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it… |
| `workflow` |  |

Operations: list, load.

API path: `/v1/orgs/{id}/github/jobs`

#### GithubJobStat

| Field | Description |
| --- | --- |
| `buckets` | With step: every step from from, oldest first. |
| `bySize` | Each size with jobs, small to large. |
| `days` | How many days, today included. |
| `jobs` | Jobs queued. |
| `passed` | Of those, jobs with conclusion `success`. |
| `perDay` | Every day, oldest first. |
| `ran` | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | Seconds from a runner taking the job to its end. |
| `step` | The step asked for, in seconds. |
| `wait` | Seconds from queued to a runner taking the job. |

Operations: load.

API path: `/v1/orgs/{id}/github/stats`

#### GpuQueue

| Field | Description |
| --- | --- |
| `cancelling` | As in `MachineQueue`. |
| `enqueuedAt` |  |
| `expiresAt` |  |
| `gpuType` |  |
| `gpus` |  |
| `id` |  |
| `kind` | As in `MachineQueue`. |
| `machineId` |  |
| `machineName` | The sandbox's name; absent once it is deleted. |
| `orgId` |  |
| `position` | As in `MachineQueue`; absent unless queued. |
| `reason` | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | When the entry ended; absent while live. |
| `state` | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

Operations: list, remove.

API path: `/v1/gpu-queue`

#### Identity

| Field | Description |
| --- | --- |
| `audience` | The tokens' aud claim. |
| `claimMetadata` | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` |  |
| `header` | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` |  |
| `name` | A machine identity's name, unique within an org. |
| `orgId` |  |
| `updatedAt` |  |
| `version` |  |

Operations: list, update, remove.

API path: `/v1/orgs/{id}/identities`

#### Invite

| Field | Description |
| --- | --- |
| `createdAt` |  |
| `createdBy` |  |
| `email` | Where the invite was emailed, lowercased. |
| `expiresAt` |  |
| `id` |  |
| `orgId` |  |
| `redeemedAt` |  |
| `redeemedBy` |  |
| `revokedAt` |  |
| `role` | The role the invitee joins with (default member). |

Operations: list, create, remove.

API path: `/v1/orgs/{id}/invites`

#### InviteCode

| Field | Description |
| --- | --- |
| `code` | The code to hand out. |
| `createdAt` |  |
| `maxUses` | How many people the workspace's codes let in together. |
| `redeemers` | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `used`: nobody else can join with it. |
| `useCount` | How many people joined with any of the workspace's codes. |

Operations: load.

API path: `/v1/orgs/{id}/invite-code`

#### MacQueue

| Field | Description |
| --- | --- |
| `id` |  |

Operations: remove.

API path: `/v1/mac-queue/{id}`

#### Machine

| Field | Description |
| --- | --- |
| `abuseLock` | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | Optional services to start for the selected app template. |
| `appTemplateId` | A released app template from the Dashboard catalog. |
| `apply` | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` |  |
| `createdByApp` | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | Default: running. |
| `directSecrets` | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` |  |
| `failFast` | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` |  |
| `identities` | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` |  |
| `lastOom` | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | The Mac lease a macOS sandbox runs under. |
| `machine` | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` |  |
| `maxRunMinutes` | Maximum continuous runtime in minutes. |
| `memMiB` | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | String labels. |
| `model` | Ignored: every Mac is the same. |
| `name` | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | The sandbox's outbound network policy. |
| `oomKills` | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | The active operation, if any. |
| `orgId` | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | Storage (`/data`) size in GiB. |
| `phase` | Free text progress, e.g. |
| `pool` | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | Increases with each accepted change. |
| `rootDiskGiB` | System files size in GiB. |
| `runStartedAt` | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` |  |
| `scheduledAt` | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | Proxy Secrets from this org. |
| `snapshot` |  |
| `snapshotId` | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | A sandbox's size. |
| `state` | `succeeded` and `failed` are terminal. |
| `storage` | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` |  |
| `templateId` | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` |  |
| `updatedAt` |  |
| `vault` | Whether legacy Vault delivery is enabled. |
| `vcpus` | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

Operations: list, load, create, update, remove.

API path: `/v1/machines`

#### MachineIdentity

| Field | Description |
| --- | --- |
| `identities` |  |
| `items` |  |
| `state` | none: no selection. |

Operations: load, update.

API path: `/v1/machines/{id}/identities`

#### MachineLog

| Field | Description |
| --- | --- |
| `console` | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | Why there is no console output, e.g. |
| `cursor` | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` |  |
| `operations` | The last 20 operations, oldest first. |
| `state` | The sandbox's state, as on Machine. |

Operations: load.

API path: `/v1/machines/{id}/logs`

#### MachineMetric

| Field | Description |
| --- | --- |
| `cpuCount` | vCPUs. |
| `cpuUsedPct` | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | Storage reads, bytes per second over 90 s. |
| `diskTotal` | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | Storage writes, bytes per second over 90 s. |
| `gpuCount` | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | Memory size. |
| `memUsed` | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` |  |

Operations: list.

API path: `/v1/machines/{id}/metrics`

#### MachineSecret

| Field | Description |
| --- | --- |
| `directSecrets` | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | Managed environment and public CA installation. |
| `items` | Effective selected Secrets, including proxy all. |
| `proxy` | Last node acknowledgement, not continuous health. |
| `secrets` | Proxy selection only. |
| `usage` | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | Version of this sandbox's selection configuration. |

Operations: load, create, update.

API path: `/v1/machines/{id}/secrets`

#### MachineVault

| Field | Description |
| --- | --- |
| `applied` | The last write into the machine; null: none yet. |
| `at` |  |
| `enabled` | The machine takes the Vault. |
| `env` | The variables exported. |
| `error` | Why the write failed, when it did. |
| `files` | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | Files of an earlier write removed because they no longer apply. |

Operations: load, update.

API path: `/v1/machines/{id}/vault`

#### Me

| Field | Description |
| --- | --- |
| `activated` | This account passed the invite gate (admins always have). |
| `admin` | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` |  |
| `billingEnabled` | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | Browser sessions only. |
| `directSecretRefs` | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | An administrator disabled the account. |
| `diskResize` | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | This server emails workspace invites (server.json `email`). |
| `exportOnly` | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | GitHub login at last sign-in (display only). |
| `macQueue` | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` |  |
| `networkPolicy` | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | Set for a workspace API key: its workspace. |
| `paidActivation` | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | Instabox user ID. |
| `waitlist` | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

Operations: load.

API path: `/v1/me`

#### Member

| Field | Description |
| --- | --- |
| `createdAt` | When they joined. |
| `email` | Verified email, when available. |
| `id` |  |
| `login` |  |
| `role` |  |
| `userId` |  |

Operations: list, update, remove.

API path: `/v1/orgs/{id}/members`

#### OomClaim

| Field | Description |
| --- | --- |
| `anonRssBytes` | The anonymous part of rssBytes. |
| `at` | When it was killed (to about a second). |
| `bootId` | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` |  |
| `process` | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | The killed process's user ID, when the kernel logged it. |

Operations: create.

API path: `/v1/machines/{id}/oom/claim`

#### Operation

| Field | Description |
| --- | --- |
| `createdAt` |  |
| `error` |  |
| `forkInherited` | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` |  |
| `machine` | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` |  |
| `phase` | Free text progress, e.g. |
| `scheduledAt` | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `succeeded` and `failed` are terminal. |
| `trigger` | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` |  |
| `updatedAt` |  |

Operations: load.

API path: `/v1/operations/{id}`

#### Org

| Field | Description |
| --- | --- |
| `allowedSpecs` | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | Set while a workspace has no card on file. |
| `createdAt` |  |
| `disabledAt` | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` |  |
| `kind` | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` |  |
| `name` |  |
| `personal` | `kind` is `personal`. |
| `purgeAt` | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | Your role in the org. |
| `tier` |  |
| `usage` | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

Operations: list, load, update.

API path: `/v1/orgs`

#### Port

| Field | Description |
| --- | --- |
| `access` | `public`: anyone with the URL. |
| `address` | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` |  |
| `expiresAt` | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` |  |
| `name` | Omitted: the current name, or "Port N" for a new port. |
| `port` | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `http`: an HTTPS URL. |
| `rotateToken` | With a private port: a new token, returned in the response; connections that used the old one close. |
| `token` | A private port's token (`ibp_...`), only in the publish response that created or rotated it. |
| `tokenUrl` | `url` with `?_token=<token>`: the link to share. |
| `url` | `https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`. |

Operations: list, create, remove.

API path: `/v1/machines/{id}/ports`

#### Process

| Field | Description |
| --- | --- |
| `command` | The full command line. |
| `cpuPercent` |  |
| `elapsedSeconds` |  |
| `memPercent` |  |
| `pid` |  |
| `ppid` |  |
| `user` |  |

Operations: list.

API path: `/v1/machines/{id}/processes`

#### Secret

| Field | Description |
| --- | --- |
| `createdAt` |  |
| `delivery` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | A unique environment variable name within an org. |
| `orgId` |  |
| `size` | Raw value size in bytes. |
| `updatedAt` |  |
| `value` | UTF-8 text without NUL, at most 65536 bytes. |
| `version` |  |

Operations: list, update, remove.

API path: `/v1/orgs/{id}/secrets`

#### SecretImport

| Field | Description |
| --- | --- |
| `delivery` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` |  |
| `values` | Names and values to replace atomically; omitted names stay unchanged. |

Operations: create.

API path: `/v1/orgs/{id}/secrets/import`

#### Snapshot

| Field | Description |
| --- | --- |
| `createdAt` |  |
| `dataSizeBytes` | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` |  |
| `error` | Why a `failed` snapshot failed. |
| `exclusiveBytes` | No longer computed; servers leave it out. |
| `forFork` | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `sn_...` (`im_...` for older snapshots). |
| `name` | Unique among the org's live snapshots. |
| `orgId` | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | When the visibility became community or official. |
| `publisherLogin` | Who shared or published it. |
| `rootOnly` | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` |  |
| `sourceSnapshotSeq` | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `ready` can be used. |
| `template` |  |
| `visibility` | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

Operations: list, load, create, remove.

API path: `/v1/snapshots`

#### SshToken

| Field | Description |
| --- | --- |
| `background` | True for a background token. |
| `backgroundActive` | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` |  |
| `expiresAt` | Absent: the token does not expire (`noExpiry`). |
| `host` | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | Connection ID (`cn_…`) of the token's grant. |
| `machineId` |  |
| `moshCommand` | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` |  |
| `revokedAt` |  |
| `token` | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | Default 604800 (7 days), max 2592000 (30 days). |

Operations: list, create, remove.

API path: `/v1/machines/{id}/ssh-tokens`

#### Template

| Field | Description |
| --- | --- |
| `arch` |  |
| `capabilities` | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | A sandbox's size. |
| `description` |  |
| `digest` | sha256:<rootfs sha> |
| `gpu` | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` |  |
| `kernel` | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | The template's guest OS. |
| `ownSize` | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | The sizes `preboot` applies to. |
| `restricted` | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | Software baked into the template, e.g. |
| `sizes` | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` |  |

Operations: list.

API path: `/v1/templates`

#### UploadUrl

| Field | Description |
| --- | --- |
| `expiresAt` |  |
| `expiresInSeconds` | Lifetime; default 900. |
| `maxBytes` | The largest body the URL takes (5 GiB). |
| `method` |  |
| `mode` | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | Create missing parent directories. |
| `path` | Absolute path of the file to write. |
| `url` | PUT the file's raw bytes here; it carries its own credential. |

Operations: create.

API path: `/v1/machines/{id}/files/upload-url`

#### Usage

| Field | Description |
| --- | --- |
| `allocatedDiskGiB` | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | No longer computed: always 0. |
| `images` | Deprecated: `snapshots` (same value). |
| `limits` | Your limits. |
| `logicalBytes` | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | Your sandboxes, in any state. |
| `org` | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | Your snapshots. |
| `storage` | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

Operations: load.

API path: `/v1/usage`

#### UsageMachine

| Field | Description |
| --- | --- |
| `computeUSD` | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | Their GPU type; absent without one. |
| `gpuUSD` | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | The sandbox's GPUs; absent without one. |
| `id` |  |
| `memGiBSeconds` | Memory GiB times running seconds. |
| `metadata` | The sandbox's metadata; `{}` without any. |
| `name` | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | vCPUs times running seconds. |

Operations: list.

API path: `/v1/usage/machines`

#### Webhook

| Field | Description |
| --- | --- |
| `createdAt` |  |
| `description` |  |
| `disabledReason` | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` |  |
| `events` |  |
| `failingSince` | The first failed attempt since the last success. |
| `id` |  |
| `orgId` |  |
| `secret` | The signing secret (`whsec_` + base64 key), only in the responses of create and rotate. |
| `updatedAt` |  |
| `url` |  |

Operations: list, load, create, update, remove.

API path: `/v1/orgs/{id}/webhooks`



## Entities


### ActivityLease

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

Create an instance: `const activity_lease = client.activity_lease(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `expiresAt` | `[]const u8` |  |
| `id` | `[]const u8` |  |
| `machineId` | `[]const u8` |  |
| `ttlSeconds` | `i64` | 30-3600 seconds; 0 or absent uses 300. |


### App

The preparation status of the app a sandbox runs (null when it runs none).

Create an instance: `const app = client.app(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Example: Load

```zig
switch (client.app(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |app| std.debug.print("{s}\n", .{h.stringify(app.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### AppTemplate

A released app template the workspace can give a sandbox's app.

Create an instance: `const app_template = client.app_template(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `authorGithub` | `[]const u8` |  |
| `authors` | `Value (array)` |  |
| `availableGpu` | `[]const u8` |  |
| `extras` | `Value (array)` |  |
| `gpus` | `Value (array)` |  |
| `id` | `[]const u8` |  |
| `installCount` | `i64` |  |
| `installScope` | `[]const u8` |  |
| `kind` | `[]const u8` |  |
| `recipeUrl` | `[]const u8` |  |
| `title` | `[]const u8` |  |

#### Example: List

```zig
switch (client.app_template(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |app_template_list| {
        for (app_template_list) |app_template| {
            std.debug.print("{s}\n", .{h.stringify(app_template.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### Delivery

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

Create an instance: `const delivery = client.delivery(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `attemptLog` | `Value (array)` |  |
| `attempts` | `i64` |  |
| `createdAt` | `[]const u8` |  |
| `eventId` | `[]const u8` |  |
| `eventType` | `[]const u8` |  |
| `id` | `[]const u8` |  |
| `lastAttemptAt` | `[]const u8` |  |
| `lastError` | `[]const u8` |  |
| `lastStatus` | `i64` |  |
| `nextAttemptAt` | `[]const u8` | Pending only. |
| `payload` | `Value (object)` | The body of every webhook request. |
| `retryable` | `bool` | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` | `[]const u8` |  |

#### Example: List

```zig
switch (client.delivery(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }, .{ "webhook_id", h.vstr("example") }}), h.vnull())) {
    .ok => |delivery_list| {
        for (delivery_list) |delivery| {
            std.debug.print("{s}\n", .{h.stringify(delivery.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### ExecHistoryEntry

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

Create an instance: `const exec_history_entry = client.exec_history_entry(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `command` | `[]const u8` | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | `[]const u8` | The request's `cwd` (absent: HOME). |
| `durationMs` | `i64` |  |
| `endedAt` | `[]const u8` |  |
| `exitCode` | `i64` | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | `[]const u8` | Command ID (`ex_…`). |
| `machineId` | `[]const u8` |  |
| `outputTruncated` | `bool` | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | `[]const u8` | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` | `[]const u8` |  |
| `status` | `[]const u8` | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | `[]const u8` | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | `i64` | Size of the stored stderr. |
| `stdout` | `[]const u8` | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | `i64` | Size of the stored stdout. |
| `streamed` | `bool` | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` | `bool` |  |
| `truncated` | `bool` | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | `i64` | The account that ran it. |

#### Example: Load

```zig
switch (client.exec_history_entry(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("exec_history_entry_id") }, .{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |exec_history_entry| std.debug.print("{s}\n", .{h.stringify(exec_history_entry.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.exec_history_entry(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |exec_history_entry_list| {
        for (exec_history_entry_list) |exec_history_entry| {
            std.debug.print("{s}\n", .{h.stringify(exec_history_entry.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### Export

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

Create an instance: `const export_ = client.export_(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `bytes` | `i64` | The archive's size, once ready. |
| `createdAt` | `[]const u8` |  |
| `error` | `[]const u8` |  |
| `expiresAt` | `[]const u8` | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | `[]const u8` | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `[]const u8` | `exp_...` |
| `machineId` | `[]const u8` |  |
| `name` | `[]const u8` | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` | `[]const u8` |  |
| `readyAt` | `[]const u8` |  |
| `requestedBy` | `i64` |  |
| `savedAt` | `[]const u8` | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | `[]const u8` | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` | `[]const u8` |  |
| `status` | `[]const u8` | `ready`: download it. |

#### Example: Load

```zig
switch (client.export_(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("export_id") }}), h.vnull())) {
    .ok => |export_| std.debug.print("{s}\n", .{h.stringify(export_.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.export_(h.vnull()).create(h.jo(&.{
    .{ "org_id", h.vstr("example_org_id") }, // []const u8
}), h.vnull())) {
    .ok => |export_| std.debug.print("{s}\n", .{h.stringify(export_.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

#### Files

`Export` keeps file content beside its record, in its binary slot `download`.
The bytes never enter `asEntity().data(null)`; the slot's handle,
`export.binary("download")`, reads and writes them.

Read the slot:

```zig
const export = client.export_(h.vnull());
_ = export.asEntity().matchv(h.jo(&.{.{ "id", h.vstr("export_id") }}));

const content = switch (export.binary("download").bytes(h.vnull(), .{})) {
    .ok => |b| b,
    .err => |e| std.debug.panic("{s}", .{e.msg}),
};
std.debug.print("{d} bytes\n", .{content.len});
```

[REFERENCE.md](REFERENCE.md) lists every method of the handle.


### ExportSource

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

Create an instance: `const export_source = client.export_source(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `dataSizeBytes` | `i64` | The size of its `/data` disk. |
| `export` | `Value (object)` | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | `bool` | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` | `[]const u8` |  |
| `kind` | `[]const u8` |  |
| `name` | `[]const u8` |  |

#### Example: List

```zig
switch (client.export_source(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |export_source_list| {
        for (export_source_list) |export_source| {
            std.debug.print("{s}\n", .{h.stringify(export_source.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### FeedbackReport

A feedback report, filed with the account's support ticket.

Create an instance: `const feedback_report = client.feedback_report(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `area` | `[]const u8` |  |
| `client_version` | `[]const u8` |  |
| `command` | `[]const u8` |  |
| `component` | `[]const u8` |  |
| `detail` | `[]const u8` |  |
| `doc_ref` | `[]const u8` |  |
| `error` | `[]const u8` |  |
| `expected` | `[]const u8` |  |
| `id` | `[]const u8` |  |
| `os` | `[]const u8` |  |
| `sandbox` | `[]const u8` |  |
| `severity` | `[]const u8` |  |
| `status` | `[]const u8` |  |
| `ticket` | `Value (object)` |  |
| `title` | `[]const u8` |  |
| `type` | `[]const u8` |  |
| `workaround` | `[]const u8` |  |

#### Example: Create

```zig
switch (client.feedback_report(h.vnull()).create(h.jo(&.{
    .{ "component", h.vstr("example_component") }, // []const u8
    .{ "detail", h.vstr("example_detail") }, // []const u8
    .{ "title", h.vstr("example_title") }, // []const u8
    .{ "type", h.vstr("example_type") }, // []const u8
}), h.vnull())) {
    .ok => |feedback_report| std.debug.print("{s}\n", .{h.stringify(feedback_report.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### File

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

Create an instance: `const file = client.file(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `binary` | `bool` | The file is not UTF-8 text; content is empty. |
| `content` | `[]const u8` | A text file's content (UTF-8). |
| `created` | `bool` | The file is new (201); false when it replaced one (200). |
| `entries` | `Value (array)` | A directory's entries, directories first, then by name. |
| `modTime` | `[]const u8` |  |
| `mode` | `[]const u8` | As ls -l, for example drwxr-xr-x. |
| `name` | `[]const u8` |  |
| `path` | `[]const u8` | The path read, with symbolic links resolved. |
| `sha256` | `[]const u8` | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | `i64` | Bytes; 0 for a directory. |
| `target` | `[]const u8` | A symbolic link's target, as stored. |
| `truncated` | `bool` | The directory has more entries, or the file more bytes, than returned. |
| `type` | `[]const u8` |  |

#### Example: Load

```zig
switch (client.file(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |file| std.debug.print("{s}\n", .{h.stringify(file.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.file(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |file_list| {
        for (file_list) |file| {
            std.debug.print("{s}\n", .{h.stringify(file.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### GithubJob

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

Create an instance: `const github_job = client.github_job(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `actor` | `[]const u8` | The GitHub login that triggered its run; left out for a job recorded before it was. |
| `branch` | `[]const u8` | Its run's head branch; left out for a job recorded before it was. |
| `commit` | `[]const u8` | Its run's head commit SHA; left out for a job recorded before it was. |
| `completedAt` | `[]const u8` |  |
| `completionSource` | `[]const u8` | How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox… |
| `conclusion` | `[]const u8` | GitHub's conclusion once completed: success, failure, cancelled... |
| `createdAt` | `[]const u8` | When GitHub queued it. |
| `id` | `i64` | The GitHub workflow job ID. |
| `job` | `[]const u8` |  |
| `labels` | `Value (array)` | The job's runs-on labels. |
| `machineId` | `[]const u8` | The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box. |
| `ranOn` | `[]const u8` | The runner GitHub ran the job on. |
| `readyAt` | `[]const u8` | When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt). |
| `reason` | `[]const u8` | Why the job waits, was refused or failed. |
| `repo` | `[]const u8` | owner/name |
| `size` | `[]const u8` | The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them. |
| `snapshot` | `[]const u8` | The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g. |
| `startedAt` | `[]const u8` | When a runner took it; the wait is from createdAt. |
| `state` | `[]const u8` |  |
| `wait` | `[]const u8` | What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it… |
| `workflow` | `[]const u8` |  |

#### Example: Load

```zig
switch (client.github_job(h.vnull()).load(h.jo(&.{.{ "id", h.vnum(1) }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |github_job| std.debug.print("{s}\n", .{h.stringify(github_job.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.github_job(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |github_job_list| {
        for (github_job_list) |github_job| {
            std.debug.print("{s}\n", .{h.stringify(github_job.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### GithubJobStat

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

Create an instance: `const github_job_stat = client.github_job_stat(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `buckets` | `Value (array)` | With step: every step from from, oldest first. |
| `bySize` | `Value (array)` | Each size with jobs, small to large. |
| `days` | `i64` | How many days, today included. |
| `jobs` | `i64` | Jobs queued. |
| `passed` | `i64` | Of those, jobs with conclusion `success`. |
| `perDay` | `Value (array)` | Every day, oldest first. |
| `ran` | `i64` | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | `Value (object)` | Seconds from a runner taking the job to its end. |
| `step` | `i64` | The step asked for, in seconds. |
| `wait` | `Value (object)` | Seconds from queued to a runner taking the job. |

#### Example: Load

```zig
switch (client.github_job_stat(h.vnull()).load(h.jo(&.{.{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |github_job_stat| std.debug.print("{s}\n", .{h.stringify(github_job_stat.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### GpuQueue

A request waiting in the queue for a GPU sandbox; remove cancels it.

Create an instance: `const gpu_queue = client.gpu_queue(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cancelling` | `bool` | As in `MachineQueue`. |
| `enqueuedAt` | `[]const u8` |  |
| `expiresAt` | `[]const u8` |  |
| `gpuType` | `[]const u8` |  |
| `gpus` | `i64` |  |
| `id` | `[]const u8` |  |
| `kind` | `[]const u8` | As in `MachineQueue`. |
| `machineId` | `[]const u8` |  |
| `machineName` | `[]const u8` | The sandbox's name; absent once it is deleted. |
| `orgId` | `[]const u8` |  |
| `position` | `i64` | As in `MachineQueue`; absent unless queued. |
| `reason` | `[]const u8` | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | `[]const u8` | When the entry ended; absent while live. |
| `state` | `[]const u8` | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

#### Example: List

```zig
switch (client.gpu_queue(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |gpu_queue_list| {
        for (gpu_queue_list) |gpu_queue| {
            std.debug.print("{s}\n", .{h.stringify(gpu_queue.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### Identity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

Create an instance: `const identity = client.identity(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `audience` | `[]const u8` | The tokens' aud claim. |
| `claimMetadata` | `Value (array)` | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` | `[]const u8` |  |
| `header` | `[]const u8` | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | `Value (array)` | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` | `[]const u8` |  |
| `name` | `[]const u8` | A machine identity's name, unique within an org. |
| `orgId` | `[]const u8` |  |
| `updatedAt` | `[]const u8` |  |
| `version` | `i64` |  |

#### Example: List

```zig
switch (client.identity(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |identity_list| {
        for (identity_list) |identity| {
            std.debug.print("{s}\n", .{h.stringify(identity.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### Invite

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

Create an instance: `const invite = client.invite(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `[]const u8` |  |
| `createdBy` | `i64` |  |
| `email` | `[]const u8` | Where the invite was emailed, lowercased. |
| `expiresAt` | `[]const u8` |  |
| `id` | `[]const u8` |  |
| `orgId` | `[]const u8` |  |
| `redeemedAt` | `[]const u8` |  |
| `redeemedBy` | `i64` |  |
| `revokedAt` | `[]const u8` |  |
| `role` | `[]const u8` | The role the invitee joins with (default member). |

#### Example: List

```zig
switch (client.invite(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |invite_list| {
        for (invite_list) |invite| {
            std.debug.print("{s}\n", .{h.stringify(invite.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.invite(h.vnull()).create(h.jo(&.{
    .{ "org_id", h.vstr("example_org_id") }, // []const u8
    .{ "email", h.vstr("example_email") }, // []const u8
}), h.vnull())) {
    .ok => |invite| std.debug.print("{s}\n", .{h.stringify(invite.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### InviteCode

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

Create an instance: `const invite_code = client.invite_code(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `code` | `[]const u8` | The code to hand out. |
| `createdAt` | `[]const u8` |  |
| `maxUses` | `i64` | How many people the workspace's codes let in together. |
| `redeemers` | `Value (array)` | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `[]const u8` | `used`: nobody else can join with it. |
| `useCount` | `i64` | How many people joined with any of the workspace's codes. |

#### Example: Load

```zig
switch (client.invite_code(h.vnull()).load(h.jo(&.{.{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |invite_code| std.debug.print("{s}\n", .{h.stringify(invite_code.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### MacQueue

A request waiting for a Mac sandbox; remove cancels it.

Create an instance: `const mac_queue = client.mac_queue(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `[]const u8` |  |


### Machine

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

Create an instance: `const machine = client.machine(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `abuseLock` | `Value (object)` | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | `bool` | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | `Value (array)` | Optional services to start for the selected app template. |
| `appTemplateId` | `[]const u8` | A released app template from the Dashboard catalog. |
| `apply` | `[]const u8` | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | `Value` | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | `i64` | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | `Value` | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | `[]const u8` | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `bool` | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | `Value (object)` | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `[]const u8` | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | `Value` | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` | `[]const u8` |  |
| `createdByApp` | `Value (object)` | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | `i64` | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | `Value` | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | `[]const u8` | Default: running. |
| `directSecrets` | `Value (array)` | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | `bool` | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | `Value (object)` | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | `Value (array)` | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | `Value (array)` | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` | `Value` |  |
| `failFast` | `bool` | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | `bool` | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `[]const u8` | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | `bool` | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | `[]const u8` | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | `i64` | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | `[]const u8` | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` | `[]const u8` |  |
| `identities` | `Value (array)` | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | `Value` | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | `[]const u8` | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` | `Value (object)` |  |
| `lastOom` | `Value (object)` | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | `Value` | The Mac lease a macOS sandbox runs under. |
| `machine` | `Value` | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `[]const u8` |  |
| `maxRunMinutes` | `i64` | Maximum continuous runtime in minutes. |
| `memMiB` | `i64` | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | `Value (object)` | String labels. |
| `model` | `[]const u8` | Ignored: every Mac is the same. |
| `name` | `[]const u8` | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | `Value (object)` | The sandbox's outbound network policy. |
| `oomKills` | `i64` | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | `Value` | The active operation, if any. |
| `orgId` | `[]const u8` | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | `i64` | Storage (`/data`) size in GiB. |
| `phase` | `[]const u8` | Free text progress, e.g. |
| `pool` | `[]const u8` | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | `Value (object)` | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | `[]const u8` | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | `i64` | Increases with each accepted change. |
| `rootDiskGiB` | `i64` | System files size in GiB. |
| `runStartedAt` | `Value` | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` | `Value (object)` |  |
| `scheduledAt` | `[]const u8` | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | `Value` | Proxy Secrets from this org. |
| `snapshot` | `Value (object)` |  |
| `snapshotId` | `[]const u8` | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | `Value (object)` | A sandbox's size. |
| `state` | `[]const u8` | `succeeded` and `failed` are terminal. |
| `storage` | `Value (object)` | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | `bool` | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` | `Value (object)` |  |
| `templateId` | `[]const u8` | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | `[]const u8` | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | `[]const u8` | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Value` | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `[]const u8` |  |
| `updatedAt` | `[]const u8` |  |
| `vault` | `bool` | Whether legacy Vault delivery is enabled. |
| `vcpus` | `i64` | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

#### Example: Load

```zig
switch (client.machine(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |machine| std.debug.print("{s}\n", .{h.stringify(machine.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.machine(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |machine_list| {
        for (machine_list) |machine| {
            std.debug.print("{s}\n", .{h.stringify(machine.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.machine(h.vnull()).create(h.jo(&.{
}), h.vnull())) {
    .ok => |machine| std.debug.print("{s}\n", .{h.stringify(machine.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### MachineIdentity

Which of the workspace's machine identities a sandbox uses.

Create an instance: `const machine_identity = client.machine_identity(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `identities` | `Value (array)` |  |
| `items` | `Value (array)` |  |
| `state` | `[]const u8` | none: no selection. |

#### Example: Load

```zig
switch (client.machine_identity(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |machine_identity| std.debug.print("{s}\n", .{h.stringify(machine_identity.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### MachineLog

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

Create an instance: `const machine_log = client.machine_log(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `console` | `[]const u8` | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `bool` | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | `bool` | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | `[]const u8` | Why there is no console output, e.g. |
| `cursor` | `i64` | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` | `[]const u8` |  |
| `operations` | `Value (array)` | The last 20 operations, oldest first. |
| `state` | `[]const u8` | The sandbox's state, as on Machine. |

#### Example: Load

```zig
switch (client.machine_log(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |machine_log| std.debug.print("{s}\n", .{h.stringify(machine_log.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### MachineMetric

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

Create an instance: `const machine_metric = client.machine_metric(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cpuCount` | `i64` | vCPUs. |
| `cpuUsedPct` | `f64` | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | `f64` | Storage reads, bytes per second over 90 s. |
| `diskTotal` | `i64` | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `i64` | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | `f64` | Storage writes, bytes per second over 90 s. |
| `gpuCount` | `i64` | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | `i64` | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | `i64` | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | `f64` | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | `i64` | Memory size. |
| `memUsed` | `i64` | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | `f64` | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | `f64` | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` | `[]const u8` |  |

#### Example: List

```zig
switch (client.machine_metric(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |machine_metric_list| {
        for (machine_metric_list) |machine_metric| {
            std.debug.print("{s}\n", .{h.stringify(machine_metric.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### MachineSecret

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

Create an instance: `const machine_secret = client.machine_secret(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `directSecrets` | `Value (array)` | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | `Value (array)` | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | `Value (object)` | Managed environment and public CA installation. |
| `items` | `Value (array)` | Effective selected Secrets, including proxy all. |
| `proxy` | `Value (object)` | Last node acknowledgement, not continuous health. |
| `secrets` | `Value` | Proxy selection only. |
| `usage` | `Value (array)` | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | `i64` | Version of this sandbox's selection configuration. |

#### Example: Load

```zig
switch (client.machine_secret(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |machine_secret| std.debug.print("{s}\n", .{h.stringify(machine_secret.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.machine_secret(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "directSecrets", h.olist() }, // Value (array)
    .{ "envSecrets", h.olist() }, // Value (array)
    .{ "items", h.olist() }, // Value (array)
    .{ "secrets", h.vstr("example_secrets") }, // Value
    .{ "version", h.vnum(1) }, // i64
}), h.vnull())) {
    .ok => |machine_secret| std.debug.print("{s}\n", .{h.stringify(machine_secret.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### MachineVault

What the Vault writes into a sandbox; update writes the current items into it now.

Create an instance: `const machine_vault = client.machine_vault(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `applied` | `Value` | The last write into the machine; null: none yet. |
| `at` | `[]const u8` |  |
| `enabled` | `bool` | The machine takes the Vault. |
| `env` | `Value (array)` | The variables exported. |
| `error` | `[]const u8` | Why the write failed, when it did. |
| `files` | `Value (array)` | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | `Value (array)` | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | `Value (array)` | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | `Value (array)` | Files of an earlier write removed because they no longer apply. |

#### Example: Load

```zig
switch (client.machine_vault(h.vnull()).load(h.jo(&.{.{ "machine_id", h.vstr("machine_id") }}), h.vnull())) {
    .ok => |machine_vault| std.debug.print("{s}\n", .{h.stringify(machine_vault.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### Me

The account the key belongs to, with the sandbox sizes it gets.

Create an instance: `const me = client.me(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `activated` | `bool` | This account passed the invite gate (admins always have). |
| `admin` | `bool` | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | `[]const u8` | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | `Value (array)` | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | `bool` | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` | `[]const u8` |  |
| `billingEnabled` | `bool` | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | `[]const u8` | Browser sessions only. |
| `directSecretRefs` | `bool` | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | `bool` | An administrator disabled the account. |
| `diskResize` | `[]const u8` | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | `[]const u8` | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | `bool` | This server emails workspace invites (server.json `email`). |
| `exportOnly` | `bool` | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | `i64` | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | `Value (array)` | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | `bool` | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | `[]const u8` | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | `[]const u8` | GitHub login at last sign-in (display only). |
| `macQueue` | `bool` | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | `bool` | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | `bool` | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | `bool` | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` | `[]const u8` |  |
| `networkPolicy` | `bool` | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | `bool` | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | `Value` | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | `[]const u8` | Set for a workspace API key: its workspace. |
| `paidActivation` | `bool` | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | `Value (array)` | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | `bool` | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | `[]const u8` | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | `i64` | Instabox user ID. |
| `waitlist` | `Value (object)` | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | `bool` | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | `Value (array)` | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

#### Example: Load

```zig
switch (client.me(h.vnull()).load(h.vnull(), h.vnull())) {
    .ok => |me| std.debug.print("{s}\n", .{h.stringify(me.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### Member

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

Create an instance: `const member = client.member(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `[]const u8` | When they joined. |
| `email` | `[]const u8` | Verified email, when available. |
| `id` | `[]const u8` |  |
| `login` | `[]const u8` |  |
| `role` | `[]const u8` |  |
| `userId` | `i64` |  |

#### Example: List

```zig
switch (client.member(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |member_list| {
        for (member_list) |member| {
            std.debug.print("{s}\n", .{h.stringify(member.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### OomClaim

The newest out-of-memory kill of a background job's processes in a sandbox.

Create an instance: `const oom_claim = client.oom_claim(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `anonRssBytes` | `i64` | The anonymous part of rssBytes. |
| `at` | `[]const u8` | When it was killed (to about a second). |
| `bootId` | `[]const u8` | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | `bool` | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` | `i64` |  |
| `process` | `[]const u8` | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | `i64` | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | `i64` | The killed process's user ID, when the kernel logged it. |

#### Example: Create

```zig
switch (client.oom_claim(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "bootId", h.vstr("example_bootId") }, // []const u8
    .{ "cgroup", h.vbool(true) }, // bool
}), h.vnull())) {
    .ok => |oom_claim| std.debug.print("{s}\n", .{h.stringify(oom_claim.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Operation

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

Create an instance: `const operation = client.operation(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `[]const u8` |  |
| `error` | `Value` |  |
| `forkInherited` | `bool` | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `[]const u8` | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` | `[]const u8` |  |
| `machine` | `Value` | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `[]const u8` |  |
| `phase` | `[]const u8` | Free text progress, e.g. |
| `scheduledAt` | `[]const u8` | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `[]const u8` | `succeeded` and `failed` are terminal. |
| `trigger` | `[]const u8` | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Value` | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `[]const u8` |  |
| `updatedAt` | `[]const u8` |  |

#### Example: Load

```zig
switch (client.operation(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("operation_id") }}), h.vnull())) {
    .ok => |operation| std.debug.print("{s}\n", .{h.stringify(operation.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### Org

A workspace (an org) you belong to, with its limits and this month's usage.

Create an instance: `const org = client.org(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `allowedSpecs` | `Value (array)` | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | `Value (object)` | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | `[]const u8` | Set while a workspace has no card on file. |
| `createdAt` | `[]const u8` |  |
| `disabledAt` | `[]const u8` | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` | `[]const u8` |  |
| `kind` | `[]const u8` | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` | `Value (object)` |  |
| `name` | `[]const u8` |  |
| `personal` | `bool` | `kind` is `personal`. |
| `purgeAt` | `[]const u8` | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | `[]const u8` | Your role in the org. |
| `tier` | `[]const u8` |  |
| `usage` | `Value (object)` | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

#### Example: Load

```zig
switch (client.org(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |org| std.debug.print("{s}\n", .{h.stringify(org.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.org(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |org_list| {
        for (org_list) |org| {
            std.debug.print("{s}\n", .{h.stringify(org.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### Port

An HTTP port of a sandbox given an HTTPS URL, public or private.

Create an instance: `const port = client.port(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `access` | `[]const u8` | `public`: anyone with the URL. |
| `address` | `[]const u8` | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` | `[]const u8` |  |
| `expiresAt` | `Value` | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | `[]const u8` | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` | `[]const u8` |  |
| `name` | `[]const u8` | Omitted: the current name, or "Port N" for a new port. |
| `port` | `i64` | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `[]const u8` | `http`: an HTTPS URL. |
| `rotateToken` | `bool` | With a private port: a new token, returned in the response; connections that used the old one close. |
| `token` | `[]const u8` | A private port's token (`ibp_...`), only in the publish response that created or rotated it. |
| `tokenUrl` | `[]const u8` | `url` with `?_token=<token>`: the link to share. |
| `url` | `[]const u8` | `https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`. |

#### Example: List

```zig
switch (client.port(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |port_list| {
        for (port_list) |port| {
            std.debug.print("{s}\n", .{h.stringify(port.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.port(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "port", h.vnum(1) }, // i64
}), h.vnull())) {
    .ok => |port| std.debug.print("{s}\n", .{h.stringify(port.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Process

A process in a sandbox, live or as last seen.

Create an instance: `const process = client.process(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `command` | `[]const u8` | The full command line. |
| `cpuPercent` | `f64` |  |
| `elapsedSeconds` | `i64` |  |
| `memPercent` | `f64` |  |
| `pid` | `i64` |  |
| `ppid` | `i64` |  |
| `user` | `[]const u8` |  |

#### Example: List

```zig
switch (client.process(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |process_list| {
        for (process_list) |process| {
            std.debug.print("{s}\n", .{h.stringify(process.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### Secret

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

Create an instance: `const secret = client.secret(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `[]const u8` |  |
| `delivery` | `[]const u8` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `Value (array)` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | `[]const u8` | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | `[]const u8` | A unique environment variable name within an org. |
| `orgId` | `[]const u8` |  |
| `size` | `i64` | Raw value size in bytes. |
| `updatedAt` | `[]const u8` |  |
| `value` | `[]const u8` | UTF-8 text without NUL, at most 65536 bytes. |
| `version` | `i64` |  |

#### Example: List

```zig
switch (client.secret(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |secret_list| {
        for (secret_list) |secret| {
            std.debug.print("{s}\n", .{h.stringify(secret.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### SecretImport

A batch of workspace secrets created or replaced in one call.

Create an instance: `const secret_import = client.secret_import(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `delivery` | `[]const u8` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `Value (array)` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` | `Value (array)` |  |
| `values` | `Value (object)` | Names and values to replace atomically; omitted names stay unchanged. |

#### Example: Create

```zig
switch (client.secret_import(h.vnull()).create(h.jo(&.{
    .{ "org_id", h.vstr("example_org_id") }, // []const u8
    .{ "delivery", h.vstr("example_delivery") }, // []const u8
    .{ "values", h.omap() }, // Value (object)
}), h.vnull())) {
    .ok => |secret_import| std.debug.print("{s}\n", .{h.stringify(secret_import.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Snapshot

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

Create an instance: `const snapshot = client.snapshot(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `[]const u8` |  |
| `dataSizeBytes` | `i64` | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | `Value` | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` | `[]const u8` |  |
| `error` | `[]const u8` | Why a `failed` snapshot failed. |
| `exclusiveBytes` | `i64` | No longer computed; servers leave it out. |
| `forFork` | `bool` | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | `[]const u8` | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `[]const u8` | `sn_...` (`im_...` for older snapshots). |
| `name` | `[]const u8` | Unique among the org's live snapshots. |
| `orgId` | `[]const u8` | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | `[]const u8` | When the visibility became community or official. |
| `publisherLogin` | `[]const u8` | Who shared or published it. |
| `rootOnly` | `bool` | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | `i64` | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | `bool` | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` | `[]const u8` |  |
| `sourceSnapshotSeq` | `i64` | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `[]const u8` | `ready` can be used. |
| `template` | `Value (object)` |  |
| `visibility` | `[]const u8` | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

#### Example: Load

```zig
switch (client.snapshot(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("snapshot_id") }}), h.vnull())) {
    .ok => |snapshot| std.debug.print("{s}\n", .{h.stringify(snapshot.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.snapshot(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |snapshot_list| {
        for (snapshot_list) |snapshot| {
            std.debug.print("{s}\n", .{h.stringify(snapshot.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.snapshot(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "name", h.vstr("example_name") }, // []const u8
}), h.vnull())) {
    .ok => |snapshot| std.debug.print("{s}\n", .{h.stringify(snapshot.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### SshToken

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

Create an instance: `const ssh_token = client.ssh_token(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `background` | `bool` | True for a background token. |
| `backgroundActive` | `bool` | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `[]const u8` | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` | `[]const u8` |  |
| `expiresAt` | `[]const u8` | Absent: the token does not expire (`noExpiry`). |
| `host` | `[]const u8` | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | `[]const u8` | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | `[]const u8` | Connection ID (`cn_…`) of the token's grant. |
| `machineId` | `[]const u8` |  |
| `moshCommand` | `[]const u8` | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | `[]const u8` | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | `bool` | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` | `i64` |  |
| `revokedAt` | `[]const u8` |  |
| `token` | `[]const u8` | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | `i64` | Default 604800 (7 days), max 2592000 (30 days). |

#### Example: List

```zig
switch (client.ssh_token(h.vnull()).list(h.jo(&.{.{ "machine_id", h.vstr("example") }}), h.vnull())) {
    .ok => |ssh_token_list| {
        for (ssh_token_list) |ssh_token| {
            std.debug.print("{s}\n", .{h.stringify(ssh_token.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.ssh_token(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
}), h.vnull())) {
    .ok => |ssh_token| std.debug.print("{s}\n", .{h.stringify(ssh_token.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Template

A template a sandbox can be created from.

Create an instance: `const template = client.template(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `arch` | `[]const u8` |  |
| `capabilities` | `Value (array)` | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | `bool` | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | `bool` | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | `Value (object)` | A sandbox's size. |
| `description` | `[]const u8` |  |
| `digest` | `[]const u8` | sha256:<rootfs sha> |
| `gpu` | `bool` | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | `[]const u8` | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | `Value (array)` | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | `bool` | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` | `[]const u8` |  |
| `kernel` | `[]const u8` | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | `bool` | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | `Value` | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | `[]const u8` | The template's guest OS. |
| `ownSize` | `bool` | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | `[]const u8` | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | `bool` | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | `Value (array)` | The sizes `preboot` applies to. |
| `restricted` | `bool` | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | `Value (object)` | Software baked into the template, e.g. |
| `sizes` | `Value (array)` | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | `bool` | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` | `[]const u8` |  |

#### Example: List

```zig
switch (client.template(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |template_list| {
        for (template_list) |template| {
            std.debug.print("{s}\n", .{h.stringify(template.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### UploadUrl

A short-lived signed URL that uploads one file into a sandbox.

Create an instance: `const upload_url = client.upload_url(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `expiresAt` | `[]const u8` |  |
| `expiresInSeconds` | `i64` | Lifetime; default 900. |
| `maxBytes` | `i64` | The largest body the URL takes (5 GiB). |
| `method` | `[]const u8` |  |
| `mode` | `[]const u8` | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | `bool` | Create missing parent directories. |
| `path` | `[]const u8` | Absolute path of the file to write. |
| `url` | `[]const u8` | PUT the file's raw bytes here; it carries its own credential. |

#### Example: Create

```zig
switch (client.upload_url(h.vnull()).create(h.jo(&.{
    .{ "machine_id", h.vstr("example_machine_id") }, // []const u8
    .{ "path", h.vstr("example_path") }, // []const u8
}), h.vnull())) {
    .ok => |upload_url| std.debug.print("{s}\n", .{h.stringify(upload_url.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```


### Usage

The account's storage use, limits, this month's cost and credit balance.

Create an instance: `const usage = client.usage(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity, whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `allocatedDiskGiB` | `i64` | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | `Value` | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | `Value` | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | `i64` | No longer computed: always 0. |
| `images` | `i64` | Deprecated: `snapshots` (same value). |
| `limits` | `Value (object)` | Your limits. |
| `logicalBytes` | `i64` | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | `i64` | Your sandboxes, in any state. |
| `org` | `Value` | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | `i64` | Your snapshots. |
| `storage` | `Value` | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | `i64` | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

#### Example: Load

```zig
switch (client.usage(h.vnull()).load(h.vnull(), h.vnull())) {
    .ok => |usage| std.debug.print("{s}\n", .{h.stringify(usage.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```


### UsageMachine

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

Create an instance: `const usage_machine = client.usage_machine(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `computeUSD` | `f64` | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | `[]const u8` | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | `i64` | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | `f64` | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | `i64` | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | `f64` | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | `bool` | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | `i64` | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | `[]const u8` | Their GPU type; absent without one. |
| `gpuUSD` | `f64` | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | `i64` | The sandbox's GPUs; absent without one. |
| `id` | `[]const u8` |  |
| `memGiBSeconds` | `f64` | Memory GiB times running seconds. |
| `metadata` | `Value (object)` | The sandbox's metadata; `{}` without any. |
| `name` | `Value` | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | `i64` | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | `i64` | vCPUs times running seconds. |

#### Example: List

```zig
switch (client.usage_machine(h.vnull()).list(h.vnull(), h.vnull())) {
    .ok => |usage_machine_list| {
        for (usage_machine_list) |usage_machine| {
            std.debug.print("{s}\n", .{h.stringify(usage_machine.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```


### Webhook

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

Create an instance: `const webhook = client.webhook(h.vnull());`

#### Operations

| Method | Description |
| --- | --- |
| `list(reqmatch, ctrl)` | List entities, optionally matching the given criteria. |
| `load(reqmatch, ctrl)` | Load a single entity by match criteria. |
| `create(reqdata, ctrl)` | Create a new entity with the given data. |
| `update(reqdata, ctrl)` | Update an existing entity. |
| `remove(reqmatch, ctrl)` | Remove the matching entity. |

Each operation returns a result union — `switch` on it: `.ok` carries the
entity (for `list`, a slice of entities, one per record), whose record
`asEntity().data(null)` reads, and `.err => |e|` the branded error.

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `[]const u8` |  |
| `description` | `[]const u8` |  |
| `disabledReason` | `[]const u8` | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` | `bool` |  |
| `events` | `Value (array)` |  |
| `failingSince` | `[]const u8` | The first failed attempt since the last success. |
| `id` | `[]const u8` |  |
| `orgId` | `[]const u8` |  |
| `secret` | `[]const u8` | The signing secret (`whsec_` + base64 key), only in the responses of create and rotate. |
| `updatedAt` | `[]const u8` |  |
| `url` | `[]const u8` |  |

#### Example: Load

```zig
switch (client.webhook(h.vnull()).load(h.jo(&.{.{ "id", h.vstr("webhook_id") }, .{ "org_id", h.vstr("org_id") }}), h.vnull())) {
    .ok => |webhook| std.debug.print("{s}\n", .{h.stringify(webhook.asEntity().data(null))}),
    .err => |e| std.debug.print("load failed: {s}\n", .{e.msg}),
}
```

#### Example: List

```zig
switch (client.webhook(h.vnull()).list(h.jo(&.{.{ "org_id", h.vstr("example") }}), h.vnull())) {
    .ok => |webhook_list| {
        for (webhook_list) |webhook| {
            std.debug.print("{s}\n", .{h.stringify(webhook.asEntity().data(null))});
        }
    },
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}
```

#### Example: Create

```zig
switch (client.webhook(h.vnull()).create(h.jo(&.{
    .{ "org_id", h.vstr("example_org_id") }, // []const u8
    .{ "events", h.olist() }, // Value (array)
    .{ "url", h.vstr("example_url") }, // []const u8
}), h.vnull())) {
    .ok => |webhook| std.debug.print("{s}\n", .{h.stringify(webhook.asEntity().data(null))}),
    .err => |e| std.debug.print("create failed: {s}\n", .{e.msg}),
}
```

## Features

This SDK ships 9 optional features.
Each is **inactive until you switch it on**, so an SDK you have not
configured behaves exactly as if none of them existed, with no measurable overhead.

Activate a feature by name in the `feature` client option:

| Feature | What it does |
|---|---|
| [`debug`](#debug) | Debug capture |
| [`idempotency`](#idempotency) | Idempotency |
| [`metrics`](#metrics) | Metrics |
| [`paging`](#paging) | Paging |
| [`ratelimit`](#ratelimit) | Rate limiting |
| [`retry`](#retry) | Retry |
| [`secrets`](#secrets) | Secrets |
| [`test`](#test) | Test transport |
| [`timeout`](#timeout) | Timeout |

> **Order matters for `ratelimit`, `retry`, `secrets`, `timeout`.** These wrap the
> transport, so each one wraps whatever is already installed: the order you
> activate them in IS the nesting order. Activating them as an ordered list
> rather than a map is what fixes that order.

### debug

Debug capture.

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

Set `feature.debug.active` to enable it, then override any of the options above.

### idempotency

Idempotency.

| Option | Default |
|---|---|
| `active` | `false` |
| `header` | `'Idempotency-Key'` |
| `methods` | `['POST', 'PUT', 'PATCH', 'DELETE']` |
| `ops` | `['create', 'update', 'remove']` |

| Option | Type |
|---|---|
| `keygen` | function |

Set `feature.idempotency.active` to enable it, then override any of the options above.

### metrics

Metrics.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `now` | function |
| `sink` | function |

Set `feature.metrics.active` to enable it, then override any of the options above.

### paging

Paging.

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

Set `feature.paging.active` to enable it, then override any of the options above.

### ratelimit

Rate limiting.

| Option | Default |
|---|---|
| `active` | `false` |
| `rate` | `5` |

| Option | Type |
|---|---|
| `burst` | number |
| `now` | function |
| `sleep` | function |

Set `feature.ratelimit.active` to enable it, then override any of the options above.

`ratelimit` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### retry

Retry.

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

Set `feature.retry.active` to enable it, then override any of the options above.

`retry` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### secrets

Secrets.

| Option | Default |
|---|---|
| `active` | `false` |
| `cache` | `true` |
| `exchange` | `{active: false, clientid: '', clientsecret: '', grant: 'refresh_token', method: 'POST', path: 'auth/token', redirect: 'refuse', refresh: '', request: 'refresh_token', response: 'access_token', retries: 1, scope: '', statuses: [401], url: ''}` |
| `name` | `'apikey'` |
| `providers` | `[]` |

Set `feature.secrets.active` to enable it, then override any of the options above.

`secrets` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.

### test

Test transport.

| Option | Default |
|---|---|
| `active` | `false` |

| Option | Type |
|---|---|
| `binary` | map |
| `entity` | map |
| `net` | map |

Set `feature.test.active` to enable it, then override any of the options above.

### timeout

Timeout.

| Option | Default |
|---|---|
| `active` | `false` |
| `ms` | `30000` |

| Option | Type |
|---|---|
| `clearTimer` | function |
| `now` | function |
| `setTimer` | function |

Set `feature.timeout.active` to enable it, then override any of the options above.

`timeout` wraps the transport, so its position among the other
transport features decides what it sees. A feature activated later wraps one
activated earlier.


## Advanced

> The sections above cover everyday use. The material below explains the
> SDK's internals — useful when extending it with custom features, but not
> needed for normal use.

### The operation pipeline

Every entity operation follows a six-stage pipeline. Each stage fires a
feature hook before executing:

```
PrePoint → PreSpec → PreRequest → PreResponse → PreResult → PreDone
```

- **PrePoint**: Resolves which API endpoint to call based on the operation name and entity configuration.
- **PreSpec**: Builds the HTTP spec — URL, method, headers, body — from the resolved point and the caller's parameters.
- **PreRequest**: Sends the HTTP request. Features can intercept here to replace the transport.
- **PreResponse**: Parses the raw HTTP response.
- **PreResult**: Extracts the business data from the parsed response.
- **PreDone**: Final stage before returning to the caller. Entity state (match, data) is updated here.

If any stage errors, the pipeline short-circuits and the error surfaces
to the caller — see [Error handling](#error-handling) for how that looks
in this language.

### Features and hooks

Features are the extension mechanism. A feature is a `Feature` whose
`dispatch` function receives each pipeline stage's name and the context.

The SDK ships with built-in features:

- **DebugFeature**: Debug capture
- **IdempotencyFeature**: Idempotency
- **MetricsFeature**: Metrics
- **PagingFeature**: Paging
- **RatelimitFeature**: Rate limiting
- **RetryFeature**: Retry
- **SecretsFeature**: Secrets
- **TestFeature**: Test transport
- **TimeoutFeature**: Timeout

Features are initialized in order. Hooks fire in the order features
were added, so later features can override earlier ones.

### Data as `Value`

The Zig SDK uses a single dynamic `Value` type throughout rather than a
typed struct per entity. `Value` is the vendored voxgig struct port's
`JsonValue` (a JSON-shaped tagged union: `.string`, `.integer`,
`.float`, `.bool`, `.array`, `.object`, `.null`). This mirrors the
dynamic nature of the API and keeps the SDK flexible — no code generation is
needed when the API schema changes.

Build request maps with the `h.jo` / `h.ja` helpers and read fields back
with `h.getp` (or the typed `h.get_str` / `h.get_bool` / `h.to_int`
accessors); use `h.to_map` to safely coerce a value to a map.

### Module structure

```
zig/
├── root.zig                     -- Module root (re-exports the public surface)
├── build.zig                    -- Build + test wiring
├── core/                        -- Pipeline types, config, client (sdk.zig)
├── entity/                      -- Per-entity clients (one file each)
├── feature/                     -- Feature implementations
├── utility/                     -- Utilities + the vendored voxgig struct port
└── test/                        -- Test suites
```

The public API is re-exported from `root.zig`, so `@import("sdk")` reaches
the SDK client, `Value`, and the `h` (helpers) namespace directly. Import
entity or utility modules only when needed.

### Entity state

Entity instances are stateful. After a successful `list`, the entity
stores the returned data and match criteria internally.

```zig
const gpu_queue = client.gpu_queue(h.vnull());
switch (gpu_queue.list(h.vnull(), h.vnull())) {
    .ok => {},
    .err => |e| std.debug.print("list failed: {s}\n", .{e.msg}),
}

// gpu_queue.asEntity().data(null) now returns the gpu_queue data from the last list
// gpu_queue.asEntity().matchv(null) returns the last match criteria
```

Call `asEntity().makeEnt()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
