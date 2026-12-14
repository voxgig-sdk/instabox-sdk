# Instabox Ruby SDK



The Ruby SDK for the Instabox API — an entity-oriented client using idiomatic Ruby conventions.

The SDK exposes the API as capitalised, semantic **Entities** — for example `client.ActivityLease` — with named operations (`list`/`load`/`create`/`update`/`remove`) instead of raw URL paths and query strings. Working with resources and verbs keeps call sites self-describing and reduces cognitive load.

> Other languages, the CLI, and MCP server live alongside this one — see
> the [top-level README](../README.md).


## Install
This package is not yet published to RubyGems. Install it from the
GitHub release tag (`rb/vX.Y.Z`, see [Tags](https://github.com/voxgig-sdk/instabox-sdk/tags)), or
from a clone:

```bash
git clone https://github.com/voxgig-sdk/instabox-sdk
```

Then add it to your `Gemfile` by path, and run `bundle install`:

```ruby
gem "voxgig-sdk-instabox-sdk", path: "./instabox-sdk/rb"
```


### On Windows

The Makefile's `publish` and `test` recipes run Unix shell commands: on Windows, run
them from Git Bash or WSL. Its other recipes call the toolchain
directly and run from any shell, and each one names the command it runs.

## Set up with a coding agent

To add this SDK to a project with a coding agent, paste this prompt into
the agent in that project:

```text
Add the InstaBox API SDK for Ruby to this project.
Install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. Its test client is `InstaboxSDK.test`.
Write one test that builds the test client, which answers from an
in-memory mock with no network or credentials, calls one entity
operation and checks the result. Entity operations return the entity,
not plain data. Run the test until it passes.
Then show me how to build the live client with my API key.
```


## Tutorial: your first API call

This tutorial walks through creating a client.

### 1. Create a client

```ruby
require_relative "Instabox_sdk"

client = InstaboxSDK.new({
  "apikey" => ENV["INSTABOX_APIKEY"],
})
```

### 2. Load an app

App is nested under machine, so provide the `machine_id`.

```ruby
begin
  # load returns the ENTITY — call data_get for the App record (raises on error).
  app = client.App.load({ "machine_id" => "example_machine_id" })
  puts app.data_get
rescue => err
  warn "load failed: #{err}"
end
```

### 3. Update and remove

```ruby
# Update
client.ActivityLease.update({ "id" => "example_id", "machine_id" => "example_machine_id", "ttlSeconds" => 1 })

# Remove
client.ActivityLease.remove({ "id" => "example_id", "machine_id" => "example_machine_id" })
```


## Error handling

Entity operations raise on failure, so rescue them:

```ruby
begin
  gpuqueue_list = client.GpuQueue.list()
rescue => err
  warn "list failed: #{err}"
end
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

`direct` does **not** raise — it returns the result hash. Branch on
`ok`; on failure `status` holds the HTTP status (for error responses) and
`err` holds a transport error, so read both defensively:

```ruby
result = client.direct({
  "path" => "/v1/machines/{id}/app",
  "method" => "GET",
  "params" => { "id" => "example_id" },
})

warn "request failed: #{result["err"] || "HTTP #{result["status"]}"}" unless result["ok"]
```


## How-to guides

### Make a direct HTTP request

For endpoints not covered by entity methods:

```ruby
result = client.direct({
  "path" => "/v1/machines/{id}/app",
  "method" => "GET",
  "params" => { "id" => "example" },
})

if result["ok"]
  puts result["status"]  # 200
  puts result["data"]    # response body
else
  # On an HTTP error status there is no err (only a transport failure sets
  # it), so fall back to the status code.
  warn(result["err"] || "HTTP #{result["status"]}")
end
```

### Prepare a request without sending it

```ruby
begin
  fetchdef = client.prepare({
    "path" => "/v1/machines/{id}/app",
    "method" => "GET",
    "params" => { "id" => "example" },
  })
  puts fetchdef["url"]
  puts fetchdef["method"]
  puts fetchdef["headers"]
rescue => err
  warn "prepare failed: #{err}"
end
```

### Use test mode

Create a mock client for unit testing — no server required. Seed fixture
data via the `entity` option so offline calls resolve without a live server:

```ruby
client = InstaboxSDK.test({
  "entity" => { "gpu_queue" => { "test01" => { "id" => "test01" } } },
})

# list returns an Array of GpuQueue entities, one per mock record (raises on
# error); data_get reads each record.
gpuqueue_list = client.GpuQueue.list()
gpuqueue_list.each { |item| puts item.data_get }
```

### Use a custom fetch function

Replace the HTTP transport with your own function:

```ruby
mock_fetch = ->(url, init) {
  return {
    "status" => 200,
    "statusText" => "OK",
    "headers" => {},
    "json" => ->() { { "id" => "mock01" } },
  }, nil
}

client = InstaboxSDK.new({
  "base" => "http://localhost:8080",
  "system" => {
    "fetch" => mock_fetch,
  },
})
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
cd rb && ruby -Itest -e "Dir['test/*_test.rb'].each { |f| require_relative f }"
```


## Reference

### InstaboxSDK

```ruby
require_relative "Instabox_sdk"
client = InstaboxSDK.new(options)
```

Creates a new SDK client.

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

### test

```ruby
client = InstaboxSDK.test(testopts, sdkopts)
```

Creates a test-mode client with mock transport. Both arguments may be `nil`.

### InstaboxSDK methods

| Method | Signature | Description |
| --- | --- | --- |
| `options_map` | `() -> Hash` | Deep copy of current SDK options. |
| `get_utility` | `() -> Utility` | Copy of the SDK utility object. |
| `prepare` | `(fetchargs) -> Hash` | Build an HTTP request definition without sending. Raises on error. |
| `direct` | `(fetchargs) -> Hash` | Build and send an HTTP request. Returns a result hash (`result["ok"]`); does not raise. |
| `ActivityLease` | `(data) -> ActivityLeaseEntity` | Create an ActivityLease entity instance. |
| `App` | `(data) -> AppEntity` | Create an App entity instance. |
| `AppTemplate` | `(data) -> AppTemplateEntity` | Create an AppTemplate entity instance. |
| `Delivery` | `(data) -> DeliveryEntity` | Create a Delivery entity instance. |
| `ExecHistoryEntry` | `(data) -> ExecHistoryEntryEntity` | Create an ExecHistoryEntry entity instance. |
| `Export` | `(data) -> ExportEntity` | Create an Export entity instance. |
| `ExportSource` | `(data) -> ExportSourceEntity` | Create an ExportSource entity instance. |
| `FeedbackReport` | `(data) -> FeedbackReportEntity` | Create a FeedbackReport entity instance. |
| `File` | `(data) -> FileEntity` | Create a File entity instance. |
| `GithubJob` | `(data) -> GithubJobEntity` | Create a GithubJob entity instance. |
| `GithubJobStat` | `(data) -> GithubJobStatEntity` | Create a GithubJobStat entity instance. |
| `GpuQueue` | `(data) -> GpuQueueEntity` | Create a GpuQueue entity instance. |
| `Identity` | `(data) -> IdentityEntity` | Create an Identity entity instance. |
| `Invite` | `(data) -> InviteEntity` | Create an Invite entity instance. |
| `InviteCode` | `(data) -> InviteCodeEntity` | Create an InviteCode entity instance. |
| `MacQueue` | `(data) -> MacQueueEntity` | Create a MacQueue entity instance. |
| `Machine` | `(data) -> MachineEntity` | Create a Machine entity instance. |
| `MachineIdentity` | `(data) -> MachineIdentityEntity` | Create a MachineIdentity entity instance. |
| `MachineLog` | `(data) -> MachineLogEntity` | Create a MachineLog entity instance. |
| `MachineMetric` | `(data) -> MachineMetricEntity` | Create a MachineMetric entity instance. |
| `MachineSecret` | `(data) -> MachineSecretEntity` | Create a MachineSecret entity instance. |
| `MachineVault` | `(data) -> MachineVaultEntity` | Create a MachineVault entity instance. |
| `Me` | `(data) -> MeEntity` | Create a Me entity instance. |
| `Member` | `(data) -> MemberEntity` | Create a Member entity instance. |
| `OomClaim` | `(data) -> OomClaimEntity` | Create an OomClaim entity instance. |
| `Operation` | `(data) -> OperationEntity` | Create an Operation entity instance. |
| `Org` | `(data) -> OrgEntity` | Create an Org entity instance. |
| `Port` | `(data) -> PortEntity` | Create a Port entity instance. |
| `Process` | `(data) -> ProcessEntity` | Create a Process entity instance. |
| `Secret` | `(data) -> SecretEntity` | Create a Secret entity instance. |
| `SecretImport` | `(data) -> SecretImportEntity` | Create a SecretImport entity instance. |
| `Snapshot` | `(data) -> SnapshotEntity` | Create a Snapshot entity instance. |
| `SshToken` | `(data) -> SshTokenEntity` | Create a SshToken entity instance. |
| `Template` | `(data) -> TemplateEntity` | Create a Template entity instance. |
| `UploadUrl` | `(data) -> UploadUrlEntity` | Create an UploadUrl entity instance. |
| `Usage` | `(data) -> UsageEntity` | Create an Usage entity instance. |
| `UsageMachine` | `(data) -> UsageMachineEntity` | Create an UsageMachine entity instance. |
| `Webhook` | `(data) -> WebhookEntity` | Create a Webhook entity instance. |

### Entity interface

Each entity has only the operations its model declares; see its section below.

| Method | Signature | Description |
| --- | --- | --- |
| `load` | `(reqmatch, ctrl) -> any` | Load a single entity by match criteria, and return it. Raises on error. |
| `list` | `(reqmatch = nil, ctrl) -> Array` | List entities matching the criteria, one per record. Raises on error. |
| `create` | `(reqdata, ctrl) -> any` | Create a new entity, and return it. Raises on error. |
| `update` | `(reqdata, ctrl) -> any` | Update an existing entity, and return it. Raises on error. |
| `remove` | `(reqmatch, ctrl) -> any` | Remove an entity, and return it marked as deleted. Raises on error. |
| `data_get` | `() -> Hash` | Get entity data. |
| `data_set` | `(data)` | Set entity data. |
| `match_get` | `() -> Hash` | Get entity match criteria. |
| `match_set` | `(match)` | Set entity match criteria. |
| `make` | `() -> Entity` | Create a new instance with the same options. |
| `get_name` | `() -> String` | Return the entity name. |

### Result shape

Entity operations return the entity, and `list` an `Array` of entities, one
per record; an entity's `data_get` reads its record. On failure they raise a
`InstaboxError` (a `StandardError` subclass), so wrap calls in
`begin`/`rescue` where you need to handle errors.

The `direct` escape hatch is the exception: it never raises and instead
returns a result `Hash` with these keys:

| Key | Type | Description |
| --- | --- | --- |
| `ok` | `Boolean` | `true` if the HTTP status is 2xx. |
| `status` | `Integer` | HTTP status code. |
| `headers` | `Hash` | Response headers. |
| `data` | `any` | Parsed JSON response body. |
| `text` | `String` | Response body as received, before parsing. |
| `err` | `Error` | Present when `ok` is `false`. |

`text` is empty when the response has no body, and absent when the body is
bytes rather than text or the client is in test mode.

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

Create an instance: `activity_lease = client.ActivityLease`

#### Operations

| Method | Description |
| --- | --- |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `expiresAt` | `String` |  |
| `id` | `String` |  |
| `machineId` | `String` |  |
| `ttlSeconds` | `Integer` | 30-3600 seconds; 0 or absent uses 300. |


### App

The preparation status of the app a sandbox runs (null when it runs none).

Create an instance: `app = client.App`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the App record (raises on error).
app = client.App.load({ "machine_id" => "machine_id" })
```


### AppTemplate

A released app template the workspace can give a sandbox's app.

Create an instance: `app_template = client.AppTemplate`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `authorGithub` | `String` |  |
| `authors` | `Array` |  |
| `availableGpu` | `String` |  |
| `extras` | `Array` |  |
| `gpus` | `Array` |  |
| `id` | `String` |  |
| `installCount` | `Integer` |  |
| `installScope` | `String` |  |
| `kind` | `String` |  |
| `recipeUrl` | `String` |  |
| `title` | `String` |  |

#### Example: List

```ruby
# list returns an Array of AppTemplate entities, one per record (raises on error).
app_template_list = client.AppTemplate.list
app_template_list.each { |item| puts item.data_get }
```


### Delivery

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

Create an instance: `delivery = client.Delivery`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `attemptLog` | `Array` |  |
| `attempts` | `Integer` |  |
| `createdAt` | `String` |  |
| `eventId` | `String` |  |
| `eventType` | `String` |  |
| `id` | `String` |  |
| `lastAttemptAt` | `String` |  |
| `lastError` | `String` |  |
| `lastStatus` | `Integer` |  |
| `nextAttemptAt` | `String` | Pending only. |
| `payload` | `Hash` | The body of every webhook request. |
| `retryable` | `Boolean` | Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise). |
| `state` | `String` |  |

#### Example: List

```ruby
# list returns an Array of Delivery entities, one per record (raises on error).
delivery_list = client.Delivery.list({ "org_id" => "example", "webhook_id" => "example" })
delivery_list.each { |item| puts item.data_get }
```


### ExecHistoryEntry

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

Create an instance: `exec_history_entry = client.ExecHistoryEntry`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `command` | `String` | The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes. |
| `cwd` | `String` | The request's `cwd` (absent: HOME). |
| `durationMs` | `Integer` |  |
| `endedAt` | `String` |  |
| `exitCode` | `Integer` | The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`. |
| `id` | `String` | Command ID (`ex_…`). |
| `machineId` | `String` |  |
| `outputTruncated` | `Boolean` | The stored output is cut: the history keeps the first 64 KiB of each stream. |
| `signal` | `String` | The signal that killed the command, as the sandbox named it (absent otherwise). |
| `startedAt` | `String` |  |
| `status` | `String` | How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the… |
| `stderr` | `String` | The stored stderr (`GET /v1/machines/{id}/history/{execId}` only). |
| `stderrBytes` | `Integer` | Size of the stored stderr. |
| `stdout` | `String` | The stored stdout (`GET /v1/machines/{id}/history/{execId}` only). |
| `stdoutBytes` | `Integer` | Size of the stored stdout. |
| `streamed` | `Boolean` | The client streamed the output (`Accept: text/event-stream`). |
| `timedOut` | `Boolean` |  |
| `truncated` | `Boolean` | The exec's result had its output cut at 1 MiB per stream (never for a streamed exec). |
| `userId` | `Integer` | The account that ran it. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the ExecHistoryEntry record (raises on error).
exec_history_entry = client.ExecHistoryEntry.load({ "id" => "exec_history_entry_id", "machine_id" => "machine_id" })
```

#### Example: List

```ruby
# list returns an Array of ExecHistoryEntry entities, one per record (raises on error).
exec_history_entry_list = client.ExecHistoryEntry.list({ "machine_id" => "example" })
exec_history_entry_list.each { |item| puts item.data_get }
```


### Export

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

Create an instance: `export = client.Export`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `bytes` | `Integer` | The archive's size, once ready. |
| `createdAt` | `String` |  |
| `error` | `String` |  |
| `expiresAt` | `String` | When a ready archive is deleted, 7 days after it was built and never after the workspace's data. |
| `fileName` | `String` | The archive's download name: `<name>-data-<date>.tar.gz`. |
| `id` | `String` | `exp_...` |
| `machineId` | `String` |  |
| `name` | `String` | The sandbox's or snapshot's name when the export was asked for. |
| `orgId` | `String` |  |
| `readyAt` | `String` |  |
| `requestedBy` | `Integer` |  |
| `savedAt` | `String` | When the disk was saved: the sandbox's last stop or pause, or the snapshot. |
| `sha256` | `String` | The archive's SHA-256 (hex), once ready; also its download ETag. |
| `snapshotId` | `String` |  |
| `status` | `String` | `ready`: download it. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the Export record (raises on error).
export = client.Export.load({ "id" => "export_id" })
```

#### Example: Create

```ruby
export = client.Export.create({
  "org_id" => "example_org_id", # String
})
```

#### Files

`Export` keeps file content beside its record, in its binary slot `download`.
The bytes never enter `data_get`; the slot's handle,
`export.binary("download")`, reads and writes them.

Read the slot:

```ruby
export = client.Export
export.match_set({ "id" => "export_id" })

content = export.binary("download").bytes
```

[REFERENCE.md](REFERENCE.md) lists every method of the handle.


### ExportSource

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

Create an instance: `export_source = client.ExportSource`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `dataSizeBytes` | `Integer` | The size of its `/data` disk. |
| `export` | `Hash` | A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled. |
| `exportable` | `Boolean` | True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it. |
| `id` | `String` |  |
| `kind` | `String` |  |
| `name` | `String` |  |

#### Example: List

```ruby
# list returns an Array of ExportSource entities, one per record (raises on error).
export_source_list = client.ExportSource.list({ "org_id" => "example" })
export_source_list.each { |item| puts item.data_get }
```


### FeedbackReport

A feedback report, filed with the account's support ticket.

Create an instance: `feedback_report = client.FeedbackReport`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `area` | `String` |  |
| `client_version` | `String` |  |
| `command` | `String` |  |
| `component` | `String` |  |
| `detail` | `String` |  |
| `doc_ref` | `String` |  |
| `error` | `String` |  |
| `expected` | `String` |  |
| `id` | `String` |  |
| `os` | `String` |  |
| `sandbox` | `String` |  |
| `severity` | `String` |  |
| `status` | `String` |  |
| `ticket` | `Hash` |  |
| `title` | `String` |  |
| `type` | `String` |  |
| `workaround` | `String` |  |

#### Example: Create

```ruby
feedback_report = client.FeedbackReport.create({
  "component" => "example_component", # String
  "detail" => "example_detail", # String
  "title" => "example_title", # String
  "type" => "example_type", # String
})
```


### File

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

Create an instance: `file = client.File`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `binary` | `Boolean` | The file is not UTF-8 text; content is empty. |
| `content` | `String` | A text file's content (UTF-8). |
| `created` | `Boolean` | The file is new (201); false when it replaced one (200). |
| `entries` | `Array` | A directory's entries, directories first, then by name. |
| `modTime` | `String` |  |
| `mode` | `String` | As ls -l, for example drwxr-xr-x. |
| `name` | `String` |  |
| `path` | `String` | The path read, with symbolic links resolved. |
| `sha256` | `String` | Hex SHA-256 of the bytes the server received and wrote. |
| `size` | `Integer` | Bytes; 0 for a directory. |
| `target` | `String` | A symbolic link's target, as stored. |
| `truncated` | `Boolean` | The directory has more entries, or the file more bytes, than returned. |
| `type` | `String` |  |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the File record (raises on error).
file = client.File.load({ "machine_id" => "machine_id" })
```

#### Example: List

```ruby
# list returns an Array of File entities, one per record (raises on error).
file_list = client.File.list({ "machine_id" => "example" })
file_list.each { |item| puts item.data_get }
```


### GithubJob

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

Create an instance: `github_job = client.GithubJob`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `actor` | `String` | The GitHub login that triggered its run; left out for a job recorded before it was. |
| `branch` | `String` | Its run's head branch; left out for a job recorded before it was. |
| `commit` | `String` | Its run's head commit SHA; left out for a job recorded before it was. |
| `completedAt` | `String` |  |
| `completionSource` | `String` | How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox… |
| `conclusion` | `String` | GitHub's conclusion once completed: success, failure, cancelled... |
| `createdAt` | `String` | When GitHub queued it. |
| `id` | `Integer` | The GitHub workflow job ID. |
| `job` | `String` |  |
| `labels` | `Array` | The job's runs-on labels. |
| `machineId` | `String` | The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box. |
| `ranOn` | `String` | The runner GitHub ran the job on. |
| `readyAt` | `String` | When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt). |
| `reason` | `String` | Why the job waits, was refused or failed. |
| `repo` | `String` | owner/name |
| `size` | `String` | The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them. |
| `snapshot` | `String` | The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g. |
| `startedAt` | `String` | When a runner took it; the wait is from createdAt. |
| `state` | `String` |  |
| `wait` | `String` | What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it… |
| `workflow` | `String` |  |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the GithubJob record (raises on error).
github_job = client.GithubJob.load({ "id" => 1, "org_id" => "org_id" })
```

#### Example: List

```ruby
# list returns an Array of GithubJob entities, one per record (raises on error).
github_job_list = client.GithubJob.list({ "org_id" => "example" })
github_job_list.each { |item| puts item.data_get }
```


### GithubJobStat

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

Create an instance: `github_job_stat = client.GithubJobStat`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `buckets` | `Array` | With step: every step from from, oldest first. |
| `bySize` | `Array` | Each size with jobs, small to large. |
| `days` | `Integer` | How many days, today included. |
| `jobs` | `Integer` | Jobs queued. |
| `passed` | `Integer` | Of those, jobs with conclusion `success`. |
| `perDay` | `Array` | Every day, oldest first. |
| `ran` | `Integer` | Jobs that ran to their end on a CI box, whatever their conclusion. |
| `run` | `Hash` | Seconds from a runner taking the job to its end. |
| `step` | `Integer` | The step asked for, in seconds. |
| `wait` | `Hash` | Seconds from queued to a runner taking the job. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the GithubJobStat record (raises on error).
github_job_stat = client.GithubJobStat.load({ "org_id" => "org_id" })
```


