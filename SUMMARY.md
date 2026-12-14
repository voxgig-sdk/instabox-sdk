# InstaBox API

InstaBox runs cloud sandboxes for AI agents: Linux machines that keep their files and installed software between sessions, which an agent or a program creates, runs commands in and reads files from through an API. This SDK covers the part of InstaBox&#39;s API that an InstaBox API key can call.

## Start here

This guide introduces the API, the client libraries, and the companion tools in this repository. Start with the API capabilities, choose a client for your application, and use the linked reference when you need exact request and response details.

The selected API surface contains 38 entities and 102 HTTP routes. There are 10 SDK targets and 2 companion tools.

An entity groups related API operations. An operation can have several routes with different inputs or authentication requirements. The SDK exposes the entity and its operations using the conventions of the selected language.

## What the API provides

### [ActivityLease](docs/api/activity_lease.html)

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

Results: Lease released or already absent.; Task lease created or renewed.

SDK operations: `remove`, `update`.

Key fields to recognise:

- `ttlSeconds`: 30-3600 seconds; 0 or absent uses 300.

### [App](docs/api/app.html)

The preparation status of the app a sandbox runs (null when it runs none).

Results: Get app preparation status.

SDK operations: `load`.

### [AppTemplate](docs/api/app_template.html)

A released app template the workspace can give a sandbox&#39;s app.

Results: List released app templates for the workspace.

SDK operations: `list`.

### [Delivery](docs/api/delivery.html)

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

Results: A page of deliveries.; Queued for one more attempt.

SDK operations: `list`, `update`.

Key fields to recognise:

- `nextAttemptAt`: Pending only.
- `payload`: The body of every webhook request. Requests are signed per Standard Webhooks: `webhook-id` (the event ID: deduplicate on it), `webhook-timestamp` (Unix seconds) and `webhook-signature` (`v1,&lt;base64 HMAC-SHA256 of &quot;&lt;id&gt;.&lt;timestamp&gt;.&lt;body&gt;&quot;&gt;`, space separated when two secrets sign).
- `retryable`: Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 `operation_conflict` otherwise).

### [ExecHistoryEntry](docs/api/exec_history_entry.html)

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

Results: A page of commands.; The command.

SDK operations: `list`, `load`.

Key fields to recognise:

- `command`: The request&#39;s `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes.
- `cwd`: The request&#39;s `cwd` (absent: HOME).
- `exitCode`: The `ExecResult`&#39;s exit code; -1 for `lost`, `cancelled` and `unreachable`.
- `id`: Command ID (`ex_…`).
- `outputTruncated`: The stored output is cut: the history keeps the first 64 KiB of each stream.

### [Export](docs/api/export.html)

An archive of a sandbox&#39;s or a snapshot&#39;s /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

Results: The source&#39;s open export.; A new export, queued.; The export.; The whole archive.; The archive from the requested range on.

SDK operations: `create`, `load`.

Key fields to recognise:

- `bytes`: The archive&#39;s size, once ready.
- `expiresAt`: When a ready archive is deleted, 7 days after it was built and never after the workspace&#39;s data.
- `fileName`: The archive&#39;s download name: `&lt;name&gt;-data-&lt;date&gt;.tar.gz`.
- `id`: `exp_...`
- `name`: The sandbox&#39;s or snapshot&#39;s name when the export was asked for.

### [ExportSource](docs/api/export_source.html)

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

Results: The sources, sandboxes first, oldest first.

SDK operations: `list`.

Key fields to recognise:

- `dataSizeBytes`: The size of its `/data` disk.
- `export`: A `.tar.gz` of a sandbox&#39;s or a snapshot&#39;s `/data` disk (home and workspace), built from the disk&#39;s saved copy while its workspace is paused or disabled. Exactly one of `machineId` and `snapshotId` is set.
- `exportable`: True while the workspace is paused for a failed payment or disabled: exports can be asked for.
- `id`: `exp_...`
- `name`: The sandbox&#39;s or snapshot&#39;s name when the export was asked for.

### [FeedbackReport](docs/api/feedback_report.html)

A feedback report, filed with the account&#39;s support ticket.

Results: Received.

SDK operations: `create`.

### [File](docs/api/file.html)

A file or directory in a running sandbox, or in a snapshot. list reads a directory&#39;s entries, load reads a path whole (a file&#39;s text, up to 256 KiB), and update writes a file&#39;s bytes.

Results: The file or directory.; An existing file was replaced.; The file was created.

SDK operations: `list`, `load`, `update`.

Key fields to recognise:

- `binary`: The file is not UTF-8 text; content is empty.
- `content`: A text file&#39;s content (UTF-8).
- `created`: The file is new (201); false when it replaced one (200).
- `entries`: A directory&#39;s entries, directories first, then by name.
- `mode`: As ls -l, for example drwxr-xr-x.

### [GithubJob](docs/api/github_job.html)

A GitHub Actions job run on a workspace&#39;s CI sandboxes, with its state, its wait and its outcome.

Results: The jobs.; The job.

SDK operations: `list`, `load`.

Key fields to recognise:

