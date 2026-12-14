# Instabox C# SDK



The C# SDK for the Instabox API — an entity-oriented client following idiomatic C# conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.ActivityLease()` — each
carrying a small, uniform set of operations (`list`, `load`, `create`, `update`, `remove`) instead of raw URL
paths and query strings. You work with named resources and verbs, which
keeps the cognitive load low.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to NuGet. Install it from the GitHub
release tag (`csharp/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/instabox-sdk/tags)) or
from a source checkout — build the library and add a project reference:

```bash
cd csharp && dotnet build InstaboxSDK.csproj
```


### On Windows

The Makefile's `publish` recipe runs Unix shell commands: on Windows, run
it from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the InstaBox API SDK for C# to this project.
Install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. Its test client is `InstaboxSDK.TestSDK(null, null)`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```csharp
using InstaboxSdk;
using Voxgig.Struct;

var client = new InstaboxSDK(new Dictionary<string, object?>
{
    ["apikey"] = Environment.GetEnvironmentVariable("INSTABOX_APIKEY"),
});
```

### 2. Load an app

App is nested under machine, so provide the `machine_id`.
`Load()` returns the entity (as `object?`) and raises on error; an entity's
`Data()` reads its record.

```csharp
try
{
    var app = (IEntity)client.App().Load(new Dictionary<string, object?> { ["machine_id"] = "example_machine_id" })!;
    Console.WriteLine(StructUtils.Jsonify(app.Data()));
}
catch (Exception err)
{
    Console.WriteLine($"load failed: {err.Message}");
}
```

### 3. Update and remove

```csharp
// Update — supply the id in the match/data
client.ActivityLease().Update(new Dictionary<string, object?> { ["id"] = "example_id", ["machine_id"] = "example_machine_id", ["ttlSeconds"] = 1L });

// Remove
client.ActivityLease().Remove(new Dictionary<string, object?> { ["id"] = "example_id", ["machine_id"] = "example_machine_id" });
```


## Error handling

Entity operations throw on failure, so wrap them in `try` / `catch`:

```csharp
try
{
    var gpuQueueList = (List<object?>)client.GpuQueue().List(null)!;
    foreach (var gpuQueueItem in gpuQueueList)
    {
        Console.WriteLine(StructUtils.Jsonify(((IEntity)gpuQueueItem!).Data()));
    }
}
catch (Exception err)
{
    Console.WriteLine($"list failed: {err.Message}");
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

`Direct()` does **not** throw — it
returns the result dictionary. Branch on `ok`; on failure `status` holds the HTTP
status (for error responses) and `err` holds a transport error:

```csharp
var result = client.Direct(new Dictionary<string, object?>
{
    ["path"] = "/v1/machines/{id}/app",
    ["method"] = "GET",
    ["params"] = new Dictionary<string, object?> { ["id"] = "example_id" },
});

if (!Equals(result["ok"], true))
{
    result.TryGetValue("status", out var status);
    result.TryGetValue("err", out var err);
    Console.WriteLine($"request failed: {status} {err}");
}
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```csharp
var result = client.Direct(new Dictionary<string, object?>
{
    ["path"] = "/v1/machines/{id}/app",
    ["method"] = "GET",
    ["params"] = new Dictionary<string, object?> { ["id"] = "example" },
});

if (Equals(result["ok"], true))
{
    Console.WriteLine(result["status"]);  // 200
    Console.WriteLine(result["data"]);    // response body
}
else
{
    // A non-2xx response carries status + data (the error body); a
    // transport-level failure carries err instead. Only one is present, so
    // read both with TryGetValue rather than indexing a key that may be absent.
    result.TryGetValue("status", out var status);
    result.TryGetValue("err", out var err);
    Console.WriteLine($"{status} {err}");
}
```

### Prepare a request without sending it

```csharp
// Prepare() returns the fetch definition and raises on error.
var fetchdef = client.Prepare(new Dictionary<string, object?>
{
    ["path"] = "/v1/machines/{id}/app",
    ["method"] = "GET",
    ["params"] = new Dictionary<string, object?> { ["id"] = "example" },
});

Console.WriteLine(fetchdef["url"]);
Console.WriteLine(fetchdef["method"]);
Console.WriteLine(fetchdef["headers"]);
```

### Use test mode

Create a mock client for unit testing — no server required:

```csharp
var client = InstaboxSDK.TestSDK(null, null);

// List returns a list of entities, one per mock record; it raises on error.
var gpuQueueList = (List<object?>)client.GpuQueue().List(null)!;
foreach (var gpuQueueItem in gpuQueueList)
{
    Console.WriteLine(StructUtils.Jsonify(((IEntity)gpuQueueItem!).Data()));
}
```

### Use a custom fetch function

Replace the HTTP transport with your own delegate:

```csharp
Func<string, Dictionary<string, object?>, Dictionary<string, object?>> mockFetch =
    (url, init) => new Dictionary<string, object?>
    {
        ["status"] = 200,
        ["statusText"] = "OK",
        ["headers"] = new Dictionary<string, object?>(),
        ["json"] = (Func<object?>)(() => new Dictionary<string, object?> { ["id"] = "mock01" }),
    };

var client = new InstaboxSDK(new Dictionary<string, object?>
{
    ["base"] = "http://localhost:8080",
    ["system"] = new Dictionary<string, object?>
    {
        ["fetch"] = mockFetch,
    },
});
```

### Run live tests

Create a `.env.local` file at the project root:

```
INSTABOX_TEST_LIVE=TRUE
INSTABOX_APIKEY=<your-key>
```

Each entity's tests also read `INSTABOX_TEST_<ENTITY>_ENTID`, with the
entity's name in capitals: a JSON object of the ids of existing records, for
the tests that do not create their own.

Then run:

```bash
cd csharp && dotnet test
```


## Reference

### InstaboxSDK

```csharp
using InstaboxSdk;

var client = new InstaboxSDK(options);
```

Creates a new SDK client. `options` is a `Dictionary<string, object?>`.

| Option | Type | Description |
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
| `extend` | any | Feature instances to add to the client, beside those its options switch on. |
| `feature` | map | Settings per feature, keyed by feature name. Each feature lists its own options. |
| `utility` | map | Utilities to use in place of the client's own, keyed by utility name. |

### TestSDK

```csharp
var client = InstaboxSDK.TestSDK(testopts, sdkopts);
```

Creates a test-mode client with mock transport. Both arguments may be `null`.

### InstaboxSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `OptionsMap` | `() -> Dictionary` | Deep copy of current SDK options. |
| `GetUtility` | `() -> Utility` | Copy of the SDK utility object. |
| `Prepare` | `(fetchargs) -> Dictionary` | Build an HTTP request definition without sending. Raises on error. |
| `Direct` | `(fetchargs) -> Dictionary` | Build and send an HTTP request. Returns a result dictionary (branch on `ok`). |
| `ActivityLease` | `(entopts) -> InstaboxEntityBase` | Create an ActivityLease entity instance. |
| `App` | `(entopts) -> InstaboxEntityBase` | Create an App entity instance. |
| `AppTemplate` | `(entopts) -> InstaboxEntityBase` | Create an AppTemplate entity instance. |
| `Delivery` | `(entopts) -> InstaboxEntityBase` | Create a Delivery entity instance. |
| `ExecHistoryEntry` | `(entopts) -> InstaboxEntityBase` | Create an ExecHistoryEntry entity instance. |
| `Export` | `(entopts) -> InstaboxEntityBase` | Create an Export entity instance. |
| `ExportSource` | `(entopts) -> InstaboxEntityBase` | Create an ExportSource entity instance. |
| `FeedbackReport` | `(entopts) -> InstaboxEntityBase` | Create a FeedbackReport entity instance. |
| `File` | `(entopts) -> InstaboxEntityBase` | Create a File entity instance. |
| `GithubJob` | `(entopts) -> InstaboxEntityBase` | Create a GithubJob entity instance. |
| `GithubJobStat` | `(entopts) -> InstaboxEntityBase` | Create a GithubJobStat entity instance. |
| `GpuQueue` | `(entopts) -> InstaboxEntityBase` | Create a GpuQueue entity instance. |
| `Identity` | `(entopts) -> InstaboxEntityBase` | Create an Identity entity instance. |
| `Invite` | `(entopts) -> InstaboxEntityBase` | Create an Invite entity instance. |
| `InviteCode` | `(entopts) -> InstaboxEntityBase` | Create an InviteCode entity instance. |
| `MacQueue` | `(entopts) -> InstaboxEntityBase` | Create a MacQueue entity instance. |
| `Machine` | `(entopts) -> InstaboxEntityBase` | Create a Machine entity instance. |
| `MachineIdentity` | `(entopts) -> InstaboxEntityBase` | Create a MachineIdentity entity instance. |
| `MachineLog` | `(entopts) -> InstaboxEntityBase` | Create a MachineLog entity instance. |
| `MachineMetric` | `(entopts) -> InstaboxEntityBase` | Create a MachineMetric entity instance. |
| `MachineSecret` | `(entopts) -> InstaboxEntityBase` | Create a MachineSecret entity instance. |
| `MachineVault` | `(entopts) -> InstaboxEntityBase` | Create a MachineVault entity instance. |
| `Me` | `(entopts) -> InstaboxEntityBase` | Create a Me entity instance. |
| `Member` | `(entopts) -> InstaboxEntityBase` | Create a Member entity instance. |
| `OomClaim` | `(entopts) -> InstaboxEntityBase` | Create an OomClaim entity instance. |
| `Operation` | `(entopts) -> InstaboxEntityBase` | Create an Operation entity instance. |
| `Org` | `(entopts) -> InstaboxEntityBase` | Create an Org entity instance. |
| `Port` | `(entopts) -> InstaboxEntityBase` | Create a Port entity instance. |
| `Process` | `(entopts) -> InstaboxEntityBase` | Create a Process entity instance. |
| `Secret` | `(entopts) -> InstaboxEntityBase` | Create a Secret entity instance. |
| `SecretImport` | `(entopts) -> InstaboxEntityBase` | Create a SecretImport entity instance. |
| `Snapshot` | `(entopts) -> InstaboxEntityBase` | Create a Snapshot entity instance. |
| `SshToken` | `(entopts) -> InstaboxEntityBase` | Create a SshToken entity instance. |
| `Template` | `(entopts) -> InstaboxEntityBase` | Create a Template entity instance. |
| `UploadUrl` | `(entopts) -> InstaboxEntityBase` | Create an UploadUrl entity instance. |
| `Usage` | `(entopts) -> InstaboxEntityBase` | Create an Usage entity instance. |
| `UsageMachine` | `(entopts) -> InstaboxEntityBase` | Create an UsageMachine entity instance. |
| `Webhook` | `(entopts) -> InstaboxEntityBase` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

| Method | Signature | Description |
| --- | --- | --- |
| `Load` | `(reqmatch, ctrl) -> object?` | Load a single entity by match criteria, and return it. Raises on error. |
| `List` | `(reqmatch, ctrl) -> object?` | List entities matching the criteria, one per record. Raises on error. |
| `Create` | `(reqdata, ctrl) -> object?` | Create a new entity, and return it. Raises on error. |
| `Update` | `(reqdata, ctrl) -> object?` | Update an existing entity, and return it. Raises on error. |
| `Remove` | `(reqmatch, ctrl) -> object?` | Remove an entity, and return it marked as deleted. Raises on error. |
| `Data` | `(newdata) -> object?` | Get or set entity data. |
| `Match` | `(newmatch) -> object?` | Get or set entity match criteria. |
| `Make` | `() -> IEntity` | Create a new instance with the same options. |
| `GetName` | `() -> string` | Return the entity name. |

### Result shape

Entity operations return the entity, and `List` a list of entities, one per
record, as `object?`; an entity is an `IEntity`, whose `Data()` reads its
record. They raise on error, so wrap calls in `try`/`catch` to handle
failures.

The `Direct()` escape hatch never raises — it returns a result
`Dictionary<string, object?>` you branch on via `result["ok"]`:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `bool` | `true` if the HTTP status is 2xx. |
| `status` | `int` | HTTP status code. |
| `headers` | `Dictionary` | Response headers. |
| `data` | `object?` | Parsed JSON response body. |
| `text` | `string` | Response body as received, before parsing. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.
On error, `ok` is `false` and `err` contains the error value.

### Entities

#### ActivityLease

| Field | Description |
| --- | --- |
| `expiresAt` |  |
| `id` |  |
| `machineId` |  |
| `ttlSeconds` | 30-3600 seconds; 0 or absent uses 300. |

Operations: Update, Remove.

API path: `/v1/machines/{id}/activity-leases/{leaseID}`

#### App


Operations: Load.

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

Operations: List.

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

Operations: List.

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

Operations: List, Load.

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

Operations: Load, Create.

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

Operations: List.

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

Operations: Create.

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

Operations: List, Load, Update.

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

Operations: List, Load.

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

Operations: Load.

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

Operations: List, Remove.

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

Operations: List, Update, Remove.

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

Operations: List, Create, Remove.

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

Operations: Load.

API path: `/v1/orgs/{id}/invite-code`

#### MacQueue

| Field | Description |
| --- | --- |
| `id` |  |

Operations: Remove.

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

Operations: List, Load, Create, Update, Remove.

API path: `/v1/machines`

#### MachineIdentity

| Field | Description |
| --- | --- |
| `identities` |  |
| `items` |  |
| `state` | none: no selection. |

Operations: Load, Update.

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

Operations: Load.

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

Operations: List.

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

Operations: Load, Create, Update.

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

Operations: Load, Update.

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

Operations: Load.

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

Operations: List, Update, Remove.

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

Operations: Create.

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

Operations: Load.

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

Operations: List, Load, Update.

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

Operations: List, Create, Remove.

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

Operations: List.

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

Operations: List, Update, Remove.

API path: `/v1/orgs/{id}/secrets`

#### SecretImport

| Field | Description |
| --- | --- |
| `delivery` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` |  |
| `values` | Names and values to replace atomically; omitted names stay unchanged. |

Operations: Create.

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

Operations: List, Load, Create, Remove.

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

Operations: List, Create, Remove.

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

Operations: List.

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

Operations: Create.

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

Operations: Load.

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

Operations: List.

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

Operations: List, Load, Create, Update, Remove.

API path: `/v1/orgs/{id}/webhooks`



## Entities


### ActivityLease

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

Create an instance: `var activityLease = client.ActivityLease();`

#### Operations

| Method | Description |
| --- | --- |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `expiresAt` | `string` |  |
| `id` | `string` |  |
| `machineId` | `string` |  |
| `ttlSeconds` | `long` | 30-3600 seconds; 0 or absent uses 300. |


### App

The preparation status of the app a sandbox runs (null when it runs none).

Create an instance: `var app = client.App();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Example: Load

```csharp
var app = client.App().Load(new Dictionary<string, object?> { ["machine_id"] = "machine_id" });
```


### AppTemplate

A released app template the workspace can give a sandbox's app.

Create an instance: `var appTemplate = client.AppTemplate();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `authorGithub` | `string` |  |
| `authors` | `List<object?>` |  |
| `availableGpu` | `string` |  |
| `extras` | `List<object?>` |  |
| `gpus` | `List<object?>` |  |
| `id` | `string` |  |
| `installCount` | `long` |  |
| `installScope` | `string` |  |
| `kind` | `string` |  |
| `recipeUrl` | `string` |  |
| `title` | `string` |  |

#### Example: List

```csharp
var appTemplateList = client.AppTemplate().List(null);
```


### Delivery

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

Create an instance: `var delivery = client.Delivery();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `attemptLog` | `List<object?>` |  |
| `attempts` | `long` |  |
| `createdAt` | `string` |  |
| `eventId` | `string` |  |
| `eventType` | `string` |  |
| `id` | `string` |  |
| `lastAttemptAt` | `string` |  |
| `lastError` | `string` |  |
| `lastStatus` | `long` |  |
| `nextAttemptAt` | `string` | Pending only. |
| `payload` | `Dictionary<string, object?>` | The body of every webhook request. |
| `retryable` | `bool` | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` | `string` |  |

#### Example: List

```csharp
var deliveryList = client.Delivery().List(new Dictionary<string, object?> { ["org_id"] = "example", ["webhook_id"] = "example" });
```


### ExecHistoryEntry

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

Create an instance: `var execHistoryEntry = client.ExecHistoryEntry();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `command` | `string` | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | `string` | The request's `cwd` (absent: HOME). |
| `durationMs` | `long` |  |
| `endedAt` | `string` |  |
| `exitCode` | `long` | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | `string` | Command ID (`ex_…`). |
| `machineId` | `string` |  |
| `outputTruncated` | `bool` | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | `string` | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` | `string` |  |
| `status` | `string` | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | `string` | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | `long` | Size of the stored stderr. |
| `stdout` | `string` | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | `long` | Size of the stored stdout. |
| `streamed` | `bool` | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` | `bool` |  |
| `truncated` | `bool` | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | `long` | The account that ran it. |

#### Example: Load

```csharp
var execHistoryEntry = client.ExecHistoryEntry().Load(new Dictionary<string, object?> { ["id"] = "exec_history_entry_id", ["machine_id"] = "machine_id" });
```

#### Example: List

```csharp
var execHistoryEntryList = client.ExecHistoryEntry().List(new Dictionary<string, object?> { ["machine_id"] = "example" });
```


### Export

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

Create an instance: `var export = client.Export();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `bytes` | `long` | The archive's size, once ready. |
| `createdAt` | `string` |  |
| `error` | `string` |  |
| `expiresAt` | `string` | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | `string` | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `string` | `exp_...` |
| `machineId` | `string` |  |
| `name` | `string` | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` | `string` |  |
| `readyAt` | `string` |  |
| `requestedBy` | `long` |  |
| `savedAt` | `string` | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | `string` | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` | `string` |  |
| `status` | `string` | `ready`: download it. |

#### Example: Load

```csharp
var export = client.Export().Load(new Dictionary<string, object?> { ["id"] = "export_id" });
```

#### Example: Create

```csharp
var export = client.Export().Create(new Dictionary<string, object?>
{
    ["org_id"] = "example_org_id",  // string
});
```

#### Files

`Export` keeps file content beside its record, in its binary slot `download`.
The bytes never enter `Data()`; the slot's handle,
`export.Binary(ExportEntity.BinarySlot.Download)`, reads and writes them.

Read the slot:

```csharp
using InstaboxSdk;
using InstaboxSdk.Entity;

var export = (ExportEntity)client.Export();
export.Match(new Dictionary<string, object?> { ["id"] = "export_id" });

byte[] content = export.Binary(ExportEntity.BinarySlot.Download).Bytes();
```

[REFERENCE.md](REFERENCE.md) lists every method of the handle.


### ExportSource

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

Create an instance: `var exportSource = client.ExportSource();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `dataSizeBytes` | `long` | The size of its `/data` disk. |
| `export` | `Dictionary<string, object?>` | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | `bool` | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` | `string` |  |
| `kind` | `string` |  |
| `name` | `string` |  |

#### Example: List

```csharp
var exportSourceList = client.ExportSource().List(new Dictionary<string, object?> { ["org_id"] = "example" });
```


### FeedbackReport

A feedback report, filed with the account's support ticket.

Create an instance: `var feedbackReport = client.FeedbackReport();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `area` | `string` |  |
| `client_version` | `string` |  |
| `command` | `string` |  |
| `component` | `string` |  |
| `detail` | `string` |  |
| `doc_ref` | `string` |  |
| `error` | `string` |  |
| `expected` | `string` |  |
| `id` | `string` |  |
| `os` | `string` |  |
| `sandbox` | `string` |  |
| `severity` | `string` |  |
| `status` | `string` |  |
| `ticket` | `Dictionary<string, object?>` |  |
| `title` | `string` |  |
| `type` | `string` |  |
| `workaround` | `string` |  |

#### Example: Create

```csharp
var feedbackReport = client.FeedbackReport().Create(new Dictionary<string, object?>
{
    ["component"] = "example_component",  // string
    ["detail"] = "example_detail",  // string
    ["title"] = "example_title",  // string
    ["type"] = "example_type",  // string
});
```


### File

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

Create an instance: `var file = client.File();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `binary` | `bool` | The file is not UTF-8 text; content is empty. |
| `content` | `string` | A text file's content (UTF-8). |
| `created` | `bool` | The file is new (201); false when it replaced one (200). |
| `entries` | `List<object?>` | A directory's entries, directories first, then by name. |
| `modTime` | `string` |  |
| `mode` | `string` | As ls -l, for example drwxr-xr-x. |
| `name` | `string` |  |
| `path` | `string` | The path read, with symbolic links resolved. |
| `sha256` | `string` | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | `long` | Bytes; 0 for a directory. |
| `target` | `string` | A symbolic link's target, as stored. |
| `truncated` | `bool` | The directory has more entries, or the file more bytes, than returned. |
| `type` | `string` |  |

#### Example: Load

```csharp
var file = client.File().Load(new Dictionary<string, object?> { ["machine_id"] = "machine_id" });
```

#### Example: List

```csharp
var fileList = client.File().List(new Dictionary<string, object?> { ["machine_id"] = "example" });
```


### GithubJob

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

Create an instance: `var githubJob = client.GithubJob();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `actor` | `string` | The GitHub login that triggered its run; left out for a job recorded before it was. |
| `branch` | `string` | Its run's head branch; left out for a job recorded before it was. |
| `commit` | `string` | Its run's head commit SHA; left out for a job recorded before it was. |
| `completedAt` | `string` |  |
| `completionSource` | `string` | How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox… |
| `conclusion` | `string` | GitHub's conclusion once completed: success, failure, cancelled... |
| `createdAt` | `string` | When GitHub queued it. |
| `id` | `long` | The GitHub workflow job ID. |
| `job` | `string` |  |
| `labels` | `List<object?>` | The job's runs-on labels. |
| `machineId` | `string` | The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box. |
| `ranOn` | `string` | The runner GitHub ran the job on. |
| `readyAt` | `string` | When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt). |
| `reason` | `string` | Why the job waits, was refused or failed. |
| `repo` | `string` | owner/name |
| `size` | `string` | The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them. |
| `snapshot` | `string` | The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g. |
| `startedAt` | `string` | When a runner took it; the wait is from createdAt. |
| `state` | `string` |  |
| `wait` | `string` | What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it… |
| `workflow` | `string` |  |

#### Example: Load

```csharp
var githubJob = client.GithubJob().Load(new Dictionary<string, object?> { ["id"] = 1L, ["org_id"] = "org_id" });
```

#### Example: List

```csharp
var githubJobList = client.GithubJob().List(new Dictionary<string, object?> { ["org_id"] = "example" });
```


### GithubJobStat

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

Create an instance: `var githubJobStat = client.GithubJobStat();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `buckets` | `List<object?>` | With step: every step from from, oldest first. |
| `bySize` | `List<object?>` | Each size with jobs, small to large. |
| `days` | `long` | How many days, today included. |
| `jobs` | `long` | Jobs queued. |
| `passed` | `long` | Of those, jobs with conclusion `success`. |
| `perDay` | `List<object?>` | Every day, oldest first. |
| `ran` | `long` | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | `Dictionary<string, object?>` | Seconds from a runner taking the job to its end. |
| `step` | `long` | The step asked for, in seconds. |
| `wait` | `Dictionary<string, object?>` | Seconds from queued to a runner taking the job. |

#### Example: Load

```csharp
var githubJobStat = client.GithubJobStat().Load(new Dictionary<string, object?> { ["org_id"] = "org_id" });
```


### GpuQueue

A request waiting in the queue for a GPU sandbox; remove cancels it.

Create an instance: `var gpuQueue = client.GpuQueue();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cancelling` | `bool` | As in `MachineQueue`. |
| `enqueuedAt` | `string` |  |
| `expiresAt` | `string` |  |
| `gpuType` | `string` |  |
| `gpus` | `long` |  |
| `id` | `string` |  |
| `kind` | `string` | As in `MachineQueue`. |
| `machineId` | `string` |  |
| `machineName` | `string` | The sandbox's name; absent once it is deleted. |
| `orgId` | `string` |  |
| `position` | `long` | As in `MachineQueue`; absent unless queued. |
| `reason` | `string` | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | `string` | When the entry ended; absent while live. |
| `state` | `string` | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

#### Example: List

```csharp
var gpuQueueList = client.GpuQueue().List(null);
```


### Identity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

Create an instance: `var identity = client.Identity();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `audience` | `string` | The tokens' aud claim. |
| `claimMetadata` | `List<object?>` | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` | `string` |  |
| `header` | `string` | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | `List<object?>` | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` | `string` |  |
| `name` | `string` | A machine identity's name, unique within an org. |
| `orgId` | `string` |  |
| `updatedAt` | `string` |  |
| `version` | `long` |  |

#### Example: List

```csharp
var identityList = client.Identity().List(new Dictionary<string, object?> { ["org_id"] = "example" });
```


### Invite

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

Create an instance: `var invite = client.Invite();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` |  |
| `createdBy` | `long` |  |
| `email` | `string` | Where the invite was emailed, lowercased. |
| `expiresAt` | `string` |  |
| `id` | `string` |  |
| `orgId` | `string` |  |
| `redeemedAt` | `string` |  |
| `redeemedBy` | `long` |  |
| `revokedAt` | `string` |  |
| `role` | `string` | The role the invitee joins with (default member). |

#### Example: List

```csharp
var inviteList = client.Invite().List(new Dictionary<string, object?> { ["org_id"] = "example" });
```

#### Example: Create

```csharp
var invite = client.Invite().Create(new Dictionary<string, object?>
{
    ["org_id"] = "example_org_id",  // string
    ["email"] = "example_email",  // string
});
```


### InviteCode

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

Create an instance: `var inviteCode = client.InviteCode();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `code` | `string` | The code to hand out. |
| `createdAt` | `string` |  |
| `maxUses` | `long` | How many people the workspace's codes let in together. |
| `redeemers` | `List<object?>` | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `string` | `used`: nobody else can join with it. |
| `useCount` | `long` | How many people joined with any of the workspace's codes. |

#### Example: Load

```csharp
var inviteCode = client.InviteCode().Load(new Dictionary<string, object?> { ["org_id"] = "org_id" });
```


### MacQueue

A request waiting for a Mac sandbox; remove cancels it.

Create an instance: `var macQueue = client.MacQueue();`

#### Operations

| Method | Description |
| --- | --- |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `string` |  |


### Machine

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

Create an instance: `var machine = client.Machine();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `abuseLock` | `Dictionary<string, object?>` | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | `bool` | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | `List<object?>` | Optional services to start for the selected app template. |
| `appTemplateId` | `string` | A released app template from the Dashboard catalog. |
| `apply` | `string` | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | `object?` | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | `long` | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | `object?` | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | `string` | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `bool` | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | `Dictionary<string, object?>` | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `string` | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | `object?` | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` | `string` |  |
| `createdByApp` | `Dictionary<string, object?>` | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | `long` | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | `object?` | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | `string` | Default: running. |
| `directSecrets` | `List<object?>` | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | `bool` | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | `Dictionary<string, object?>` | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | `List<object?>` | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | `List<object?>` | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` | `object?` |  |
| `failFast` | `bool` | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | `bool` | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `string` | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | `bool` | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | `string` | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | `long` | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | `string` | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` | `string` |  |
| `identities` | `List<object?>` | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | `object?` | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | `string` | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` | `Dictionary<string, object?>` |  |
| `lastOom` | `Dictionary<string, object?>` | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | `object?` | The Mac lease a macOS sandbox runs under. |
| `machine` | `object?` | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `string` |  |
| `maxRunMinutes` | `long` | Maximum continuous runtime in minutes. |
| `memMiB` | `long` | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | `Dictionary<string, object?>` | String labels. |
| `model` | `string` | Ignored: every Mac is the same. |
| `name` | `string` | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | `Dictionary<string, object?>` | The sandbox's outbound network policy. |
| `oomKills` | `long` | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | `object?` | The active operation, if any. |
| `orgId` | `string` | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | `long` | Storage (`/data`) size in GiB. |
| `phase` | `string` | Free text progress, e.g. |
| `pool` | `string` | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | `Dictionary<string, object?>` | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | `string` | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | `long` | Increases with each accepted change. |
| `rootDiskGiB` | `long` | System files size in GiB. |
| `runStartedAt` | `object?` | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` | `Dictionary<string, object?>` |  |
| `scheduledAt` | `string` | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | `object?` | Proxy Secrets from this org. |
| `snapshot` | `Dictionary<string, object?>` |  |
| `snapshotId` | `string` | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | `Dictionary<string, object?>` | A sandbox's size. |
| `state` | `string` | `succeeded` and `failed` are terminal. |
| `storage` | `Dictionary<string, object?>` | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | `bool` | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` | `Dictionary<string, object?>` |  |
| `templateId` | `string` | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | `string` | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | `string` | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `object?` | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `string` |  |
| `updatedAt` | `string` |  |
| `vault` | `bool` | Whether legacy Vault delivery is enabled. |
| `vcpus` | `long` | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

#### Example: Load

```csharp
var machine = client.Machine().Load(new Dictionary<string, object?> { ["id"] = "machine_id" });
```

#### Example: List

```csharp
var machineList = client.Machine().List(null);
```

#### Example: Create

```csharp
var machine = client.Machine().Create(new Dictionary<string, object?>
{
});
```


### MachineIdentity

Which of the workspace's machine identities a sandbox uses.

Create an instance: `var machineIdentity = client.MachineIdentity();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `identities` | `List<object?>` |  |
| `items` | `List<object?>` |  |
| `state` | `string` | none: no selection. |

#### Example: Load

```csharp
var machineIdentity = client.MachineIdentity().Load(new Dictionary<string, object?> { ["machine_id"] = "machine_id" });
```


### MachineLog

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

Create an instance: `var machineLog = client.MachineLog();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `console` | `string` | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `bool` | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | `bool` | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | `string` | Why there is no console output, e.g. |
| `cursor` | `long` | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` | `string` |  |
| `operations` | `List<object?>` | The last 20 operations, oldest first. |
| `state` | `string` | The sandbox's state, as on Machine. |

#### Example: Load

```csharp
var machineLog = client.MachineLog().Load(new Dictionary<string, object?> { ["machine_id"] = "machine_id" });
```


### MachineMetric

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

Create an instance: `var machineMetric = client.MachineMetric();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cpuCount` | `long` | vCPUs. |
| `cpuUsedPct` | `double` | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | `double` | Storage reads, bytes per second over 90 s. |
| `diskTotal` | `long` | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `long` | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | `double` | Storage writes, bytes per second over 90 s. |
| `gpuCount` | `long` | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | `long` | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | `long` | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | `double` | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | `long` | Memory size. |
| `memUsed` | `long` | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | `double` | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | `double` | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` | `string` |  |

#### Example: List

```csharp
var machineMetricList = client.MachineMetric().List(new Dictionary<string, object?> { ["machine_id"] = "example" });
```


### MachineSecret

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

Create an instance: `var machineSecret = client.MachineSecret();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `directSecrets` | `List<object?>` | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | `List<object?>` | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | `Dictionary<string, object?>` | Managed environment and public CA installation. |
| `items` | `List<object?>` | Effective selected Secrets, including proxy all. |
| `proxy` | `Dictionary<string, object?>` | Last node acknowledgement, not continuous health. |
| `secrets` | `object?` | Proxy selection only. |
| `usage` | `List<object?>` | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | `long` | Version of this sandbox's selection configuration. |

#### Example: Load

```csharp
var machineSecret = client.MachineSecret().Load(new Dictionary<string, object?> { ["machine_id"] = "machine_id" });
```

#### Example: Create

```csharp
var machineSecret = client.MachineSecret().Create(new Dictionary<string, object?>
{
    ["machine_id"] = "example_machine_id",  // string
    ["directSecrets"] = new List<object?>(),  // List<object?>
    ["envSecrets"] = new List<object?>(),  // List<object?>
    ["items"] = new List<object?>(),  // List<object?>
    ["secrets"] = "example_secrets",  // object?
    ["version"] = 1L,  // long
});
```


### MachineVault

What the Vault writes into a sandbox; update writes the current items into it now.

Create an instance: `var machineVault = client.MachineVault();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `applied` | `object?` | The last write into the machine; null: none yet. |
| `at` | `string` |  |
| `enabled` | `bool` | The machine takes the Vault. |
| `env` | `List<object?>` | The variables exported. |
| `error` | `string` | Why the write failed, when it did. |
| `files` | `List<object?>` | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | `List<object?>` | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | `List<object?>` | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | `List<object?>` | Files of an earlier write removed because they no longer apply. |

#### Example: Load

```csharp
var machineVault = client.MachineVault().Load(new Dictionary<string, object?> { ["machine_id"] = "machine_id" });
```


### Me

The account the key belongs to, with the sandbox sizes it gets.

Create an instance: `var me = client.Me();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `activated` | `bool` | This account passed the invite gate (admins always have). |
| `admin` | `bool` | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | `string` | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | `List<object?>` | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | `bool` | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` | `string` |  |
| `billingEnabled` | `bool` | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | `string` | Browser sessions only. |
| `directSecretRefs` | `bool` | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | `bool` | An administrator disabled the account. |
| `diskResize` | `string` | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | `string` | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | `bool` | This server emails workspace invites (server.json `email`). |
| `exportOnly` | `bool` | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | `long` | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | `List<object?>` | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | `bool` | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | `string` | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | `string` | GitHub login at last sign-in (display only). |
| `macQueue` | `bool` | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | `bool` | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | `bool` | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | `bool` | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` | `string` |  |
| `networkPolicy` | `bool` | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | `bool` | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | `object?` | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | `string` | Set for a workspace API key: its workspace. |
| `paidActivation` | `bool` | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | `List<object?>` | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | `bool` | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | `string` | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | `long` | Instabox user ID. |
| `waitlist` | `Dictionary<string, object?>` | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | `bool` | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | `List<object?>` | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

#### Example: Load

```csharp
var me = client.Me().Load(null);
```


### Member

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

Create an instance: `var member = client.Member();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` | When they joined. |
| `email` | `string` | Verified email, when available. |
| `id` | `string` |  |
| `login` | `string` |  |
| `role` | `string` |  |
| `userId` | `long` |  |

#### Example: List

```csharp
var memberList = client.Member().List(new Dictionary<string, object?> { ["org_id"] = "example" });
```


### OomClaim

The newest out-of-memory kill of a background job's processes in a sandbox.

Create an instance: `var oomClaim = client.OomClaim();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `anonRssBytes` | `long` | The anonymous part of rssBytes. |
| `at` | `string` | When it was killed (to about a second). |
| `bootId` | `string` | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | `bool` | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` | `long` |  |
| `process` | `string` | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | `long` | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | `long` | The killed process's user ID, when the kernel logged it. |

#### Example: Create

```csharp
var oomClaim = client.OomClaim().Create(new Dictionary<string, object?>
{
    ["machine_id"] = "example_machine_id",  // string
    ["bootId"] = "example_bootId",  // string
    ["cgroup"] = true,  // bool
});
```


### Operation

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

Create an instance: `var operation = client.Operation();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` |  |
| `error` | `object?` |  |
| `forkInherited` | `bool` | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `string` | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` | `string` |  |
| `machine` | `object?` | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `string` |  |
| `phase` | `string` | Free text progress, e.g. |
| `scheduledAt` | `string` | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `string` | `succeeded` and `failed` are terminal. |
| `trigger` | `string` | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `object?` | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `string` |  |
| `updatedAt` | `string` |  |

#### Example: Load

```csharp
var operation = client.Operation().Load(new Dictionary<string, object?> { ["id"] = "operation_id" });
```


### Org

A workspace (an org) you belong to, with its limits and this month's usage.

Create an instance: `var org = client.Org();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `allowedSpecs` | `List<object?>` | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | `Dictionary<string, object?>` | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | `string` | Set while a workspace has no card on file. |
| `createdAt` | `string` |  |
| `disabledAt` | `string` | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` | `string` |  |
| `kind` | `string` | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` | `Dictionary<string, object?>` |  |
| `name` | `string` |  |
| `personal` | `bool` | `kind` is `personal`. |
| `purgeAt` | `string` | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | `string` | Your role in the org. |
| `tier` | `string` |  |
| `usage` | `Dictionary<string, object?>` | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

#### Example: Load

```csharp
var org = client.Org().Load(new Dictionary<string, object?> { ["id"] = "org_id" });
```

#### Example: List

```csharp
var orgList = client.Org().List(null);
```


### Port

An HTTP port of a sandbox given an HTTPS URL, public or private.

Create an instance: `var port = client.Port();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `access` | `string` | `public`: anyone with the URL. |
| `address` | `string` | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` | `string` |  |
| `expiresAt` | `object?` | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | `string` | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` | `string` |  |
| `name` | `string` | Omitted: the current name, or "Port N" for a new port. |
| `port` | `long` | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `string` | `http`: an HTTPS URL. |
| `rotateToken` | `bool` | With a private port: a new token, returned in the response; connections that used the old one close. |
| `token` | `string` | A private port's token (`ibp_...`), only in the publish response that created or rotated it. |
| `tokenUrl` | `string` | `url` with `?_token=<token>`: the link to share. |
| `url` | `string` | `https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`. |

#### Example: List

```csharp
var portList = client.Port().List(null);
```

#### Example: Create

```csharp
var port = client.Port().Create(new Dictionary<string, object?>
{
    ["machine_id"] = "example_machine_id",  // string
    ["port"] = 1L,  // long
});
```


### Process

A process in a sandbox, live or as last seen.

Create an instance: `var process = client.Process();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `command` | `string` | The full command line. |
| `cpuPercent` | `double` |  |
| `elapsedSeconds` | `long` |  |
| `memPercent` | `double` |  |
| `pid` | `long` |  |
| `ppid` | `long` |  |
| `user` | `string` |  |

#### Example: List

```csharp
var processList = client.Process().List(new Dictionary<string, object?> { ["machine_id"] = "example" });
```


### Secret

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

Create an instance: `var secret = client.Secret();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` |  |
| `delivery` | `string` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `List<object?>` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | `string` | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | `string` | A unique environment variable name within an org. |
| `orgId` | `string` |  |
| `size` | `long` | Raw value size in bytes. |
| `updatedAt` | `string` |  |
| `value` | `string` | UTF-8 text without NUL, at most 65536 bytes. |
| `version` | `long` |  |

#### Example: List

```csharp
var secretList = client.Secret().List(new Dictionary<string, object?> { ["org_id"] = "example" });
```


### SecretImport

A batch of workspace secrets created or replaced in one call.

Create an instance: `var secretImport = client.SecretImport();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `delivery` | `string` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `List<object?>` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` | `List<object?>` |  |
| `values` | `Dictionary<string, object?>` | Names and values to replace atomically; omitted names stay unchanged. |

#### Example: Create

```csharp
var secretImport = client.SecretImport().Create(new Dictionary<string, object?>
{
    ["org_id"] = "example_org_id",  // string
    ["delivery"] = "example_delivery",  // string
    ["values"] = new Dictionary<string, object?>(),  // Dictionary<string, object?>
});
```


### Snapshot

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

Create an instance: `var snapshot = client.Snapshot();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` |  |
| `dataSizeBytes` | `long` | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | `object?` | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` | `string` |  |
| `error` | `string` | Why a `failed` snapshot failed. |
| `exclusiveBytes` | `long` | No longer computed; servers leave it out. |
| `forFork` | `bool` | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | `string` | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `string` | `sn_...` (`im_...` for older snapshots). |
| `name` | `string` | Unique among the org's live snapshots. |
| `orgId` | `string` | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | `string` | When the visibility became community or official. |
| `publisherLogin` | `string` | Who shared or published it. |
| `rootOnly` | `bool` | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | `long` | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | `bool` | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` | `string` |  |
| `sourceSnapshotSeq` | `long` | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `string` | `ready` can be used. |
| `template` | `Dictionary<string, object?>` |  |
| `visibility` | `string` | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

#### Example: Load

```csharp
var snapshot = client.Snapshot().Load(new Dictionary<string, object?> { ["id"] = "snapshot_id" });
```

#### Example: List

```csharp
var snapshotList = client.Snapshot().List(null);
```

#### Example: Create

```csharp
var snapshot = client.Snapshot().Create(new Dictionary<string, object?>
{
    ["machine_id"] = "example_machine_id",  // string
    ["name"] = "example_name",  // string
});
```


### SshToken

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

Create an instance: `var sshToken = client.SshToken();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `background` | `bool` | True for a background token. |
| `backgroundActive` | `bool` | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `string` | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` | `string` |  |
| `expiresAt` | `string` | Absent: the token does not expire (`noExpiry`). |
| `host` | `string` | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | `string` | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | `string` | Connection ID (`cn_…`) of the token's grant. |
| `machineId` | `string` |  |
| `moshCommand` | `string` | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | `string` | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | `bool` | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` | `long` |  |
| `revokedAt` | `string` |  |
| `token` | `string` | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | `long` | Default 604800 (7 days), max 2592000 (30 days). |

#### Example: List

```csharp
var sshTokenList = client.SshToken().List(new Dictionary<string, object?> { ["machine_id"] = "example" });
```

#### Example: Create

```csharp
var sshToken = client.SshToken().Create(new Dictionary<string, object?>
{
    ["machine_id"] = "example_machine_id",  // string
});
```


### Template

A template a sandbox can be created from.

Create an instance: `var template = client.Template();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `arch` | `string` |  |
| `capabilities` | `List<object?>` | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | `bool` | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | `bool` | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | `Dictionary<string, object?>` | A sandbox's size. |
| `description` | `string` |  |
| `digest` | `string` | sha256:<rootfs sha> |
| `gpu` | `bool` | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | `string` | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | `List<object?>` | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | `bool` | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` | `string` |  |
| `kernel` | `string` | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | `bool` | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | `object?` | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | `string` | The template's guest OS. |
| `ownSize` | `bool` | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | `string` | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | `bool` | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | `List<object?>` | The sizes `preboot` applies to. |
| `restricted` | `bool` | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | `Dictionary<string, object?>` | Software baked into the template, e.g. |
| `sizes` | `List<object?>` | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | `bool` | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` | `string` |  |

#### Example: List

```csharp
var templateList = client.Template().List(null);
```


### UploadUrl

A short-lived signed URL that uploads one file into a sandbox.

Create an instance: `var uploadUrl = client.UploadUrl();`

#### Operations

| Method | Description |
| --- | --- |
| `Create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `expiresAt` | `string` |  |
| `expiresInSeconds` | `long` | Lifetime; default 900. |
| `maxBytes` | `long` | The largest body the URL takes (5 GiB). |
| `method` | `string` |  |
| `mode` | `string` | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | `bool` | Create missing parent directories. |
| `path` | `string` | Absolute path of the file to write. |
| `url` | `string` | PUT the file's raw bytes here; it carries its own credential. |

#### Example: Create

```csharp
var uploadUrl = client.UploadUrl().Create(new Dictionary<string, object?>
{
    ["machine_id"] = "example_machine_id",  // string
    ["path"] = "example_path",  // string
});
```


### Usage

The account's storage use, limits, this month's cost and credit balance.

Create an instance: `var usage = client.Usage();`

#### Operations

| Method | Description |
| --- | --- |
| `Load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `allocatedDiskGiB` | `long` | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | `object?` | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | `object?` | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | `long` | No longer computed: always 0. |
| `images` | `long` | Deprecated: `snapshots` (same value). |
| `limits` | `Dictionary<string, object?>` | Your limits. |
| `logicalBytes` | `long` | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | `long` | Your sandboxes, in any state. |
| `org` | `object?` | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | `long` | Your snapshots. |
| `storage` | `object?` | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | `long` | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

#### Example: Load

```csharp
var usage = client.Usage().Load(null);
```


### UsageMachine

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

Create an instance: `var usageMachine = client.UsageMachine();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `computeUSD` | `double` | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | `string` | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | `long` | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | `double` | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | `long` | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | `double` | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | `bool` | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | `long` | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | `string` | Their GPU type; absent without one. |
| `gpuUSD` | `double` | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | `long` | The sandbox's GPUs; absent without one. |
| `id` | `string` |  |
| `memGiBSeconds` | `double` | Memory GiB times running seconds. |
| `metadata` | `Dictionary<string, object?>` | The sandbox's metadata; `{}` without any. |
| `name` | `object?` | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | `long` | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | `long` | vCPUs times running seconds. |

#### Example: List

```csharp
var usageMachineList = client.UsageMachine().List(null);
```


### Webhook

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

Create an instance: `var webhook = client.Webhook();`

#### Operations

| Method | Description |
| --- | --- |
| `List(null)` | List entities, optionally matching the given criteria. |
| `Load(match)` | Load a single entity by match criteria. |
| `Create(data)` | Create a new entity with the given data. |
| `Update(data)` | Update an existing entity. |
| `Remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `string` |  |
| `description` | `string` |  |
| `disabledReason` | `string` | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` | `bool` |  |
| `events` | `List<object?>` |  |
| `failingSince` | `string` | The first failed attempt since the last success. |
| `id` | `string` |  |
| `orgId` | `string` |  |
| `secret` | `string` | The signing secret (`whsec_` + base64 key), only in the responses of create and rotate. |
| `updatedAt` | `string` |  |
| `url` | `string` |  |

#### Example: Load

```csharp
var webhook = client.Webhook().Load(new Dictionary<string, object?> { ["id"] = "webhook_id", ["org_id"] = "org_id" });
```

#### Example: List

```csharp
var webhookList = client.Webhook().List(new Dictionary<string, object?> { ["org_id"] = "example" });
```

#### Example: Create

```csharp
var webhook = client.Webhook().Create(new Dictionary<string, object?>
{
    ["org_id"] = "example_org_id",  // string
    ["events"] = new List<object?>(),  // List<object?>
    ["url"] = "example_url",  // string
});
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

Features are the extension mechanism. A feature is a C# class extending `BaseFeature`
with hook methods named after pipeline stages (e.g. `PrePoint`,
`PreSpec`). Each method receives the context.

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

### Data as dictionaries

The C# SDK uses a loose object model — `Dictionary<string, object?>`
throughout — rather than a bespoke typed class per endpoint. This mirrors
the dynamic nature of the API and keeps the SDK flexible: no regeneration is
needed when the API schema changes.

Use `Helpers.ToMapAny(value)` to safely coerce a value to a
`Dictionary<string, object?>`. A `InstaboxTypes.cs` module of
reference `record` types is also generated for editor documentation.

### Project structure

```
csharp/
├── InstaboxSDK.csproj    -- Library project (compiles everything except test/)
├── core/                       -- Main SDK client, config, entity base, error type
├── entity/                     -- Entity implementations
├── feature/                    -- Feature implementations
├── utility/                    -- Utility functions and the vendored struct library
└── test/                       -- xUnit test suites
```

The main client class (`InstaboxSDK`, namespace
`InstaboxSdk`) exposes the entity accessors. Reference entity or
utility types directly only when needed.

### Entity state

Entity instances are stateful. After a successful `list`, the entity
stores the returned data and match criteria internally.

```csharp
var gpuQueue = client.GpuQueue();
gpuQueue.List(null);

// gpuQueue.Data() now returns the gpuQueue data from the last List
// gpuQueue.Match() returns the last match criteria
```

Call `Make()` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`Direct()` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `Prepare()` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