### GpuQueue

A request waiting in the queue for a GPU sandbox; remove cancels it.

Create an instance: `gpu_queue = client.GpuQueue`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cancelling` | `Boolean` | As in `MachineQueue`. |
| `enqueuedAt` | `String` |  |
| `expiresAt` | `String` |  |
| `gpuType` | `String` |  |
| `gpus` | `Integer` |  |
| `id` | `String` |  |
| `kind` | `String` | As in `MachineQueue`. |
| `machineId` | `String` |  |
| `machineName` | `String` | The sandbox's name; absent once it is deleted. |
| `orgId` | `String` |  |
| `position` | `Integer` | As in `MachineQueue`; absent unless queued. |
| `reason` | `String` | Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code. |
| `resolvedAt` | `String` | When the entry ended; absent while live. |
| `state` | `String` | `queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends. |

#### Example: List

```ruby
# list returns an Array of GpuQueue entities, one per record (raises on error).
gpu_queue_list = client.GpuQueue.list
gpu_queue_list.each { |item| puts item.data_get }
```


### Identity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

Create an instance: `identity = client.Identity`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `audience` | `String` | The tokens' aud claim. |
| `claimMetadata` | `Array` | Sandbox metadata keys copied into the token's md claim. |
| `createdAt` | `String` |  |
| `header` | `String` | The request header that carries the token (default Instabox-Machine-Identity). |
| `hosts` | `Array` | Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted. |
| `id` | `String` |  |
| `name` | `String` | A machine identity's name, unique within an org. |
| `orgId` | `String` |  |
| `updatedAt` | `String` |  |
| `version` | `Integer` |  |

