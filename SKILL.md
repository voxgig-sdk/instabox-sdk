---
name: instabox-sdk
description: "Call the InstaBox API through its generated SDK in C#, Go, Lua, PHP, Python, Ruby, Swift, TypeScript, Zig: build a client, test offline with the mock client, and use its entities (ActivityLease, App, AppTemplate, Delivery, ExecHistoryEntry, Export, ExportSource, FeedbackReport, File, GithubJob, GithubJobStat, GpuQueue, Identity, Invite, InviteCode, MacQueue, Machine, MachineIdentity, MachineLog, MachineMetric, MachineSecret, MachineVault, Me, Member, OomClaim, Operation, Org, Port, Process, Secret, SecretImport, Snapshot, SshToken, Template, UploadUrl, Usage, UsageMachine, Webhook). Use when writing or changing code that calls this API."
---

# Instabox SDK

InstaBox runs cloud sandboxes for AI agents: Linux machines that keep their files and installed software between sessions, which an agent or a program creates, runs commands in and reads files from through an API. This SDK covers the part of InstaBox's API that an InstaBox API key can call.

## Set up

- C# (`csharp/`): install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. The test client is `InstaboxSDK.TestSDK(null, null)`.
- Go (`go/`): install it with `go get github.com/voxgig-sdk/instabox-sdk/go@latest`. The test client is `sdk.Test()`.
- Lua (`lua/`): install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. The test client is `sdk.test()`.
- PHP (`php/`): install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. The test client is `InstaboxSDK::test()`.
- Python (`py/`): install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. The test client is `InstaboxSDK.test()`.
- Ruby (`rb/`): install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. The test client is `InstaboxSDK.test`.
- Swift (`swift/`): install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. The test client is `InstaboxSDK.testSDK(nil, nil)`.
- TypeScript (`ts/`): install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. The test client is `InstaboxSDK.test()`.
- Zig (`zig/`): install it from the release tag at https://github.com/voxgig-sdk/instabox-sdk/tags. The test client is `sdk.test_sdk(h.vnull(), h.vnull())`.

## Rules

- Every entity operation returns the entity, not plain data: `list`
  returns one entity per record, and the record is read through the
  entity's data accessor.
- The test client answers from an in-memory mock, with no network and no
  credentials, so a first test needs neither.
- The client's direct method sends a request to a route no entity
  covers, and its prepare method builds the request without sending it.

## Entities

### ActivityLease

A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.

| Operation | Method | Route |
| --- | --- | --- |
| `update` | PUT | `/v1/machines/{id}/activity-leases/{leaseID}` |
| `remove` | DELETE | `/v1/machines/{id}/activity-leases/{leaseID}` |

### App

The preparation status of the app a sandbox runs (null when it runs none).

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/machines/{id}/app` |

### AppTemplate

A released app template the workspace can give a sandbox's app.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/app-templates` |

### Delivery

One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs/{id}/webhooks/{webhookId}/deliveries` |

### ExecHistoryEntry

A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/machines/{id}/history` |
| `load` | GET | `/v1/machines/{id}/history/{execId}` |

### Export

An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/exports/{id}` |
| `create` | POST | `/v1/orgs/{id}/exports` |

### ExportSource

A sandbox or snapshot of a workspace that the caller can export, with its newest export.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs/{id}/exports` |

### FeedbackReport

A feedback report, filed with the account's support ticket.

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/v1/feedback` |

### File

A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/machines/{id}/files` |
| `load` | GET | `/v1/machines/{id}/files` |
| `update` | PUT | `/v1/machines/{id}/files` |

### GithubJob

A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs/{id}/github/jobs` |
| `load` | GET | `/v1/orgs/{id}/github/jobs/{job}` |

### GithubJobStat

Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/orgs/{id}/github/stats` |

### GpuQueue

A request waiting in the queue for a GPU sandbox; remove cancels it.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/gpu-queue` |
| `remove` | DELETE | `/v1/gpu-queue/{id}` |

### Identity

A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs/{id}/identities` |
| `update` | PUT | `/v1/orgs/{id}/identities/{name}` |
| `remove` | DELETE | `/v1/orgs/{id}/identities/{name}` |

### Invite

An email invite to join a workspace; the resend action sends it again. For the owner and admins.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs/{id}/invites` |
| `create` | POST | `/v1/orgs/{id}/invites` |
| `remove` | DELETE | `/v1/orgs/{id}/invites/{inviteId}` |

### InviteCode

A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/orgs/{id}/invite-code` |