- `actor`: The GitHub login that triggered its run; left out for a job recorded before it was.
- `branch`: Its run&#39;s head branch; left out for a job recorded before it was.
- `commit`: Its run&#39;s head commit SHA; left out for a job recorded before it was.
- `completionSource`: How instabox learned the job completed: webhook (GitHub&#39;s completed event), `runner_gone` (GitHub removed its runner and answered the job ended), `runner_gone_timeout` (GitHub removed its runner but still had the job running after instabox waited 5 minutes; the box was deleted anyway), `github_api` (GitHub&#39;s job API answered the job ended: a runner-pool job, or one whose completed event never came because its box is gone or GitHub refuses instabox its runner) or `access_lost` (GitHub refused instabox the job for 5 minutes, as after its repository is removed from the instabox GitHub App or the App is suspended or uninstalled; instabox ended it without GitHub&#39;s result and deleted its box). Left out before it completes and for jobs completed before it was recorded.
- `conclusion`: GitHub&#39;s conclusion once completed: success, failure, cancelled...

### [GithubJobStat](docs/api/github_job_stat.html)

Statistics of a workspace&#39;s GitHub Actions jobs over the last seven days or a chosen range.

Results: The stats.

SDK operations: `load`.

Key fields to recognise:

- `buckets`: With step: every step from, oldest first.
- `bySize`: Each size with jobs, small to large.
- `days`: How many days, today included.
- `jobs`: Jobs queued.
- `passed`: Of those, jobs with conclusion `success`.

### [GpuQueue](docs/api/gpu_queue.html)

A request waiting in the queue for a GPU sandbox; remove cancels it.

Results: A page of entries; `nextCursor` is absent on the last page.; The entry, cancelled.; The entry, still dispatched with `cancelling` until its start ends.

SDK operations: `list`, `remove`.

Key fields to recognise:

- `cancelling`: As in `MachineQueue`.
- `kind`: As in `MachineQueue`.
- `machineName`: The sandbox&#39;s name; absent once it is deleted.
- `position`: As in `MachineQueue`; absent unless queued.
- `reason`: Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal&#39;s error code.

### [Identity](docs/api/identity.html)

A workspace&#39;s machine identity, which its sandboxes can be given. update creates or replaces one by name.

Results: Identities ordered by name.; Deleted.; Replaced.; Created.

SDK operations: `list`, `remove`, `update`.

Key fields to recognise:

- `audience`: The tokens&#39; aud claim.
- `claimMetadata`: Sandbox metadata keys copied into the token&#39;s md claim.
- `header`: The request header that carries the token (default Instabox-Machine-Identity).
- `hosts`: Exact host names (no wildcard, IP or port) of the service&#39;s own API the proxy adds the token to, lowercase and sorted.
- `name`: A machine identity&#39;s name, unique within an org.

### [Invite](docs/api/invite.html)

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

Results: The new invite.; The invite, emailed.; The invites; their codes are never returned.; The revoked invite.

SDK operations: `create`, `list`, `remove`.

Key fields to recognise:

- `email`: Where the invite was emailed, lowercased. Absent: a code with no recipient.
- `role`: The role the invitee joins with (default member).

### [InviteCode](docs/api/invite_code.html)

A paid workspace&#39;s invite code for people outside it; the regenerate action replaces it with a new code.

Results: The workspace&#39;s code and who joined with it.; The new code, and who joined with any of the workspace&#39;s codes.

SDK operations: `load`, `update`.

Key fields to recognise:

- `code`: The code to hand out.
- `maxUses`: How many people the workspace&#39;s codes let in together.
- `redeemers`: Who joined with any of the workspace&#39;s codes and when, oldest first.
- `state`: `used`: nobody else can join with it.
- `useCount`: How many people joined with any of the workspace&#39;s codes.

### [MacQueue](docs/api/mac_queue.html)

A request waiting for a Mac sandbox; remove cancels it.

Results: The wait is cancelled.

SDK operations: `remove`.

### [Machine](docs/api/machine.html)

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

Results: Certificate issued.; The fork&#39;s create operation.; The mutation was accepted (or replayed for the same idempotency key). Poll the operation.; Connection admission; reconnects should request a new ticket.; Grant private access to the running app.; Retry preparation of a failed app.; The desktop&#39;s state.; The link.; The command ran (whatever its exit code).; Command and sandbox-local credential installed.; Running machine; activity recorded.; A page of sandboxes. `nextCursor` is null on the last page.; The sandbox.; Connection info.; The filesystems.; The usage.; Revoked.; Tokens revoked.; The sandbox, updated.

SDK operations: `create`, `list`, `load`, `remove`, `update`.

Key fields to recognise:

- `abuseLock`: With cooldownReason: what the owner is told about the pause behind the lock. Absent when cooldownReason is.
- `acceptMinimumLease`: Accepts the Mac lease of a macOS sandbox (the template&#39;s `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does.
- `appServices`: Optional services to start for the selected app template.
- `appTemplateId`: A released app template from the Dashboard catalog.
- `apply`: `restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation.

### [MachineIdentity](docs/api/machine_identity.html)

Which of the workspace&#39;s machine identities a sandbox uses.

Results: The selection, the selected identities and the state.; The saved selection and its state.

SDK operations: `load`, `update`.

Key fields to recognise:

- `state`: none: no selection. disabled: machine identity is off for the org. inactive: the sandbox&#39;s proxy does not run now (stopped or suspended). pending: the proxy has not applied the current selection yet; it renews within seconds. `unsupported_host`: the sandbox&#39;s host cannot add the header. active: the proxy adds the header.

### [MachineLog](docs/api/machine_log.html)

A sandbox&#39;s serial console log and its recent operations, to see why it did not boot or cannot be reached.

Results: The log.

SDK operations: `load`.

Key fields to recognise:

- `console`: Console output: the last `tail` lines, or with `after`, the output written since that cursor. Empty when there is none or with `consoleUnavailable`.
- `consoleReset`: `after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing. A rotation the kept copy covers carries on without it. Absent when false.
- `consoleTruncated`: There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`. Absent when false and with `after`.
- `consoleUnavailable`: Why there is no console output, for example the sandbox&#39;s disks are in storage or its host is not answering. Absent when the console was read.
- `cursor`: Where `console` ends; pass it as `after` to read only newer output.

### [MachineMetric](docs/api/machine_metric.html)

A sample of a sandbox&#39;s CPU, memory, network and disk use, taken every 30 seconds.

Results: The samples.

SDK operations: `list`.

Key fields to recognise:

- `cpuCount`: vCPUs.
- `cpuUsedPct`: CPU time used over the sandbox&#39;s vCPUs, 0-100.
- `diskReadBytesPerSec`: Storage reads, bytes per second over 90 s. Absent where the host does not report them yet.
- `diskTotal`: Disk (`/data`) size; the root filesystem is not counted.
- `diskUsed`: `/data`&#39;s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise. `disk` on the response has both filesystems.

### [MachineSecret](docs/api/machine_secret.html)

A sandbox&#39;s selection of workspace secrets and their delivery status; create delivers them again.

Results: Current delivery status. Check proxy and guest independently.; Current selections, effective Secret metadata and delivery status.; Saved selections and their current delivery status.

SDK operations: `create`, `load`, `update`.

Key fields to recognise:

- `directSecrets`: Direct references (names and paths, never values), envSecrets included.
- `envSecrets`: Direct references that are exactly the same-name shorthand (&#123;secret X, env X&#125;, no file). Renamed and file references appear only in directSecrets.
- `guest`: Managed environment and public CA installation. This does not prove existing processes reloaded values. Removing env access cannot remove values already copied into process memory, files, or snapshots.
- `items`: Effective selected Secrets, including proxy all. Metadata only.
- `proxy`: Last node acknowledgement, not continuous health. Policies expire within 60 seconds unless renewed. Revocation is pending until applied or the previous lease expires. Already admitted streams may finish.

### [MachineVault](docs/api/machine_vault.html)

What the Vault writes into a sandbox; update writes the current items into it now.

Results: The machine&#39;s Vault.; The write&#39;s record (`error` set when the guest refused it).

SDK operations: `load`, `update`.

Key fields to recognise:

- `applied`: The last write into the machine; null: none yet.
- `at`: When it happened, for a stop the platform found (a sandbox&#39;s `lastError` with code `host_oom`, `vmm_crashed` or `guest_reboot_loop`; `hint` says what to do). The next successful start clears the error. Absent otherwise and from older servers.
- `enabled`: The machine takes the Vault.
- `env`: The variables exported.
- `error`: Why the write failed, when it did.

### [Me](docs/api/me.html)

The account the key belongs to, with the sandbox sizes it gets.

Results: The user.

SDK operations: `load`.

Key fields to recognise:

- `activated`: This account passed the invite gate (admins always have). When `inviteRequired` and not `activated`, every route but this one, `POST /v1/invites/redeem` and `POST /v1/auth/logout` answers `403 invite_required`.
- `admin`: The user is an admin and may use the admin-only endpoints (`/v1/admin`).
- `adminUrl`: Admins only: the origin of the admin console when it has its own (the server&#39;s `adminUrl`). Absent, the console is `/admin/` on the dashboard&#39;s origin.
- `allowedSpecs`: The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template&#39;s). The first is the server&#39;s `limits.machineSpec` (4 vCPUs and 8 GiB memory by default), what a create naming no size gets; the others are your plan&#39;s (Pro: 2/4, 4/8, 8/16; Builder: 2/4 up to 16/32; Team and Enterprise: 2/4 up to 32/64) and sizes an admin granted you, picked by naming their `vcpus` and `memMiB` on create. Any other size is refused with `spec_not_allowed`, admins included.
- `alwaysOnAllowed`: Whether 0 (off) is a choice too, on `org`&#39;s plan (the personal org&#39;s for a sign-in session). A sandbox in another org follows that org&#39;s plan: see its `workspaces` entry&#39;s `alwaysOnAllowed`.

### [Member](docs/api/member.html)

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

Results: The members.; Removed.; Changed.

SDK operations: `list`, `remove`, `update`.

Key fields to recognise:

- `createdAt`: When they joined.
- `email`: Verified email, when available.

### [OomClaim](docs/api/oom_claim.html)

The newest out-of-memory kill of a background job&#39;s processes in a sandbox.

Results: The kill, if any.

SDK operations: `create`.

Key fields to recognise:

- `anonRssBytes`: The anonymous part of rssBytes.
- `at`: When it was killed (to about a second).
- `bootId`: The sandbox boot the job ran in (/proc/sys/kernel/random/`boot_id`): only that boot&#39;s kills are returned, since session scope names repeat after a restart.
- `cgroup`: A memory cgroup&#39;s limit killed it (a container, a unit&#39;s MemoryMax), not the sandbox running out of memory.
- `process`: The killed process&#39;s name: its comm (at most 15 bytes from the kernel), capped at 64 bytes.

### [Operation](docs/api/operation.html)

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

Results: The operation.

SDK operations: `load`.

Key fields to recognise:

- `forkInherited`: On the answer to `POST /v1/machines/&#123;id&#125;/fork`: the control host that took it keeps the source&#39;s delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`. Absent: a host from before that (during a rolling control deploy), which gave the fork its defaults with only the request&#39;s `metadata` and `deleteAfterSeconds`; set the idle auto-suspend and max run with `PATCH /v1/machines/&#123;id&#125;`.
- `forkMade`: On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made. `source_host`: on its source&#39;s host; `stored_disks`: on another host, from the stopped source&#39;s stored disks; `live_save`: on another host, from the running source&#39;s disks saved live.
- `id`: `ibapp_...`
- `machine`: The sandbox as it is when `GET /v1/operations/&#123;id&#125;` is read. Included when the operation `succeeded`, the sandbox still exists, and the caller may read sandboxes (`machines:read` for API keys). Later operations can change it; it is not a record of the state at completion. Absent otherwise, and from older servers.
- `phase`: Free text progress, for example scheduling, booting, `waiting_ready`, snapshotting.

### [Org](docs/api/org.html)

A workspace (an org) you belong to, with its limits and this month&#39;s usage.

Results: Your orgs, with your role in each.; The org.

SDK operations: `list`, `load`, `update`.

Key fields to recognise:

- `allowedSpecs`: The sizes that may be created in the org, the default first (its plan&#39;s, then any an admin granted the org).
- `billing`: The org&#39;s Stripe subscription (docs/pricing.md); absent when it never had one.
- `cardMissingAt`: Set while a workspace has no card on file. On the free tier its sandboxes then answer `402 payment_method_required` and running ones are paused (`trigger: payment_method`); they run again once one is added (`POST /v1/orgs/&#123;id&#125;/billing/checkout` with no tier, or the portal).
- `disabledAt`: Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out). Its sandboxes answer `402 subscription_required`; they and its snapshots are deleted 30 days later unless it subscribes again.
- `kind`: `personal`: the account&#39;s own org, made when it signed up, on any tier but with no other members: it takes no invites. `workspace`: an org to share, on any tier; on the free tier it needs a card on file and has up to `limits.maxMembers` members.

### [Port](docs/api/port.html)

An HTTP port of a sandbox given an HTTPS URL, public or private.

Results: The port was already published; its name, access or token is updated when asked.; Port published.; Public ports and server availability.; Public ports, by sandbox (oldest first) and port.; Port unpublished.

SDK operations: `create`, `list`, `remove`.

Key fields to recognise:

- `access`: `public`: anyone with the URL. `private`: only requests that carry the port&#39;s token (`_token` query parameter once, the cookie it sets, or `Authorization: Bearer`).
- `address`: `tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI. psql: `host=&lt;host&gt; port=&lt;port&gt; sslmode=require`.
- `expiresAt`: Always null (public ports do not expire); kept for older in-guest instabox-port agents.
- `id`: The publication&#39;s ID; a new one after an unpublish, an access change or a token rotation. The URL does not change.
- `name`: Omitted: the current name, or &quot;Port N&quot; for a new port.

### [Process](docs/api/process.html)

A process in a sandbox, live or as last seen.

Results: The process list.

SDK operations: `list`.

Key fields to recognise:

- `command`: The full command line.

### [Secret](docs/api/secret.html)

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

Results: Secrets ordered by name.; Deleted; runtime reconciliation is pending.; Replaced; reconciliation is pending.; Created; reconciliation is pending.

SDK operations: `list`, `remove`, `update`.

Key fields to recognise:

- `delivery`: Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). Env supplies the real value, including credentials needed by native database clients. Unsupported traffic never falls back from proxy to env.
- `hosts`: Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. Required for proxy delivery: omitted or empty is 400. No scheme, port, path, partial wildcard, IP literal, or local hostname. Destination checks also reject private and restricted resolved addresses. This scopes credential use, not all sandbox network access.
- `id`: Stable identity retained by replacements; deletion and recreation makes a new ID.
- `name`: A unique environment variable name within an org. The names a sandbox&#39;s env reserves are reserved (shell variables such as PATH, HOME, `BASH_ENV`, ENV and IFS, session and trust-store variables, and `INSTABOX_` and `SSH_` prefixes). A Secret saved under a name before it was reserved is not delivered: the machine&#39;s guest status names it.
- `size`: Raw value size in bytes.

### [SecretImport](docs/api/secret_import.html)

A batch of workspace secrets created or replaced in one call.

Results: Metadata of the imported Secrets, ordered by name.

SDK operations: `create`.

Key fields to recognise:

- `delivery`: Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). Env supplies the real value, including credentials needed by native database clients. Unsupported traffic never falls back from proxy to env.
- `hosts`: Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. Required for proxy delivery: omitted or empty is 400. No scheme, port, path, partial wildcard, IP literal, or local hostname. Destination checks also reject private and restricted resolved addresses. This scopes credential use, not all sandbox network access.
- `values`: Names and values to replace atomically; omitted names stay unchanged.

### [Snapshot](docs/api/snapshot.html)

A saved copy of a sandbox&#39;s system files and storage, to create or restore sandboxes from.

Results: The snapshot (of a stopped sandbox).; The snapshot, pending (of a running sandbox, saved live).; The snapshots of your orgs, oldest first.; The snapshot.; Deleted.

SDK operations: `create`, `list`, `load`, `remove`.

Key fields to recognise:

- `dataSizeBytes`: The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots. Sandboxes created from it get at least this much storage.
- `defaultSpec`: The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the default size (`limits.machineSpec`, 4 vCPU / 8 GiB on `api.instabox.sh`), a pool template&#39;s snapshot its `defaultSpec`; a GPU snapshot: its GPU type&#39;s size for the count, which a create may change with `gpu`. Plus the storage (`/data`) and system disk sizes the snapshot was saved with, which a created sandbox gets at least. Absent when its template is unknown.
- `error`: Why a `failed` snapshot failed.
- `exclusiveBytes`: No longer computed; servers leave it out. (Was the stored bytes only this snapshot references.)
- `forFork`: Saved to fork its source (`instabox fork`, when the native fork cannot run).

### [SshToken](docs/api/ssh_token.html)

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox&#39;s remove with the action `ssh_tokens` revokes them all.

Results: Token issued.; SSH token metadata, newest first.; Token revoked.

SDK operations: `create`, `list`, `remove`.

Key fields to recognise:

- `background`: True for a background token. A server that does not support `background` leaves it out and makes an ordinary token.
- `backgroundActive`: True when instabox applies background tokens to this sandbox now, so this token&#39;s connections do not wake it or keep it awake. Absent with `background`: the token is kept as a background one but behaves as an ordinary one now. An operator setting, so it can change after this reply.
- `command`: `ssh -p &lt;port&gt; &lt;token&gt;@&lt;host&gt;` (without `-p` on port 22).
- `expiresAt`: Absent: the token does not expire (`noExpiry`).
- `host`: With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured).

### [Template](docs/api/template.html)

A template a sandbox can be created from.

Results: Templates.

SDK operations: `list`.

Key fields to recognise:

- `capabilities`: `identity-reset`: its sandboxes can be snapshotted. `root-grow`: an admin can grow its sandboxes&#39; sizes. `orca`: its sandboxes run an Orca runtime (`POST /v1/machines/&#123;id&#125;/orca-connections`). `activity`: it ships activity probes for its agents, so pausing when idle (`autoSuspendAfterSeconds`) sees them working; without it, terminal and CPU activity alone count.
- `creatable`: Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`. The org&#39;s plan may still refuse a creatable one (`403 template_not_allowed`; the free plan creates from agent-browser, android, omarchy or ci only). Absent on servers older than this field: use `!hidden`.
- `default`: This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser). Absent on servers older than this field.
- `defaultSpec`: A sandbox&#39;s size.
- `digest`: sha256:&lt;rootfs sha&gt;

### [UploadUrl](docs/api/upload_url.html)

A short-lived signed URL that uploads one file into a sandbox.

Results: The upload URL.

SDK operations: `create`.

Key fields to recognise:

- `expiresInSeconds`: Lifetime; default 900.
- `maxBytes`: The largest body the URL takes (5 GiB).
- `mode`: Octal permissions, for example 0755 (default an existing file&#39;s, else 0644).
- `parents`: Create missing parent directories.
- `path`: Absolute path of the file to write.

### [Usage](docs/api/usage.html)

The account&#39;s storage use, limits, this month&#39;s cost and credit balance.

Results: Usage as of `computedAt`, and the limits.

SDK operations: `load`.

Key fields to recognise:

- `allocatedDiskGiB`: The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on. Absent from older servers.
- `computedAt`: When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed. They are no longer updated: the scheduled measurement is off, so they are the last ones computed and may be stale, including nonzero for an org that has deleted everything since. An org never measured that stores nothing reads 0 as of now; null for an org with stored data that was never measured. Read `allocatedDiskGiB` instead.
- `cost`: This calendar month&#39;s (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit balance (`creditsUSD`, `creditsExpireAt`). The same figures as `usage` on `GET /v1/orgs/&#123;id&#125;`. A free sandbox is never billed, so a free month is `0`. Absent from older servers.
- `exclusiveBytes`: No longer computed: always 0. (Was the part of storedBytes no other org shares.)
- `images`: Deprecated: `snapshots` (same value).

### [UsageMachine](docs/api/usage_machine.html)

One sandbox&#39;s compute, disk and egress use and list price over a time window, deleted sandboxes included.

Results: One page of the sandboxes, and how many there are.

SDK operations: `list`.

Key fields to recognise:

- `computeUSD`: vCPU and memory at list prices, before the plan&#39;s allowance; 0 for a free sandbox.
- `deletedAt`: When the sandbox was deleted; absent for a live one.
- `diskGiBSeconds`: Disk (`/data`) size times the seconds the sandbox existed at that size in the window.
- `diskUSD`: That disk at the list price per GiB-hour, before the plan&#39;s included disk; 0 for a free sandbox and on the free plan.
- `egressBytes`: Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`.

### [Webhook](docs/api/webhook.html)

A workspace&#39;s webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

Results: Rotated; `secret` is set.; Queued.; Created; `secret` is set.; Endpoints, oldest first, with the event types and the endpoint limit.; The endpoint (never its secret).; Deleted.; Updated.

SDK operations: `create`, `list`, `load`, `remove`, `update`.

Key fields to recognise:

- `disabledReason`: Why the server disabled it: every attempt failed for 5 days. Absent when an admin did, or it is enabled.
- `failingSince`: The first failed attempt since the last success.
- `secret`: The signing secret (`whsec_` + base64 key), only in the responses of create and rotate.

### Route map

Use this map to locate a capability. Consult the entity reference before supplying request data; routes for the same operation can require different fields.

| Entity | SDK operation | HTTP route | Authentication |
| --- | --- | --- | --- |
| [ActivityLease](docs/api/activity_lease.html) | `remove` | `DELETE /v1/machines/{id}/activity-leases/{leaseID}` | Required |
| [ActivityLease](docs/api/activity_lease.html) | `update` | `PUT /v1/machines/{id}/activity-leases/{leaseID}` | Required |
| [App](docs/api/app.html) | `load` | `GET /v1/machines/{id}/app` | Required |
| [AppTemplate](docs/api/app_template.html) | `list` | `GET /v1/app-templates` | Required |
| [Delivery](docs/api/delivery.html) | `list` | `GET /v1/orgs/{id}/webhooks/{webhookId}/deliveries` | Required |
| [Delivery](docs/api/delivery.html) | `update` | `POST /v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry` | Required |
| [ExecHistoryEntry](docs/api/exec_history_entry.html) | `list` | `GET /v1/machines/{id}/history` | Required |
| [ExecHistoryEntry](docs/api/exec_history_entry.html) | `load` | `GET /v1/machines/{id}/history/{execId}` | Required |
| [Export](docs/api/export.html) | `create` | `POST /v1/orgs/{id}/exports` | Required |
| [Export](docs/api/export.html) | `load` | `GET /v1/exports/{id}` | Required |
| [Export](docs/api/export.html) | `load` | `GET /v1/exports/{id}/download` | Required |
| [ExportSource](docs/api/export_source.html) | `list` | `GET /v1/orgs/{id}/exports` | Required |
| [FeedbackReport](docs/api/feedback_report.html) | `create` | `POST /v1/feedback` | Required |
| [File](docs/api/file.html) | `list` | `GET /v1/machines/{id}/files` | Required |
| [File](docs/api/file.html) | `list` | `GET /v1/snapshots/{id}/files` | Required |
| [File](docs/api/file.html) | `load` | `GET /v1/machines/{id}/files` | Required |
| [File](docs/api/file.html) | `update` | `PUT /v1/machines/{id}/files` | Not required |
| [GithubJob](docs/api/github_job.html) | `list` | `GET /v1/orgs/{id}/github/jobs` | Required |
| [GithubJob](docs/api/github_job.html) | `load` | `GET /v1/orgs/{id}/github/jobs/{job}` | Required |
| [GithubJobStat](docs/api/github_job_stat.html) | `load` | `GET /v1/orgs/{id}/github/stats` | Required |
| [GpuQueue](docs/api/gpu_queue.html) | `list` | `GET /v1/gpu-queue` | Required |
| [GpuQueue](docs/api/gpu_queue.html) | `remove` | `DELETE /v1/gpu-queue/{id}` | Required |
| [Identity](docs/api/identity.html) | `list` | `GET /v1/orgs/{id}/identities` | Required |
| [Identity](docs/api/identity.html) | `remove` | `DELETE /v1/orgs/{id}/identities/{name}` | Required |
| [Identity](docs/api/identity.html) | `update` | `PUT /v1/orgs/{id}/identities/{name}` | Required |
| [Invite](docs/api/invite.html) | `create` | `POST /v1/orgs/{id}/invites/{inviteId}/resend` | Required |
| [Invite](docs/api/invite.html) | `create` | `POST /v1/orgs/{id}/invites` | Required |
| [Invite](docs/api/invite.html) | `list` | `GET /v1/orgs/{id}/invites` | Required |
| [Invite](docs/api/invite.html) | `remove` | `DELETE /v1/orgs/{id}/invites/{inviteId}` | Required |
| [InviteCode](docs/api/invite_code.html) | `load` | `GET /v1/orgs/{id}/invite-code` | Required |
| [InviteCode](docs/api/invite_code.html) | `update` | `POST /v1/orgs/{id}/invite-code/regenerate` | Required |
| [MacQueue](docs/api/mac_queue.html) | `remove` | `DELETE /v1/mac-queue/{id}` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/connections` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/fork` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/restore` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/resume` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/start` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/stop` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/suspend` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/access` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/app/open` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/app/retry` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/desktop` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/desktop/stream` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/exec` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/port-agent` | Required |
| [Machine](docs/api/machine.html) | `create` | `POST /v1/machines/{id}/wake` | Required |
| [Machine](docs/api/machine.html) | `list` | `GET /v1/machines` | Required |
| [Machine](docs/api/machine.html) | `load` | `GET /v1/machines/{id}` | Required |
| [Machine](docs/api/machine.html) | `load` | `GET /v1/machines/{id}/connection-info` | Required |
| [Machine](docs/api/machine.html) | `load` | `GET /v1/machines/{id}/disk` | Required |
| [Machine](docs/api/machine.html) | `load` | `GET /v1/machines/{id}/usage` | Required |
| [Machine](docs/api/machine.html) | `remove` | `DELETE /v1/machines/{id}` | Required |
| [Machine](docs/api/machine.html) | `remove` | `DELETE /v1/machines/{id}/desktop/stream` | Required |
| [Machine](docs/api/machine.html) | `remove` | `DELETE /v1/machines/{id}/ssh-tokens` | Required |
| [Machine](docs/api/machine.html) | `update` | `PATCH /v1/machines/{id}` | Required |
| [MachineIdentity](docs/api/machine_identity.html) | `load` | `GET /v1/machines/{id}/identities` | Required |
| [MachineIdentity](docs/api/machine_identity.html) | `update` | `PUT /v1/machines/{id}/identities` | Required |
| [MachineLog](docs/api/machine_log.html) | `load` | `GET /v1/machines/{id}/logs` | Required |
| [MachineMetric](docs/api/machine_metric.html) | `list` | `GET /v1/machines/{id}/metrics` | Required |
| [MachineSecret](docs/api/machine_secret.html) | `create` | `POST /v1/machines/{id}/secrets` | Required |
| [MachineSecret](docs/api/machine_secret.html) | `load` | `GET /v1/machines/{id}/secrets` | Required |
| [MachineSecret](docs/api/machine_secret.html) | `update` | `PATCH /v1/machines/{id}/secrets` | Required |
| [MachineVault](docs/api/machine_vault.html) | `load` | `GET /v1/machines/{id}/vault` | Required |
| [MachineVault](docs/api/machine_vault.html) | `update` | `POST /v1/machines/{id}/vault` | Required |
| [Me](docs/api/me.html) | `load` | `GET /v1/me` | Required |
| [Member](docs/api/member.html) | `list` | `GET /v1/orgs/{id}/members` | Required |
| [Member](docs/api/member.html) | `remove` | `DELETE /v1/orgs/{id}/members/{userId}` | Required |
| [Member](docs/api/member.html) | `update` | `PATCH /v1/orgs/{id}/members/{userId}` | Required |
| [OomClaim](docs/api/oom_claim.html) | `create` | `POST /v1/machines/{id}/oom/claim` | Required |
| [Operation](docs/api/operation.html) | `load` | `GET /v1/operations/{id}` | Required |
| [Org](docs/api/org.html) | `list` | `GET /v1/orgs` | Required |
| [Org](docs/api/org.html) | `load` | `GET /v1/orgs/{id}` | Required |
| [Org](docs/api/org.html) | `update` | `PATCH /v1/orgs/{id}` | Required |
| [Port](docs/api/port.html) | `create` | `POST /v1/machines/{id}/ports` | Required |
| [Port](docs/api/port.html) | `list` | `GET /v1/machines/{id}/ports` | Required |
| [Port](docs/api/port.html) | `list` | `GET /v1/ports` | Required |
| [Port](docs/api/port.html) | `remove` | `DELETE /v1/machines/{id}/ports/{port}` | Required |
| [Process](docs/api/process.html) | `list` | `GET /v1/machines/{id}/processes` | Required |
| [Secret](docs/api/secret.html) | `list` | `GET /v1/orgs/{id}/secrets` | Required |
| [Secret](docs/api/secret.html) | `remove` | `DELETE /v1/orgs/{id}/secrets/{name}` | Required |
| [Secret](docs/api/secret.html) | `update` | `PUT /v1/orgs/{id}/secrets/{name}` | Required |
| [SecretImport](docs/api/secret_import.html) | `create` | `POST /v1/orgs/{id}/secrets/import` | Required |
| [Snapshot](docs/api/snapshot.html) | `create` | `POST /v1/machines/{id}/snapshots` | Required |
| [Snapshot](docs/api/snapshot.html) | `list` | `GET /v1/snapshots` | Required |
| [Snapshot](docs/api/snapshot.html) | `load` | `GET /v1/snapshots/{id}` | Required |
| [Snapshot](docs/api/snapshot.html) | `remove` | `DELETE /v1/snapshots/{id}` | Required |
| [SshToken](docs/api/ssh_token.html) | `create` | `POST /v1/machines/{id}/ssh-tokens` | Required |
| [SshToken](docs/api/ssh_token.html) | `list` | `GET /v1/machines/{id}/ssh-tokens` | Required |
| [SshToken](docs/api/ssh_token.html) | `remove` | `DELETE /v1/machines/{id}/ssh-tokens/{tokenID}` | Required |
| [Template](docs/api/template.html) | `list` | `GET /v1/templates` | Required |
| [UploadUrl](docs/api/upload_url.html) | `create` | `POST /v1/machines/{id}/files/upload-url` | Required |
| [Usage](docs/api/usage.html) | `load` | `GET /v1/usage` | Required |
| [UsageMachine](docs/api/usage_machine.html) | `list` | `GET /v1/usage/machines` | Required |
| [Webhook](docs/api/webhook.html) | `create` | `POST /v1/orgs/{id}/webhooks/{webhookId}/rotate` | Required |
| [Webhook](docs/api/webhook.html) | `create` | `POST /v1/orgs/{id}/webhooks/{webhookId}/test` | Required |
| [Webhook](docs/api/webhook.html) | `create` | `POST /v1/orgs/{id}/webhooks` | Required |
| [Webhook](docs/api/webhook.html) | `list` | `GET /v1/orgs/{id}/webhooks` | Required |
| [Webhook](docs/api/webhook.html) | `load` | `GET /v1/orgs/{id}/webhooks/{webhookId}` | Required |
| [Webhook](docs/api/webhook.html) | `remove` | `DELETE /v1/orgs/{id}/webhooks/{webhookId}` | Required |
| [Webhook](docs/api/webhook.html) | `update` | `PATCH /v1/orgs/{id}/webhooks/{webhookId}` | Required |

## Connect to the API

- API server: `https://api.instabox.sh`

The default credential is sent in the `Authorization` header with the `Bearer` prefix.

API key (`ibk_...`) with scopes; also accepted as `Authorization: Bearer ibk_...`. Accepted on sandbox, snapshot, operation, template and usage routes per scope (see API keys), never on key management, sessions, logout or admin routes. An OAuth access token (`iboa_...`, see OAuth apps) is accepted wherever an API key is, with its grant&#39;s scopes, except `GET /v1/orgs/&#123;id&#125;/members`; it never works on `workspace:admin` or `hosts:read` routes.

Opaque instabox access token (1 hour). Refresh with `/v1/auth/refresh` (refresh token valid 30 days, rotates on use). An OAuth access token (`iboa_...`) and an API key (`ibk_...`) are also sent as `Authorization: Bearer`; see Authentication.

An OAuth app&#39;s access token (`iboa_...`, 1 hour), sent as `Authorization: Bearer`. Authorization code flow with PKCE `S256` (required for every app); see OAuth apps. The routes that take API keys take OAuth tokens with the same scopes, and this document does not repeat it on each of them.

Port `ibpv_`...; accepted only on this sandbox&#39;s port list, publish and unpublish routes, while it runs.

Dashboard browser session from `/auth/github/login` (7 days idle, 30 days at most). Used only when no Authorization header is sent. Requests other than GET and HEAD must send `X-Instabox-CSRF` (from `GET /v1/me`) and an `Origin` equal to the server&#39;s `publicUrl`; otherwise `403 permission_denied`.

Check authentication for the route you plan to call. A route that declares no authentication can be used without credentials; this does not change the requirements of other routes. Keep credentials in environment variables or a configured secret provider, and keep them out of source control and logs.

## Make a first request

1. Choose the API server and an operation that matches your task.
2. Check the operation’s required input and authentication. Use values valid for your account and environment.
3. Send one request and inspect the returned data before adding retries, concurrency, or a larger batch.

For an SDK call, install or build the chosen client, create a client instance with its documented configuration, and call the required entity operation. Language references describe the argument shape, asynchronous behaviour, and returned values.

## Choose an SDK

Choose the language already used by your application or service. The clients represent the same API model, while package setup, naming, and return types follow each language. Check the selected client’s reference and tests before integrating it into an existing application.

| Client | Repository directory | Distribution |
| --- | --- | --- |
| [C#](docs/sdks/csharp.html) | `csharp/` | Build from source |
| [Go](docs/sdks/go.html) | `go/` | Build from source |
| [Lua](docs/sdks/lua.html) | `lua/` | Build from source |
| [PHP](docs/sdks/php.html) | `php/` | Build from source |
| [Postman collections](docs/sdks/postman.html) | `postman/` | Build from source |
| [Python](docs/sdks/py.html) | `py/` | Build from source |
| [Ruby](docs/sdks/rb.html) | `rb/` | Build from source |
| [Swift](docs/sdks/swift.html) | `swift/` | Build from source |
| [TypeScript](docs/sdks/ts.html) | `ts/` | Build from source |
| [Zig](docs/sdks/zig.html) | `zig/` | Build from source |

Build-from-source entries are not marked as published in the project model. Follow the build instructions in that target’s README, then consume the resulting package using your language’s local dependency mechanism. Published entries give the installation command recorded for that client.

## Companion tools

These targets provide another way to use the API. Their available commands or tools can cover a smaller set of operations than the client libraries.

### [Go CLI](docs/tools/go-cli.html)

Use the command-line interface for shell-based tasks and scripts.

Repository directory: `go-cli/`. Not published. Build from the go-cli directory.


### [Go MCP server](docs/tools/go-mcp.html)

Use the MCP server to expose supported API operations to an MCP client.

Repository directory: `go-mcp/`. Not published. Build from the go-mcp directory.

- `instabox_list`: List records for an entity. Supported entities: `app_template`, `delivery`, `exec_history_entry`, `export_source`, `file`, `github_job`, `gpu_queue`, `identity`, `invite`, `machine`, `machine_metric`, `member`, `org`, `port`, `process`, `secret`, `snapshot`, `ssh_token`, `template`, `usage_machine`, `webhook`.
- `instabox_load`: Load one record for an entity. Supported entities: `app`, `exec_history_entry`, `export`, `file`, `github_job`, `github_job_stat`, `invite_code`, `machine`, `machine_identity`, `machine_log`, `machine_secret`, `machine_vault`, `me`, `operation`, `org`, `snapshot`, `usage`, `webhook`.

## Operational features

Features supply behaviour around API calls, such as request handling, diagnostics, or local testing. Inclusion in this project does not mean a feature is enabled at runtime. Check the selected SDK’s supported features and configuration defaults, then enable the behaviour your application needs.

- [`debug`](docs/features/debug.html): Request/response capture ring buffer for debugging
- [`idempotency`](docs/features/idempotency.html): Idempotency keys for safe retries of mutating operations
- [`metrics`](docs/features/metrics.html): Statistics capture: per-operation counters and latency
- [`paging`](docs/features/paging.html): Pagination signals for list operations
- [`ratelimit`](docs/features/ratelimit.html): Client-side rate limiting via a token bucket
- [`retry`](docs/features/retry.html): Automatic retry of transient failures with exponential backoff
- [`secrets`](docs/features/secrets.html): Secret access: resolve the API credential through a provider chain, and exchange a refresh token or client credentials for short-lived access tokens
- [`test`](docs/features/test.html): In-memory mock transport for testing without a live server
- [`timeout`](docs/features/timeout.html): Per-request timeout with transport abort

Start with the default client configuration. Add request limits and diagnostics as needed, test error paths, and review retry behaviour before using operations that change data. A retry can repeat an operation unless the API provides a suitable guarantee.

## Continue with the documentation

- Follow the [first-call guide](docs/guides/first-call.html) for the setup sequence.
- Read the [authentication guide](docs/guides/authentication.html) before using protected routes.
- Use the [API reference](docs/api/index.html) for request schemas, response formats, and status codes.
- Check the chosen SDK or companion tool reference for its configuration and supported operations.