#### Example: List

```ruby
# list returns an Array of Identity entities, one per record (raises on error).
identity_list = client.Identity.list({ "org_id" => "example" })
identity_list.each { |item| puts item.data_get }
```


### Invite

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

Create an instance: `invite = client.Invite`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `create(data)` | Create a new entity with the given data. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` |  |
| `createdBy` | `Integer` |  |
| `email` | `String` | Where the invite was emailed, lowercased. |
| `expiresAt` | `String` |  |
| `id` | `String` |  |
| `orgId` | `String` |  |
| `redeemedAt` | `String` |  |
| `redeemedBy` | `Integer` |  |
| `revokedAt` | `String` |  |
| `role` | `String` | The role the invitee joins with (default member). |

#### Example: List

```ruby
# list returns an Array of Invite entities, one per record (raises on error).
invite_list = client.Invite.list({ "org_id" => "example" })
invite_list.each { |item| puts item.data_get }
```

#### Example: Create

```ruby
invite = client.Invite.create({
  "org_id" => "example_org_id", # String
  "email" => "example_email", # String
})
```


### InviteCode

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

Create an instance: `invite_code = client.InviteCode`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `code` | `String` | The code to hand out. |
| `createdAt` | `String` |  |
| `maxUses` | `Integer` | How many people the workspace's codes let in together. |
| `redeemers` | `Array` | Who joined with any of the workspace's codes and when, oldest first. |
| `state` | `String` | `used`: nobody else can join with it. |
| `useCount` | `Integer` | How many people joined with any of the workspace's codes. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the InviteCode record (raises on error).
invite_code = client.InviteCode.load({ "org_id" => "org_id" })
```