### MacQueue

A request waiting for a Mac sandbox; remove cancels it.

| Operation | Method | Route |
| --- | --- | --- |
| `remove` | DELETE | `/v1/mac-queue/{id}` |

### Machine

A sandbox: a cloud machine that keeps its files and software between runs. Its lifecycle calls (create, start, stop, suspend, resume, fork, restore, remove) answer an operation; its other actions run commands (exec), issue SSH certificates and desktop links, and report its disk, usage and connection details.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/machines` |
| `load` | GET | `/v1/machines/{id}` |
| `create` | POST | `/v1/machines` |
| `update` | PATCH | `/v1/machines/{id}` |
| `remove` | DELETE | `/v1/machines/{id}` |

### MachineIdentity

Which of the workspace's machine identities a sandbox uses.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/machines/{id}/identities` |
| `update` | PUT | `/v1/machines/{id}/identities` |

### MachineLog

A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/machines/{id}/logs` |

### MachineMetric

A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/machines/{id}/metrics` |

### MachineSecret

A sandbox's selection of workspace secrets and their delivery status; create delivers them again.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/machines/{id}/secrets` |
| `create` | POST | `/v1/machines/{id}/secrets` |
| `update` | PATCH | `/v1/machines/{id}/secrets` |

### MachineVault

What the Vault writes into a sandbox; update writes the current items into it now.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/machines/{id}/vault` |
| `update` | POST | `/v1/machines/{id}/vault` |

### Me

The account the key belongs to, with the sandbox sizes it gets.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/me` |

### Member

A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs/{id}/members` |
| `update` | PATCH | `/v1/orgs/{id}/members/{userId}` |
| `remove` | DELETE | `/v1/orgs/{id}/members/{userId}` |

### OomClaim

The newest out-of-memory kill of a background job's processes in a sandbox.

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/v1/machines/{id}/oom/claim` |

### Operation

The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/operations/{id}` |

### Org

A workspace (an org) you belong to, with its limits and this month's usage.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs` |
| `load` | GET | `/v1/orgs/{id}` |
| `update` | PATCH | `/v1/orgs/{id}` |

### Port

An HTTP port of a sandbox given an HTTPS URL, public or private.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/machines/{id}/ports` |
| `create` | POST | `/v1/machines/{id}/ports` |
| `remove` | DELETE | `/v1/machines/{id}/ports/{port}` |

### Process

A process in a sandbox, live or as last seen.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/machines/{id}/processes` |

### Secret

A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs/{id}/secrets` |
| `update` | PUT | `/v1/orgs/{id}/secrets/{name}` |
| `remove` | DELETE | `/v1/orgs/{id}/secrets/{name}` |

### SecretImport

A batch of workspace secrets created or replaced in one call.

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/v1/orgs/{id}/secrets/import` |

### Snapshot

A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/snapshots` |
| `load` | GET | `/v1/snapshots/{id}` |
| `create` | POST | `/v1/machines/{id}/snapshots` |
| `remove` | DELETE | `/v1/snapshots/{id}` |

### SshToken

A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/machines/{id}/ssh-tokens` |
| `create` | POST | `/v1/machines/{id}/ssh-tokens` |
| `remove` | DELETE | `/v1/machines/{id}/ssh-tokens/{tokenID}` |

### Template

A template a sandbox can be created from.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/templates` |

### UploadUrl

A short-lived signed URL that uploads one file into a sandbox.

| Operation | Method | Route |
| --- | --- | --- |
| `create` | POST | `/v1/machines/{id}/files/upload-url` |

### Usage

The account's storage use, limits, this month's cost and credit balance.

| Operation | Method | Route |
| --- | --- | --- |
| `load` | GET | `/v1/usage` |

### UsageMachine

One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/usage/machines` |

### Webhook

A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.

| Operation | Method | Route |
| --- | --- | --- |
| `list` | GET | `/v1/orgs/{id}/webhooks` |
| `load` | GET | `/v1/orgs/{id}/webhooks/{webhookId}` |
| `create` | POST | `/v1/orgs/{id}/webhooks` |
| `update` | PATCH | `/v1/orgs/{id}/webhooks/{webhookId}` |
| `remove` | DELETE | `/v1/orgs/{id}/webhooks/{webhookId}` |

## Reference

Each language directory holds its own README.md, REFERENCE.md and SKILL.md.