### MacQueue

A request waiting for a Mac sandbox; remove cancels it.

Create an instance: `mac_queue = client.MacQueue`

#### Operations

| Method | Description |
| --- | --- |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `id` | `String` |  |


### Machine

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

Create an instance: `machine = client.Machine`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `abuseLock` | `Hash` | With cooldownReason: what the owner is told about the pause behind the lock. |
| `acceptMinimumLease` | `Boolean` | Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does. |
| `appServices` | `Array` | Optional services to start for the selected app template. |
| `appTemplateId` | `String` | A released app template from the Dashboard catalog. |
| `apply` | `String` | `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation. |
| `archiveAt` | `Object` | When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back. |
| `archiveSeconds` | `Integer` | Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running. |
| `autoSuspendAfterSeconds` | `Object` | The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off. |
| `autoSuspendedAt` | `String` | When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it. |
| `cancelScheduled` | `Boolean` | `true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`). |
| `ciJob` | `Hash` | Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it. |
| `cooldownReason` | `String` | `admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`). |
| `cooldownUntil` | `Object` | All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason). |
| `createdAt` | `String` |  |
| `createdByApp` | `Hash` | The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md). |
| `deleteAfterSeconds` | `Integer` | Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it). |
| `deleteAt` | `Object` | When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`). |
| `desiredState` | `String` | Default: running. |
| `directSecrets` | `Array` | Direct (delivery env) Secrets from this org, each as a variable and/or a home file. |
| `earlyAllowanceEnded` | `Boolean` | Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)… |
| `env` | `Hash` | Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume. |
| `envNames` | `Array` | The names of the sandbox's create-time `env`, sorted. |
| `envSecrets` | `Array` | Explicit env Secret names from this org; omitted or [] selects none. |
| `error` | `Object` |  |
| `failFast` | `Boolean` | When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation… |
| `forkInherited` | `Boolean` | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `String` | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `free` | `Boolean` | A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403). |
| `gpu` | `String` | GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`). |
| `gpuRuntimeExpiredMinutes` | `Integer` | The runtime limit that ended the GPU sandbox's run. |
| `guestUser` | `String` | The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user). |
| `id` | `String` |  |
| `identities` | `Array` | Machine identities of this org the sandbox selects (instabox create --identity). |
| `image` | `Object` | Deprecated: `snapshot`, under its old name (same value). |
| `imageId` | `String` | Deprecated: `snapshotId` under its old name (both: they must be equal). |
| `lastError` | `Hash` |  |
| `lastOom` | `Hash` | The newest OOM kill (absent until one is seen, or when the kernel log no longer held it). |
| `lease` | `Object` | The Mac lease a macOS sandbox runs under. |
| `machine` | `Object` | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `String` |  |
| `maxRunMinutes` | `Integer` | Maximum continuous runtime in minutes. |
| `memMiB` | `Integer` | Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`. |
| `metadata` | `Hash` | String labels. |
| `model` | `String` | Ignored: every Mac is the same. |
| `name` | `String` | 1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes. |
| `networkPolicy` | `Hash` | The sandbox's outbound network policy. |
| `oomKills` | `Integer` | Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit). |
| `operationId` | `Object` | The active operation, if any. |
| `orgId` | `String` | The org the sandbox counts against (docs/orgs.md). |
| `persistentDiskGiB` | `Integer` | Storage (`/data`) size in GiB. |
| `phase` | `String` | Free text progress, e.g. |
| `pool` | `String` | Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), "default" included. |
| `queue` | `Hash` | The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one. |
| `readyAt` | `String` | When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work). |
| `revision` | `Integer` | Increases with each accepted change. |
| `rootDiskGiB` | `Integer` | System files size in GiB. |
| `runStartedAt` | `Object` | Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep. |
| `runtime` | `Hash` |  |
| `scheduledAt` | `String` | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `secrets` | `Object` | Proxy Secrets from this org. |
| `snapshot` | `Hash` |  |
| `snapshotId` | `String` | Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot). |
| `spec` | `Hash` | A sandbox's size. |
| `state` | `String` | `succeeded` and `failed` are terminal. |
| `storage` | `Hash` | The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume). |
| `suspendable` | `Boolean` | false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS). |
| `template` | `Hash` |  |
| `templateId` | `String` | The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g. |
| `templateVersion` | `String` | Default: the version `GET /v1/templates` marks `latest`. |
| `trigger` | `String` | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Object` | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `String` |  |
| `updatedAt` | `String` |  |
| `vault` | `Boolean` | Whether legacy Vault delivery is enabled. |
| `vcpus` | `Integer` | Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`). |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the Machine record (raises on error).
machine = client.Machine.load({ "id" => "machine_id" })
```

#### Example: List

```ruby
# list returns an Array of Machine entities, one per record (raises on error).
machine_list = client.Machine.list
machine_list.each { |item| puts item.data_get }
```

#### Example: Create

```ruby
machine = client.Machine.create({
})
```


### MachineIdentity

Which of the workspace's machine identities a sandbox uses.

Create an instance: `machine_identity = client.MachineIdentity`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `identities` | `Array` |  |
| `items` | `Array` |  |
| `state` | `String` | none: no selection. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the MachineIdentity record (raises on error).
machine_identity = client.MachineIdentity.load({ "machine_id" => "machine_id" })
```


### MachineLog

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

Create an instance: `machine_log = client.MachineLog`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `console` | `String` | Console output: the last `tail` lines, or with `after`, the output written since that cursor. |
| `consoleReset` | `Boolean` | `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. |
| `consoleTruncated` | `Boolean` | There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. |
| `consoleUnavailable` | `String` | Why there is no console output, e.g. |
| `cursor` | `Integer` | Where `console` ends; pass it as `after` to read only newer output. |
| `machineId` | `String` |  |
| `operations` | `Array` | The last 20 operations, oldest first. |
| `state` | `String` | The sandbox's state, as on Machine. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the MachineLog record (raises on error).
machine_log = client.MachineLog.load({ "machine_id" => "machine_id" })
```


### MachineMetric

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

Create an instance: `machine_metric = client.MachineMetric`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `cpuCount` | `Integer` | vCPUs. |
| `cpuUsedPct` | `Float` | CPU time used over the sandbox's vCPUs, 0-100. |
| `diskReadBytesPerSec` | `Float` | Storage reads, bytes per second over 90 s. |
| `diskTotal` | `Integer` | Disk (`/data`) size; the root filesystem is not counted. |
| `diskUsed` | `Integer` | `/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. |
| `diskWriteBytesPerSec` | `Float` | Storage writes, bytes per second over 90 s. |
| `gpuCount` | `Integer` | GPU sandboxes only: the sandbox's GPUs. |
| `gpuMemTotal` | `Integer` | GPU sandboxes only: its GPU type's memory times gpuCount, bytes. |
| `gpuMemUsed` | `Integer` | GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs. |
| `gpuUsedPct` | `Float` | GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100). |
| `memTotal` | `Integer` | Memory size. |
| `memUsed` | `Integer` | Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted. |
| `netInBytesPerSec` | `Float` | Network traffic to the sandbox, bytes per second over 90 s. |
| `netOutBytesPerSec` | `Float` | Network traffic from the sandbox (egress), bytes per second over 90 s. |
| `timestamp` | `String` |  |

#### Example: List

```ruby
# list returns an Array of MachineMetric entities, one per record (raises on error).
machine_metric_list = client.MachineMetric.list({ "machine_id" => "example" })
machine_metric_list.each { |item| puts item.data_get }
```


### MachineSecret

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

Create an instance: `machine_secret = client.MachineSecret`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `directSecrets` | `Array` | Direct references (names and paths, never values), envSecrets included. |
| `envSecrets` | `Array` | Direct references that are exactly the same-name shorthand ({secret X, env X}, no file). |
| `guest` | `Hash` | Managed environment and public CA installation. |
| `items` | `Array` | Effective selected Secrets, including proxy all. |
| `proxy` | `Hash` | Last node acknowledgement, not continuous health. |
| `secrets` | `Object` | Proxy selection only. |
| `usage` | `Array` | Present when the server records proxied request counts: one entry per selected proxy Secret. |
| `version` | `Integer` | Version of this sandbox's selection configuration. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the MachineSecret record (raises on error).
machine_secret = client.MachineSecret.load({ "machine_id" => "machine_id" })
```

#### Example: Create

```ruby
machine_secret = client.MachineSecret.create({
  "machine_id" => "example_machine_id", # String
  "directSecrets" => [], # Array
  "envSecrets" => [], # Array
  "items" => [], # Array
  "secrets" => "example_secrets", # Object
  "version" => 1, # Integer
})
```


### MachineVault

What the Vault writes into a sandbox; update writes the current items into it now.

Create an instance: `machine_vault = client.MachineVault`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `applied` | `Object` | The last write into the machine; null: none yet. |
| `at` | `String` |  |
| `enabled` | `Boolean` | The machine takes the Vault. |
| `env` | `Array` | The variables exported. |
| `error` | `String` | Why the write failed, when it did. |
| `files` | `Array` | The files written (or, when the write failed, those of the last write, kept for the next reconciliation). |
| `items` | `Array` | The items that apply with the machine's current metadata (none when enabled is false). |
| `kept` | `Array` | Files that no longer apply but were left (changed in the machine since, or not writable). |
| `removed` | `Array` | Files of an earlier write removed because they no longer apply. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the MachineVault record (raises on error).
machine_vault = client.MachineVault.load({ "machine_id" => "machine_id" })
```


### Me

The account the key belongs to, with the sandbox sizes it gets.

Create an instance: `me = client.Me`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `activated` | `Boolean` | This account passed the invite gate (admins always have). |
| `admin` | `Boolean` | The user is an admin and may use the admin-only endpoints (`/v1/admin`). |
| `adminUrl` | `String` | Admins only: the origin of the admin console when it has its own (the server's `adminUrl`). |
| `allowedSpecs` | `Array` | The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's). |
| `alwaysOnAllowed` | `Boolean` | Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session). |
| `avatarUrl` | `String` |  |
| `billingEnabled` | `Boolean` | Paid plans can be subscribed: the server has Stripe configured. |
| `csrfToken` | `String` | Browser sessions only. |
| `directSecretRefs` | `Boolean` | This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`. |
| `disabled` | `Boolean` | An administrator disabled the account. |
| `diskResize` | `String` | An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none. |
| `email` | `String` | The account's email, which an org invite must be sent to for it to join. |
| `emailInvites` | `Boolean` | This server emails workspace invites (server.json `email`). |
| `exportOnly` | `Boolean` | This session can only export the account's own data (docs/data-export.md, "Disabled accounts"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download. |
| `fixedAutoSuspendSeconds` | `Integer` | The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`). |
| `idleChoicesSeconds` | `Array` | The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last. |
| `inviteRequired` | `Boolean` | This server gates new accounts behind an invite code (docs/invites.md). |
| `liveResize` | `String` | The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`. |
| `login` | `String` | GitHub login at last sign-in (display only). |
| `macQueue` | `Boolean` | The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free. |
| `machineMetrics` | `Boolean` | Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`. |
| `manualLifecycle` | `Boolean` | An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off). |
| `movePersonal` | `Boolean` | This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`. |
| `name` | `String` |  |
| `networkPolicy` | `Boolean` | The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature. |
| `oauthPublishing` | `Boolean` | This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace. |
| `org` | `Object` | The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace. |
| `orgId` | `String` | Set for a workspace API key: its workspace. |
| `paidActivation` | `Boolean` | An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md). |
| `plans` | `Array` | The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers. |
| `resizeRestart` | `Boolean` | This server takes `PATCH /v1/machines/{id}` `apply: "restart"` (one stop, resize, start operation). |
| `termsVersion` | `String` | The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`). |
| `userId` | `Integer` | Instabox user ID. |
| `waitlist` | `Hash` | The account's place in the line invite codes go out from and its referral link (docs/invites.md, "Referrals"). |
| `webhooksEnabled` | `Boolean` | This server offers org webhooks (docs/webhooks.md). |
| `workspaces` | `Array` | Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`). |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the Me record (raises on error).
me = client.Me.load()
```


### Member

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

Create an instance: `member = client.Member`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` | When they joined. |
| `email` | `String` | Verified email, when available. |
| `id` | `String` |  |
| `login` | `String` |  |
| `role` | `String` |  |
| `userId` | `Integer` |  |

#### Example: List

```ruby
# list returns an Array of Member entities, one per record (raises on error).
member_list = client.Member.list({ "org_id" => "example" })
member_list.each { |item| puts item.data_get }
```


### OomClaim

The newest out-of-memory kill of a background job's processes in a sandbox.

Create an instance: `oom_claim = client.OomClaim`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `anonRssBytes` | `Integer` | The anonymous part of rssBytes. |
| `at` | `String` | When it was killed (to about a second). |
| `bootId` | `String` | The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart. |
| `cgroup` | `Boolean` | A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory. |
| `pid` | `Integer` |  |
| `process` | `String` | The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes. |
| `rssBytes` | `Integer` | Its resident memory when it was killed (anonymous, file and shared). |
| `uid` | `Integer` | The killed process's user ID, when the kernel logged it. |

#### Example: Create

```ruby
oom_claim = client.OomClaim.create({
  "machine_id" => "example_machine_id", # String
  "bootId" => "example_bootId", # String
  "cgroup" => true, # Boolean
})
```


### Operation

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

Create an instance: `operation = client.Operation`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` |  |
| `error` | `Object` |  |
| `forkInherited` | `Boolean` | On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. |
| `forkMade` | `String` | On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. |
| `id` | `String` |  |
| `machine` | `Object` | The sandbox as it is when `GET /v1/operations/{id}` is read. |
| `machineId` | `String` |  |
| `phase` | `String` | Free text progress, e.g. |
| `scheduledAt` | `String` | The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`. |
| `state` | `String` | `succeeded` and `failed` are terminal. |
| `trigger` | `String` | Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,… |
| `twin` | `Object` | On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size). |
| `type` | `String` |  |
| `updatedAt` | `String` |  |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the Operation record (raises on error).
operation = client.Operation.load({ "id" => "operation_id" })
```


### Org

A workspace (an org) you belong to, with its limits and this month's usage.

Create an instance: `org = client.Org`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `update(data)` | Update an existing entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `allowedSpecs` | `Array` | The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org). |
| `billing` | `Hash` | The org's Stripe subscription (docs/pricing.md); absent when it never had one. |
| `cardMissingAt` | `String` | Set while a workspace has no card on file. |
| `createdAt` | `String` |  |
| `disabledAt` | `String` | Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). |
| `id` | `String` |  |
| `kind` | `String` | `personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites. |
| `limits` | `Hash` |  |
| `name` | `String` |  |
| `personal` | `Boolean` | `kind` is `personal`. |
| `purgeAt` | `String` | Set on a disabled workspace: when its sandboxes and snapshots are deleted. |
| `role` | `String` | Your role in the org. |
| `tier` | `String` |  |
| `usage` | `Hash` | The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a… |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the Org record (raises on error).
org = client.Org.load({ "id" => "org_id" })
```

#### Example: List

```ruby
# list returns an Array of Org entities, one per record (raises on error).
org_list = client.Org.list
org_list.each { |item| puts item.data_get }
```


### Port

An HTTP port of a sandbox given an HTTPS URL, public or private.

Create an instance: `port = client.Port`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `create(data)` | Create a new entity with the given data. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `access` | `String` | `public`: anyone with the URL. |
| `address` | `String` | `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. |
| `createdAt` | `String` |  |
| `expiresAt` | `NilClass` | Always null (public ports do not expire); kept for older in-guest instabox-port agents. |
| `id` | `String` | The publication's ID; a new one after an unpublish, an access change or a token rotation. |
| `machineId` | `String` |  |
| `name` | `String` | Omitted: the current name, or "Port N" for a new port. |
| `port` | `Integer` | Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved. |
| `protocol` | `String` | `http`: an HTTPS URL. |
| `rotateToken` | `Boolean` | With a private port: a new token, returned in the response; connections that used the old one close. |
| `token` | `String` | A private port's token (`ibp_...`), only in the publish response that created or rotated it. |
| `tokenUrl` | `String` | `url` with `?_token=<token>`: the link to share. |
| `url` | `String` | `https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`. |

#### Example: List

```ruby
# list returns an Array of Port entities, one per record (raises on error).
port_list = client.Port.list
port_list.each { |item| puts item.data_get }
```

#### Example: Create

```ruby
port = client.Port.create({
  "machine_id" => "example_machine_id", # String
  "port" => 1, # Integer
})
```


### Process

A process in a sandbox, live or as last seen.

Create an instance: `process = client.Process`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `command` | `String` | The full command line. |
| `cpuPercent` | `Float` |  |
| `elapsedSeconds` | `Integer` |  |
| `memPercent` | `Float` |  |
| `pid` | `Integer` |  |
| `ppid` | `Integer` |  |
| `user` | `String` |  |

#### Example: List

```ruby
# list returns an Array of Process entities, one per record (raises on error).
process_list = client.Process.list({ "machine_id" => "example" })
process_list.each { |item| puts item.data_get }
```


### Secret

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

Create an instance: `secret = client.Secret`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` |  |
| `delivery` | `String` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `Array` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `id` | `String` | Stable identity retained by replacements; deletion and recreation makes a new ID. |
| `name` | `String` | A unique environment variable name within an org. |
| `orgId` | `String` |  |
| `size` | `Integer` | Raw value size in bytes. |
| `updatedAt` | `String` |  |
| `value` | `String` | UTF-8 text without NUL, at most 65536 bytes. |
| `version` | `Integer` |  |

#### Example: List

```ruby
# list returns an Array of Secret entities, one per record (raises on error).
secret_list = client.Secret.list({ "org_id" => "example" })
secret_list.each { |item| puts item.data_get }
```


### SecretImport

A batch of workspace secrets created or replaced in one call.

Create an instance: `secret_import = client.SecretImport`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `delivery` | `String` | Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). |
| `hosts` | `Array` | Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. |
| `items` | `Array` |  |
| `values` | `Hash` | Names and values to replace atomically; omitted names stay unchanged. |

#### Example: Create

```ruby
secret_import = client.SecretImport.create({
  "org_id" => "example_org_id", # String
  "delivery" => "example_delivery", # String
  "values" => {}, # Hash
})
```


### Snapshot

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

Create an instance: `snapshot = client.Snapshot`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` |  |
| `dataSizeBytes` | `Integer` | The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. |
| `defaultSpec` | `Object` | The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the… |
| `description` | `String` |  |
| `error` | `String` | Why a `failed` snapshot failed. |
| `exclusiveBytes` | `Integer` | No longer computed; servers leave it out. |
| `forFork` | `Boolean` | Saved to fork its source (`instabox fork`, when the native fork cannot run). |
| `guestUser` | `String` | The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another. |
| `id` | `String` | `sn_...` (`im_...` for older snapshots). |
| `name` | `String` | Unique among the org's live snapshots. |
| `orgId` | `String` | The org the snapshot belongs to (its source sandbox's). |
| `publishedAt` | `String` | When the visibility became community or official. |
| `publisherLogin` | `String` | Who shared or published it. |
| `rootOnly` | `Boolean` | Save the system files only, not the storage (`/data`). |
| `rootSizeBytes` | `Integer` | The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed. |
| `sizeLocked` | `Boolean` | True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`). |
| `sourceMachineId` | `String` |  |
| `sourceSnapshotSeq` | `Integer` | The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped. |
| `status` | `String` | `ready` can be used. |
| `template` | `Hash` |  |
| `visibility` | `String` | Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates). |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the Snapshot record (raises on error).
snapshot = client.Snapshot.load({ "id" => "snapshot_id" })
```

#### Example: List

```ruby
# list returns an Array of Snapshot entities, one per record (raises on error).
snapshot_list = client.Snapshot.list
snapshot_list.each { |item| puts item.data_get }
```

#### Example: Create

```ruby
snapshot = client.Snapshot.create({
  "machine_id" => "example_machine_id", # String
  "name" => "example_name", # String
})
```


### SshToken

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

Create an instance: `ssh_token = client.SshToken`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `create(data)` | Create a new entity with the given data. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `background` | `Boolean` | True for a background token. |
| `backgroundActive` | `Boolean` | True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake. |
| `command` | `String` | `ssh -p <port> <token>@<host>` (without `-p` on port 22). |
| `createdAt` | `String` |  |
| `expiresAt` | `String` | Absent: the token does not expire (`noExpiry`). |
| `host` | `String` | With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured). |
| `hostKeyFingerprint` | `String` | SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection. |
| `id` | `String` | Connection ID (`cn_…`) of the token's grant. |
| `machineId` | `String` |  |
| `moshCommand` | `String` | The same login with mosh: `mosh --ssh="ssh -p <port>" <token>@<host>` (`mosh <token>@<host>` on port 22). |
| `name` | `String` | Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. |
| `noExpiry` | `Boolean` | A token that works until it is revoked: the reply has no `expiresAt`. |
| `port` | `Integer` |  |
| `revokedAt` | `String` |  |
| `token` | `String` | `ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name. |
| `ttlSeconds` | `Integer` | Default 604800 (7 days), max 2592000 (30 days). |

#### Example: List

```ruby
# list returns an Array of SshToken entities, one per record (raises on error).
ssh_token_list = client.SshToken.list({ "machine_id" => "example" })
ssh_token_list.each { |item| puts item.data_get }
```

#### Example: Create

```ruby
ssh_token = client.SshToken.create({
  "machine_id" => "example_machine_id", # String
})
```


### Template

A template a sandbox can be created from.

Create an instance: `template = client.Template`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `arch` | `String` |  |
| `capabilities` | `Array` | `identity-reset`: its sandboxes can be snapshotted. |
| `creatable` | `Boolean` | Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. |
| `default` | `Boolean` | This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). |
| `defaultSpec` | `Hash` | A sandbox's size. |
| `description` | `String` |  |
| `digest` | `String` | sha256:<rootfs sha> |
| `gpu` | `Boolean` | A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template. |
| `gpuMode` | `String` | On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal). |
| `gpuTypes` | `Array` | On a GPU template, the GPU types a create from it may ask for. |
| `hidden` | `Boolean` | This template is no longer offered for new sandboxes: a create naming it is refused. |
| `id` | `String` |  |
| `kernel` | `String` | The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it. |
| `latest` | `Boolean` | This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id. |
| `minimumLease` | `Object` | On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest). |
| `os` | `String` | The template's guest OS. |
| `ownSize` | `Boolean` | This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes. |
| `pool` | `String` | Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit. |
| `preboot` | `Boolean` | New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`). |
| `prebootSpecs` | `Array` | The sizes `preboot` applies to. |
| `restricted` | `Boolean` | An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template). |
| `runtime` | `Hash` | Software baked into the template, e.g. |
| `sizes` | `Array` | A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s). |
| `staged` | `Boolean` | A new version on its way to the hosts: a create may name it with `templateVersion`. |
| `version` | `String` |  |

#### Example: List

```ruby
# list returns an Array of Template entities, one per record (raises on error).
template_list = client.Template.list
template_list.each { |item| puts item.data_get }
```


### UploadUrl

A short-lived signed URL that uploads one file into a sandbox.

Create an instance: `upload_url = client.UploadUrl`

#### Operations

| Method | Description |
| --- | --- |
| `create(data)` | Create a new entity with the given data. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `expiresAt` | `String` |  |
| `expiresInSeconds` | `Integer` | Lifetime; default 900. |
| `maxBytes` | `Integer` | The largest body the URL takes (5 GiB). |
| `method` | `String` |  |
| `mode` | `String` | Octal permissions, for example 0755 (default an existing file's, else 0644). |
| `parents` | `Boolean` | Create missing parent directories. |
| `path` | `String` | Absolute path of the file to write. |
| `url` | `String` | PUT the file's raw bytes here; it carries its own credential. |

#### Example: Create

```ruby
upload_url = client.UploadUrl.create({
  "machine_id" => "example_machine_id", # String
  "path" => "example_path", # String
})
```


### Usage

The account's storage use, limits, this month's cost and credit balance.

Create an instance: `usage = client.Usage`

#### Operations

| Method | Description |
| --- | --- |
| `load(match)` | Load a single entity by match criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `allocatedDiskGiB` | `Integer` | The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. |
| `computedAt` | `Object` | When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. |
| `cost` | `Object` | This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit… |
| `exclusiveBytes` | `Integer` | No longer computed: always 0. |
| `images` | `Integer` | Deprecated: `snapshots` (same value). |
| `limits` | `Hash` | Your limits. |
| `logicalBytes` | `Integer` | Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated). |
| `machines` | `Integer` | Your sandboxes, in any state. |
| `org` | `Object` | The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`. |
| `snapshots` | `Integer` | Your snapshots. |
| `storage` | `Object` | storedBytes by sandbox, from the same measurement (no longer updated). |
| `storedBytes` | `Integer` | What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`. |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the Usage record (raises on error).
usage = client.Usage.load()
```


### UsageMachine

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

Create an instance: `usage_machine = client.UsageMachine`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `computeUSD` | `Float` | vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox. |
| `deletedAt` | `String` | When the sandbox was deleted; absent for a live one. |
| `diskGiBSeconds` | `Integer` | Disk (`/data`) size times the seconds the sandbox existed at that size in the window. |
| `diskUSD` | `Float` | That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan. |
| `egressBytes` | `Integer` | Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`. |
| `egressUSD` | `Float` | Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox. |
| `free` | `Boolean` | A free sandbox; its compute, disk and egress are not billed. |
| `gpuSeconds` | `Integer` | GPUs times running seconds in the window; absent without GPUs. |
| `gpuType` | `String` | Their GPU type; absent without one. |
| `gpuUSD` | `Float` | Its GPU time at the type's price per GPU-hour; absent without GPUs. |
| `gpus` | `Integer` | The sandbox's GPUs; absent without one. |
| `id` | `String` |  |
| `memGiBSeconds` | `Float` | Memory GiB times running seconds. |
| `metadata` | `Hash` | The sandbox's metadata; `{}` without any. |
| `name` | `Object` | The sandbox's name; null for a sandbox since moved to another workspace. |
| `runningSeconds` | `Integer` | Seconds the sandbox was running in the window. |
| `vcpuSeconds` | `Integer` | vCPUs times running seconds. |

#### Example: List

```ruby
# list returns an Array of UsageMachine entities, one per record (raises on error).
usage_machine_list = client.UsageMachine.list
usage_machine_list.each { |item| puts item.data_get }
```


### Webhook

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

Create an instance: `webhook = client.Webhook`

#### Operations

| Method | Description |
| --- | --- |
| `list(match)` | List entities matching the criteria. |
| `load(match)` | Load a single entity by match criteria. |
| `create(data)` | Create a new entity with the given data. |
| `update(data)` | Update an existing entity. |
| `remove(match)` | Remove the matching entity. |

#### Fields

| Field | Type | Description |
| --- | --- | --- |
| `createdAt` | `String` |  |
| `description` | `String` |  |
| `disabledReason` | `String` | Why the server disabled it: every attempt failed for 5 days. |
| `enabled` | `Boolean` |  |
| `events` | `Array` |  |
| `failingSince` | `String` | The first failed attempt since the last success. |
| `id` | `String` |  |
| `orgId` | `String` |  |
| `secret` | `String` | The signing secret (`whsec_` + base64 key), only in the responses of create and rotate. |
| `updatedAt` | `String` |  |
| `url` | `String` |  |

#### Example: Load

```ruby
# load returns the ENTITY — call data_get for the Webhook record (raises on error).
webhook = client.Webhook.load({ "id" => "webhook_id", "org_id" => "org_id" })
```

#### Example: List

```ruby
# list returns an Array of Webhook entities, one per record (raises on error).
webhook_list = client.Webhook.list({ "org_id" => "example" })
webhook_list.each { |item| puts item.data_get }
```

#### Example: Create

```ruby
webhook = client.Webhook.create({
  "org_id" => "example_org_id", # String
  "events" => [], # Array
  "url" => "example_url", # String
})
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

Features are the extension mechanism. A feature is a Ruby class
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

### Data as hashes

The Ruby SDK uses plain Ruby hashes throughout rather than typed
objects. This mirrors the dynamic nature of the API and keeps the
SDK flexible: code that works with the hashes needs no regeneration
when the API schema changes. The typed models in
`Instabox_types.rb` follow the schema only when the SDK is
regenerated.

The entity classes and the typed models are declared under the
`Instabox` module, and the vendored struct library is
`InstaboxStruct`, so SDKs generated for different APIs load
into one process side by side.

Use `Helpers.to_map()` to safely validate that a value is a hash.

### Module structure

```
rb/
├── Instabox_sdk.rb       -- Main SDK module
├── config.rb                  -- Configuration
├── schema.rb                  -- Generated option + entity specs
├── features.rb                -- Feature factory
├── core/                      -- Core types and context
├── entity/                    -- Entity implementations
├── feature/                   -- Feature implementations
├── utility/                   -- Utility functions and struct library
└── test/                      -- Test suites
```

The main module (`Instabox_sdk`) exports the SDK class
and test helper. Import entity or utility modules directly only
when needed.

### Entity state

Entity instances are stateful. After a successful `list`, the entity
stores the returned data and match criteria internally.

```ruby
gpuqueue = client.GpuQueue
gpuqueue.list()

# gpuqueue.data_get now returns the gpuqueue data from the last list
# gpuqueue.match_get returns the last match criteria
```

Call `make` to create a fresh instance with the same configuration
but no stored state.

### Direct vs entity access

The entity interface handles URL construction, parameter placement,
and response parsing automatically. Use it for the operations each
entity declares.

`direct` gives full control over the HTTP request. Use it for
non-standard endpoints, bulk operations, or any path not modelled as
an entity. `prepare` builds the request without sending it — useful
for debugging or custom transport.


## Full Reference

See [REFERENCE.md](REFERENCE.md) for complete API reference
documentation including all method signatures, entity field schemas,
and detailed usage examples.
