// Typed models for the Instabox SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types are mapped
// from the canonical type sentinels. Do not edit by hand.
//
// These are DOCUMENTARY: the SDK runtime is dynamic (ops take/return the
// `Value` enum), so nothing consumes these structs yet — they mirror the
// entity/op shapes for reference and IDE support.

import Foundation

/// ActivityLease is the typed data model for the activity_lease entity.
public struct ActivityLease {
  public var expiresAt: String
  public var id: String
  public var machineId: String
  public var ttlSeconds: Int?
}

/// ActivityLeaseUpdateData is the typed request payload for ActivityLease.update.
public struct ActivityLeaseUpdateData {
  public var id: String
  public var machineId: String
  public var ttlSeconds: Int?
}

/// ActivityLeaseRemoveMatch is the typed request payload for ActivityLease.remove.
public struct ActivityLeaseRemoveMatch {
  public var id: String
  public var machineId: String
}

/// App is the typed data model for the app entity.
public struct App {
}

/// AppLoadMatch is the typed request payload for App.load.
public struct AppLoadMatch {
  public var machineId: String
}

/// AppTemplate is the typed data model for the app_template entity.
public struct AppTemplate {
  public var authorGithub: String?
  public var authors: [Value]?
  public var availableGpu: String?
  public var extras: [Value]?
  public var gpus: [Value]
  public var id: String
  public var installCount: Int?
  public var installScope: String?
  public var kind: String?
  public var recipeUrl: String?
  public var title: String
}

/// AppTemplateListMatch is the typed request payload for AppTemplate.list.
public struct AppTemplateListMatch {
  public var availableFor: String?
  public var org: String?
}

/// Delivery is the typed data model for the delivery entity.
public struct Delivery {
  public var attemptLog: [Value]
  public var attempts: Int
  public var createdAt: String
  public var eventId: String
  public var eventType: String
  public var id: String
  public var lastAttemptAt: String?
  public var lastError: String?
  public var lastStatus: Int?
  public var nextAttemptAt: String?
  public var payload: VMap
  public var retryable: Bool
  public var state: String
}

/// DeliveryListMatch is the typed request payload for Delivery.list.
public struct DeliveryListMatch {
  public var orgId: String
  public var webhookId: String
  public var cursor: String?
  public var limit: Int?
}

/// DeliveryUpdateData is the typed request payload for Delivery.update.
public struct DeliveryUpdateData {
  public var id: String
  public var orgId: String
  public var webhookId: String
  public var attemptLog: [Value]?
  public var attempts: Int?
  public var createdAt: String?
  public var eventId: String?
  public var eventType: String?
  public var lastAttemptAt: String?
  public var lastError: String?
  public var lastStatus: Int?
  public var nextAttemptAt: String?
  public var payload: VMap?
  public var retryable: Bool?
  public var state: String?
}

/// ExecHistoryEntry is the typed data model for the exec_history_entry entity.
public struct ExecHistoryEntry {
  public var command: String
  public var cwd: String?
  public var durationMs: Int
  public var endedAt: String
  public var exitCode: Int
  public var id: String
  public var machineId: String
  public var outputTruncated: Bool
  public var signal: String?
  public var startedAt: String
  public var status: String
  public var stderr: String?
  public var stderrBytes: Int
  public var stdout: String?
  public var stdoutBytes: Int
  public var streamed: Bool
  public var timedOut: Bool
  public var truncated: Bool
  public var userId: Int
}

/// ExecHistoryEntryLoadMatch is the typed request payload for ExecHistoryEntry.load.
public struct ExecHistoryEntryLoadMatch {
  public var id: String
  public var machineId: String
}

/// ExecHistoryEntryListMatch is the typed request payload for ExecHistoryEntry.list.
public struct ExecHistoryEntryListMatch {
  public var machineId: String
  public var cursor: String?
  public var limit: Int?
}

/// Export is the typed data model for the export entity.
public struct Export {
  public var bytes: Int
  public var createdAt: String
  public var error: String?
  public var expiresAt: String?
  public var fileName: String
  public var id: String
  public var machineId: String?
  public var name: String
  public var orgId: String
  public var readyAt: String?
  public var requestedBy: Int?
  public var savedAt: String?
  public var sha256: String?
  public var snapshotId: String?
  public var status: String
}

/// ExportLoadMatch is the typed request payload for Export.load.
public struct ExportLoadMatch {
  public var id: String
}

/// ExportCreateData is the typed request payload for Export.create.
public struct ExportCreateData {
  public var orgId: String
  public var machineId: String?
  public var snapshotId: String?
}

/// ExportSource is the typed data model for the export_source entity.
public struct ExportSource {
  public var dataSizeBytes: Int
  public var export: VMap?
  public var exportable: Bool?
  public var id: String
  public var kind: String
  public var name: String
}

/// ExportSourceListMatch is the typed request payload for ExportSource.list.
public struct ExportSourceListMatch {
  public var orgId: String
}

/// FeedbackReport is the typed data model for the feedback_report entity.
public struct FeedbackReport {
  public var area: String?
  public var clientVersion: String?
  public var command: String?
  public var component: String?
  public var detail: String?
  public var docRef: String?
  public var error: String?
  public var expected: String?
  public var id: String
  public var os: String?
  public var sandbox: String?
  public var severity: String?
  public var status: String
  public var ticket: VMap?
  public var title: String?
  public var type: String?
  public var workaround: String?
}

/// FeedbackReportCreateData is the typed request payload for FeedbackReport.create.
public struct FeedbackReportCreateData {
  public var area: String?
  public var clientVersion: String?
  public var command: String?
  public var component: String
  public var detail: String
  public var docRef: String?
  public var error: String?
  public var expected: String?
  public var os: String?
  public var sandbox: String?
  public var severity: String?
  public var title: String
  public var type: String
  public var workaround: String?
}

/// File is the typed data model for the file entity.
public struct File {
  public var binary: Bool?
  public var content: String?
  public var created: Bool?
  public var entries: [Value]?
  public var modTime: String?
  public var mode: String
  public var name: String?
  public var path: String?
  public var sha256: String?
  public var size: Int
  public var target: String?
  public var truncated: Bool?
  public var type: String?
}

/// FileLoadMatch is the typed request payload for File.load.
public struct FileLoadMatch {
  public var machineId: String
  public var path: String?
}

/// FileListMatch is the typed request payload for File.list.
public struct FileListMatch {
  public var machineId: String
  public var path: String?
}

/// FileUpdateData is the typed request payload for File.update.
public struct FileUpdateData {
  public var machineId: String
  public var mode: String?
  public var parent: Bool?
  public var path: String
  public var token: String?
  public var binary: Bool?
  public var content: String?
  public var created: Bool?
  public var entries: [Value]?
  public var modTime: String?
  public var name: String?
  public var sha256: String?
  public var size: Int?
  public var target: String?
  public var truncated: Bool?
  public var type: String?
}

/// GithubJob is the typed data model for the github_job entity.
public struct GithubJob {
  public var actor_: String?
  public var branch: String?
  public var commit: String?
  public var completedAt: String?
  public var completionSource: String?
  public var conclusion: String?
  public var createdAt: String
  public var id: Int
  public var job: String?
  public var labels: [Value]
  public var machineId: String?
  public var ranOn: String?
  public var readyAt: String?
  public var reason: String?
  public var repo: String
  public var size: String?
  public var snapshot: String?
  public var startedAt: String?
  public var state: String
  public var wait: String?
  public var workflow: String?
}

/// GithubJobLoadMatch is the typed request payload for GithubJob.load.
public struct GithubJobLoadMatch {
  public var id: Int
  public var orgId: String
}

/// GithubJobListMatch is the typed request payload for GithubJob.list.
public struct GithubJobListMatch {
  public var orgId: String
  public var from: String?
  public var limit: Int?
  public var offset: Int?
  public var state: String?
  public var to: String?
}

/// GithubJobStat is the typed data model for the github_job_stat entity.
public struct GithubJobStat {
  public var buckets: [Value]?
  public var bySize: [Value]
  public var days: Int
  public var jobs: Int
  public var passed: Int
  public var perDay: [Value]
  public var ran: Int
  public var run: VMap?
  public var step: Int?
  public var wait: VMap?
}

/// GithubJobStatLoadMatch is the typed request payload for GithubJobStat.load.
public struct GithubJobStatLoadMatch {
  public var orgId: String
  public var from: String?
  public var step: Int?
  public var to: String?
  public var tz: String?
}

/// GpuQueue is the typed data model for the gpu_queue entity.
public struct GpuQueue {
  public var cancelling: Bool?
  public var enqueuedAt: String
  public var expiresAt: String
  public var gpuType: String
  public var gpus: Int
  public var id: String
  public var kind: String
  public var machineId: String
  public var machineName: String?
  public var orgId: String
  public var position: Int?
  public var reason: String?
  public var resolvedAt: String?
  public var state: String
}

/// GpuQueueListMatch is the typed request payload for GpuQueue.list.
public struct GpuQueueListMatch {
  public var cursor: String?
  public var limit: Int?
  public var orgId: String?
  public var state: String?
}

/// GpuQueueRemoveMatch is the typed request payload for GpuQueue.remove.
public struct GpuQueueRemoveMatch {
  public var id: String
}

/// Identity is the typed data model for the identity entity.
public struct Identity {
  public var audience: String
  public var claimMetadata: [Value]
  public var createdAt: String
  public var header: String
  public var hosts: [Value]
  public var id: String
  public var name: String
  public var orgId: String
  public var updatedAt: String
  public var version: Int
}

/// IdentityListMatch is the typed request payload for Identity.list.
public struct IdentityListMatch {
  public var orgId: String
}

/// IdentityUpdateData is the typed request payload for Identity.update.
public struct IdentityUpdateData {
  public var id: String
  public var orgId: String
  public var audience: String?
  public var claimMetadata: [Value]?
  public var header: String?
  public var hosts: [Value]?
}

/// IdentityRemoveMatch is the typed request payload for Identity.remove.
public struct IdentityRemoveMatch {
  public var id: String
  public var orgId: String
}

/// Invite is the typed data model for the invite entity.
public struct Invite {
  public var createdAt: String
  public var createdBy: Int
  public var email: String?
  public var expiresAt: String
  public var id: String
  public var orgId: String
  public var redeemedAt: String?
  public var redeemedBy: Int?
  public var revokedAt: String?
  public var role: String
}

/// InviteListMatch is the typed request payload for Invite.list.
public struct InviteListMatch {
  public var orgId: String
}

/// InviteCreateData is the typed request payload for Invite.create.
public struct InviteCreateData {
  public var orgId: String
  public var email: String
  public var role: String?
}

/// InviteRemoveMatch is the typed request payload for Invite.remove.
public struct InviteRemoveMatch {
  public var id: String
  public var orgId: String
}

/// InviteCode is the typed data model for the invite_code entity.
public struct InviteCode {
  public var code: String
  public var createdAt: String
  public var maxUses: Int
  public var redeemers: [Value]
  public var state: String
  public var useCount: Int
}

/// InviteCodeLoadMatch is the typed request payload for InviteCode.load.
public struct InviteCodeLoadMatch {
  public var orgId: String
}

/// InviteCodeUpdateData is the typed request payload for InviteCode.update.
public struct InviteCodeUpdateData {
  public var orgId: String
  public var code: String?
  public var createdAt: String?
  public var maxUses: Int?
  public var redeemers: [Value]?
  public var state: String?
  public var useCount: Int?
}

/// MacQueue is the typed data model for the mac_queue entity.
public struct MacQueue {
  public var id: String?
}

/// MacQueueRemoveMatch is the typed request payload for MacQueue.remove.
public struct MacQueueRemoveMatch {
  public var id: String
}

/// Machine is the typed data model for the machine entity.
public struct Machine {
  public var abuseLock: VMap?
  public var acceptMinimumLease: Bool?
  public var appServices: [Value]?
  public var appTemplateId: String?
  public var apply: String?
  public var archiveAt: Value?
  public var archiveSeconds: Int?
  public var autoSuspendAfterSeconds: Value
  public var autoSuspendedAt: String?
  public var cancelScheduled: Bool?
  public var ciJob: VMap?
  public var cooldownReason: String?
  public var cooldownUntil: Value
  public var createdAt: String
  public var createdByApp: VMap?
  public var deleteAfterSeconds: Int?
  public var deleteAt: Value?
  public var desiredState: String
  public var directSecrets: [Value]?
  public var earlyAllowanceEnded: Bool?
  public var env: VMap?
  public var envNames: [Value]?
  public var envSecrets: [Value]?
  public var error: Value?
  public var failFast: Bool?
  public var forkInherited: Bool?
  public var forkMade: String?
  public var free: Bool?
  public var gpu: String?
  public var gpuRuntimeExpiredMinutes: Int?
  public var guestUser: String
  public var id: String
  public var identities: [Value]?
  public var image: Value?
  public var imageId: String?
  public var lastError: VMap?
  public var lastOom: VMap?
  public var lease: Value?
  public var machine: Value?
  public var machineId: String?
  public var maxRunMinutes: Int
  public var memMiB: Int?
  public var metadata: VMap
  public var model: String?
  public var name: String
  public var networkPolicy: VMap?
  public var oomKills: Int?
  public var operationId: Value
  public var orgId: String
  public var persistentDiskGiB: Int?
  public var phase: String?
  public var pool: String?
  public var queue: VMap?
  public var readyAt: String?
  public var revision: Int
  public var rootDiskGiB: Int?
  public var runStartedAt: Value
  public var runtime: VMap
  public var scheduledAt: String?
  public var secrets: Value?
  public var snapshot: VMap?
  public var snapshotId: String?
  public var spec: VMap
  public var state: String
  public var storage: VMap
  public var suspendable: Bool?
  public var template: VMap
  public var templateId: String?
  public var templateVersion: String?
  public var trigger: String?
  public var twin: Value?
  public var type: String?
  public var updatedAt: String
  public var vault: Bool
  public var vcpus: Int?
}

/// MachineLoadMatch is the typed request payload for Machine.load.
public struct MachineLoadMatch {
  public var id: String
}

/// MachineListMatch is the typed request payload for Machine.list.
public struct MachineListMatch {
  public var cursor: String?
  public var limit: Int?
  public var metadata: [Value]?
}

/// MachineCreateData is the typed request payload for Machine.create.
public struct MachineCreateData {
  public var acceptMinimumLease: Bool?
  public var appServices: [Value]?
  public var appTemplateId: String?
  public var archiveSeconds: Int?
  public var autoSuspendAfterSeconds: Value?
  public var deleteAfterSeconds: Int?
  public var desiredState: String?
  public var directSecrets: [Value]?
  public var env: VMap?
  public var envSecrets: [Value]?
  public var failFast: Bool?
  public var gpu: String?
  public var identities: [Value]?
  public var imageId: String?
  public var maxRunMinutes: Int?
  public var memMiB: Int?
  public var metadata: VMap?
  public var model: String?
  public var name: String?
  public var networkPolicy: VMap?
  public var persistentDiskGiB: Int?
  public var pool: String?
  public var queue: VMap?
  public var rootDiskGiB: Int?
  public var secrets: Value?
  public var snapshotId: String?
  public var templateId: String?
  public var templateVersion: String?
  public var vault: Bool?
  public var vcpus: Int?
}

/// MachineUpdateData is the typed request payload for Machine.update.
public struct MachineUpdateData {
  public var id: String
  public var apply: String?
  public var autoSuspendAfterSeconds: Value?
  public var cancelScheduled: Bool?
  public var maxRunMinutes: Int?
  public var memMiB: Int?
  public var metadata: VMap?
  public var name: String?
  public var networkPolicy: VMap?
  public var persistentDiskGiB: Int?
  public var rootDiskGiB: Int?
  public var vault: Bool?
  public var vcpus: Int?
}

/// MachineRemoveMatch is the typed request payload for Machine.remove.
public struct MachineRemoveMatch {
  public var id: String
  public var now: Bool?
}

/// MachineIdentity is the typed data model for the machine_identity entity.
public struct MachineIdentity {
  public var identities: [Value]
  public var items: [Value]
  public var state: String
}

/// MachineIdentityLoadMatch is the typed request payload for MachineIdentity.load.
public struct MachineIdentityLoadMatch {
  public var machineId: String
}

/// MachineIdentityUpdateData is the typed request payload for MachineIdentity.update.
public struct MachineIdentityUpdateData {
  public var machineId: String
  public var identities: [Value]?
}

/// MachineLog is the typed data model for the machine_log entity.
public struct MachineLog {
  public var console: String
  public var consoleReset: Bool?
  public var consoleTruncated: Bool?
  public var consoleUnavailable: String?
  public var cursor: Int
  public var machineId: String
  public var operations: [Value]
  public var state: String
}

/// MachineLogLoadMatch is the typed request payload for MachineLog.load.
public struct MachineLogLoadMatch {
  public var machineId: String
  public var after: Int?
  public var tail: Int?
}

/// MachineMetric is the typed data model for the machine_metric entity.
public struct MachineMetric {
  public var cpuCount: Int
  public var cpuUsedPct: Double
  public var diskReadBytesPerSec: Double?
  public var diskTotal: Int
  public var diskUsed: Int?
  public var diskWriteBytesPerSec: Double?
  public var gpuCount: Int?
  public var gpuMemTotal: Int?
  public var gpuMemUsed: Int?
  public var gpuUsedPct: Double?
  public var memTotal: Int
  public var memUsed: Int
  public var netInBytesPerSec: Double?
  public var netOutBytesPerSec: Double?
  public var timestamp: String
}

/// MachineMetricListMatch is the typed request payload for MachineMetric.list.
public struct MachineMetricListMatch {
  public var machineId: String
  public var since: String?
}

/// MachineSecret is the typed data model for the machine_secret entity.
public struct MachineSecret {
  public var directSecrets: [Value]
  public var envSecrets: [Value]
  public var guest: VMap?
  public var items: [Value]
  public var proxy: VMap?
  public var secrets: Value
  public var usage: [Value]?
  public var version: Int
}

/// MachineSecretLoadMatch is the typed request payload for MachineSecret.load.
public struct MachineSecretLoadMatch {
  public var machineId: String
}

/// MachineSecretCreateData is the typed request payload for MachineSecret.create.
public struct MachineSecretCreateData {
  public var machineId: String
  public var directSecrets: [Value]
  public var envSecrets: [Value]
  public var guest: VMap?
  public var items: [Value]
  public var proxy: VMap?
  public var secrets: Value
  public var usage: [Value]?
  public var version: Int
}

/// MachineSecretUpdateData is the typed request payload for MachineSecret.update.
public struct MachineSecretUpdateData {
  public var machineId: String
  public var directSecrets: [Value]?
  public var envSecrets: [Value]?
  public var secrets: Value?
}

/// MachineVault is the typed data model for the machine_vault entity.
public struct MachineVault {
  public var applied: Value?
  public var at: String?
  public var enabled: Bool?
  public var env: [Value]?
  public var error: String?
  public var files: [Value]?
  public var items: [Value]?
  public var kept: [Value]?
  public var removed: [Value]?
}

/// MachineVaultLoadMatch is the typed request payload for MachineVault.load.
public struct MachineVaultLoadMatch {
  public var machineId: String
}

/// MachineVaultUpdateData is the typed request payload for MachineVault.update.
public struct MachineVaultUpdateData {
  public var machineId: String
  public var applied: Value?
  public var at: String?
  public var enabled: Bool?
  public var env: [Value]?
  public var error: String?
  public var files: [Value]?
  public var items: [Value]?
  public var kept: [Value]?
  public var removed: [Value]?
}

/// Me is the typed data model for the me entity.
public struct Me {
  public var activated: Bool?
  public var admin: Bool?
  public var adminUrl: String?
  public var allowedSpecs: [Value]?
  public var alwaysOnAllowed: Bool?
  public var avatarUrl: String?
  public var billingEnabled: Bool?
  public var csrfToken: String?
  public var directSecretRefs: Bool?
  public var disabled: Bool?
  public var diskResize: String?
  public var email: String?
  public var emailInvites: Bool?
  public var exportOnly: Bool?
  public var fixedAutoSuspendSeconds: Int?
  public var idleChoicesSeconds: [Value]?
  public var inviteRequired: Bool?
  public var liveResize: String?
  public var login: String
  public var macQueue: Bool?
  public var machineMetrics: Bool?
  public var manualLifecycle: Bool?
  public var movePersonal: Bool?
  public var name: String?
  public var networkPolicy: Bool?
  public var oauthPublishing: Bool?
  public var org: Value?
  public var orgId: String?
  public var paidActivation: Bool?
  public var plans: [Value]?
  public var resizeRestart: Bool?
  public var termsVersion: String?
  public var userId: Int
  public var waitlist: VMap?
  public var webhooksEnabled: Bool?
  public var workspaces: [Value]?
}

/// MeLoadMatch is the typed request payload for Me.load.
public struct MeLoadMatch {
  public var activated: Bool?
  public var admin: Bool?
  public var adminUrl: String?
  public var allowedSpecs: [Value]?
  public var alwaysOnAllowed: Bool?
  public var avatarUrl: String?
  public var billingEnabled: Bool?
  public var csrfToken: String?
  public var directSecretRefs: Bool?
  public var disabled: Bool?
  public var diskResize: String?
  public var email: String?
  public var emailInvites: Bool?
  public var exportOnly: Bool?
  public var fixedAutoSuspendSeconds: Int?
  public var idleChoicesSeconds: [Value]?
  public var inviteRequired: Bool?
  public var liveResize: String?
  public var login: String?
  public var macQueue: Bool?
  public var machineMetrics: Bool?
  public var manualLifecycle: Bool?
  public var movePersonal: Bool?
  public var name: String?
  public var networkPolicy: Bool?
  public var oauthPublishing: Bool?
  public var org: Value?
  public var orgId: String?
  public var paidActivation: Bool?
  public var plans: [Value]?
  public var resizeRestart: Bool?
  public var termsVersion: String?
  public var userId: Int?
  public var waitlist: VMap?
  public var webhooksEnabled: Bool?
  public var workspaces: [Value]?
}

/// Member is the typed data model for the member entity.
public struct Member {
  public var createdAt: String
  public var email: String?
  public var id: String?
  public var login: String
  public var role: String
  public var userId: Int
}

/// MemberListMatch is the typed request payload for Member.list.
public struct MemberListMatch {
  public var orgId: String
}

/// MemberUpdateData is the typed request payload for Member.update.
public struct MemberUpdateData {
  public var id: Int
  public var orgId: String
  public var role: String?
}

/// MemberRemoveMatch is the typed request payload for Member.remove.
public struct MemberRemoveMatch {
  public var id: Int
  public var orgId: String
}

/// OomClaim is the typed data model for the oom_claim entity.
public struct OomClaim {
  public var anonRssBytes: Int
  public var at: String
  public var bootId: String?
  public var cgroup: Bool
  public var pid: Int
  public var process: String
  public var rssBytes: Int
  public var uid: Int?
}

/// OomClaimCreateData is the typed request payload for OomClaim.create.
public struct OomClaimCreateData {
  public var machineId: String
  public var bootId: String
  public var cgroup: Bool
}

/// OperationType is the typed data model for the operation entity.
public struct OperationType {
  public var createdAt: String
  public var error: Value
  public var forkInherited: Bool?
  public var forkMade: String?
  public var id: String
  public var machine: Value?
  public var machineId: String
  public var phase: String?
  public var scheduledAt: String?
  public var state: String
  public var trigger: String?
  public var twin: Value?
  public var type: String
  public var updatedAt: String
}

/// OperationLoadMatch is the typed request payload for Operation.load.
public struct OperationLoadMatch {
  public var id: String
  public var wait: String?
}

/// Org is the typed data model for the org entity.
public struct Org {
  public var allowedSpecs: [Value]?
  public var billing: VMap?
  public var cardMissingAt: String?
  public var createdAt: String
  public var disabledAt: String?
  public var id: String
  public var kind: String
  public var limits: VMap?
  public var name: String
  public var personal: Bool
  public var purgeAt: String?
  public var role: String?
  public var tier: String
  public var usage: VMap?
}

/// OrgLoadMatch is the typed request payload for Org.load.
public struct OrgLoadMatch {
  public var id: String
  public var period: String?
}

/// OrgListMatch is the typed request payload for Org.list.
public struct OrgListMatch {
  public var allowedSpecs: [Value]?
  public var billing: VMap?
  public var cardMissingAt: String?
  public var createdAt: String?
  public var disabledAt: String?
  public var id: String?
  public var kind: String?
  public var limits: VMap?
  public var name: String?
  public var personal: Bool?
  public var purgeAt: String?
  public var role: String?
  public var tier: String?
  public var usage: VMap?
}

/// OrgUpdateData is the typed request payload for Org.update.
public struct OrgUpdateData {
  public var id: String
  public var name: String?
}

/// Port is the typed data model for the port entity.
public struct Port {
  public var access: String
  public var address: String?
  public var createdAt: String
  public var expiresAt: Value?
  public var id: String
  public var machineId: String
  public var name: String
  public var port: Int
  public var protocol_: String?
  public var rotateToken: Bool?
  public var token: String?
  public var tokenUrl: String?
  public var url: String
}

/// PortListMatch is the typed request payload for Port.list.
public struct PortListMatch {
  public var access: String?
  public var address: String?
  public var createdAt: String?
  public var expiresAt: Value?
  public var id: String?
  public var machineId: String?
  public var name: String?
  public var port: Int?
  public var protocol_: String?
  public var rotateToken: Bool?
  public var token: String?
  public var tokenUrl: String?
  public var url: String?
}

/// PortCreateData is the typed request payload for Port.create.
public struct PortCreateData {
  public var machineId: String
  public var access: String?
  public var name: String?
  public var port: Int
  public var protocol_: String?
  public var rotateToken: Bool?
}

/// PortRemoveMatch is the typed request payload for Port.remove.
public struct PortRemoveMatch {
  public var id: Int
  public var machineId: String
}

/// Process is the typed data model for the process entity.
public struct Process {
  public var command: String
  public var cpuPercent: Double
  public var elapsedSeconds: Int
  public var memPercent: Double
  public var pid: Int
  public var ppid: Int
  public var user: String
}

/// ProcessListMatch is the typed request payload for Process.list.
public struct ProcessListMatch {
  public var machineId: String
  public var all: Bool?
}

/// Secret is the typed data model for the secret entity.
public struct Secret {
  public var createdAt: String
  public var delivery: String
  public var hosts: [Value]
  public var id: String
  public var name: String
  public var orgId: String
  public var size: Int
  public var updatedAt: String
  public var value: String?
  public var version: Int
}

/// SecretListMatch is the typed request payload for Secret.list.
public struct SecretListMatch {
  public var orgId: String
}

/// SecretUpdateData is the typed request payload for Secret.update.
public struct SecretUpdateData {
  public var id: String
  public var orgId: String
  public var delivery: String?
  public var hosts: [Value]?
  public var value: String?
}

/// SecretRemoveMatch is the typed request payload for Secret.remove.
public struct SecretRemoveMatch {
  public var id: String
  public var orgId: String
}

/// SecretImport is the typed data model for the secret_import entity.
public struct SecretImport {
  public var delivery: String?
  public var hosts: [Value]?
  public var items: [Value]
  public var values: VMap?
}

/// SecretImportCreateData is the typed request payload for SecretImport.create.
public struct SecretImportCreateData {
  public var orgId: String
  public var delivery: String
  public var hosts: [Value]?
  public var values: VMap
}

/// Snapshot is the typed data model for the snapshot entity.
public struct Snapshot {
  public var createdAt: String
  public var dataSizeBytes: Int?
  public var defaultSpec: Value?
  public var description: String?
  public var error: String?
  public var exclusiveBytes: Int?
  public var forFork: Bool?
  public var guestUser: String?
  public var id: String
  public var name: String
  public var orgId: String
  public var publishedAt: String?
  public var publisherLogin: String?
  public var rootOnly: Bool?
  public var rootSizeBytes: Int
  public var sizeLocked: Bool?
  public var sourceMachineId: String
  public var sourceSnapshotSeq: Int
  public var status: String
  public var template: VMap
  public var visibility: String?
}

/// SnapshotLoadMatch is the typed request payload for Snapshot.load.
public struct SnapshotLoadMatch {
  public var id: String
}

/// SnapshotListMatch is the typed request payload for Snapshot.list.
public struct SnapshotListMatch {
  public var createdAt: String?
  public var dataSizeBytes: Int?
  public var defaultSpec: Value?
  public var description: String?
  public var error: String?
  public var exclusiveBytes: Int?
  public var forFork: Bool?
  public var guestUser: String?
  public var id: String?
  public var name: String?
  public var orgId: String?
  public var publishedAt: String?
  public var publisherLogin: String?
  public var rootOnly: Bool?
  public var rootSizeBytes: Int?
  public var sizeLocked: Bool?
  public var sourceMachineId: String?
  public var sourceSnapshotSeq: Int?
  public var status: String?
  public var template: VMap?
  public var visibility: String?
}

/// SnapshotCreateData is the typed request payload for Snapshot.create.
public struct SnapshotCreateData {
  public var machineId: String
  public var description: String?
  public var forFork: Bool?
  public var name: String
  public var rootOnly: Bool?
}

/// SnapshotRemoveMatch is the typed request payload for Snapshot.remove.
public struct SnapshotRemoveMatch {
  public var id: String
}

/// SshToken is the typed data model for the ssh_token entity.
public struct SshToken {
  public var background: Bool?
  public var backgroundActive: Bool?
  public var command: String?
  public var createdAt: String?
  public var expiresAt: String?
  public var host: String?
  public var hostKeyFingerprint: String?
  public var id: String
  public var machineId: String?
  public var moshCommand: String?
  public var name: String
  public var noExpiry: Bool?
  public var port: Int?
  public var revokedAt: String?
  public var token: String?
  public var ttlSeconds: Int?
}

/// SshTokenListMatch is the typed request payload for SshToken.list.
public struct SshTokenListMatch {
  public var machineId: String
}

/// SshTokenCreateData is the typed request payload for SshToken.create.
public struct SshTokenCreateData {
  public var machineId: String
  public var background: Bool?
  public var name: String?
  public var noExpiry: Bool?
  public var ttlSeconds: Int?
}

/// SshTokenRemoveMatch is the typed request payload for SshToken.remove.
public struct SshTokenRemoveMatch {
  public var id: String
  public var machineId: String
}

/// Template is the typed data model for the template entity.
public struct Template {
  public var arch: String
  public var capabilities: [Value]?
  public var creatable: Bool?
  public var default_: Bool?
  public var defaultSpec: VMap
  public var description: String?
  public var digest: String
  public var gpu: Bool?
  public var gpuMode: String?
  public var gpuTypes: [Value]?
  public var hidden: Bool?
  public var id: String
  public var kernel: String?
  public var latest: Bool?
  public var minimumLease: Value?
  public var os: String?
  public var ownSize: Bool?
  public var pool: String?
  public var preboot: Bool?
  public var prebootSpecs: [Value]?
  public var restricted: Bool?
  public var runtime: VMap?
  public var sizes: [Value]?
  public var staged: Bool?
  public var version: String
}

/// TemplateListMatch is the typed request payload for Template.list.
public struct TemplateListMatch {
  public var orgId: String?
}

/// UploadUrl is the typed data model for the upload_url entity.
public struct UploadUrl {
  public var expiresAt: String
  public var expiresInSeconds: Int?
  public var maxBytes: Int
  public var method: String
  public var mode: String?
  public var parents: Bool?
  public var path: String
  public var url: String
}

/// UploadUrlCreateData is the typed request payload for UploadUrl.create.
public struct UploadUrlCreateData {
  public var machineId: String
  public var expiresInSeconds: Int?
  public var mode: String?
  public var parents: Bool?
  public var path: String
}

/// Usage is the typed data model for the usage entity.
public struct Usage {
  public var allocatedDiskGiB: Int?
  public var computedAt: Value
  public var cost: Value?
  public var exclusiveBytes: Int
  public var images: Int
  public var limits: VMap
  public var logicalBytes: Int
  public var machines: Int
  public var org: Value?
  public var snapshots: Int
  public var storage: Value?
  public var storedBytes: Int
}

/// UsageLoadMatch is the typed request payload for Usage.load.
public struct UsageLoadMatch {
  public var org: String?
}

/// UsageMachine is the typed data model for the usage_machine entity.
public struct UsageMachine {
  public var computeUsd: Double
  public var deletedAt: String?
  public var diskGiBSeconds: Int
  public var diskUsd: Double
  public var egressBytes: Int
  public var egressUsd: Double
  public var free: Bool
  public var gpuSeconds: Int?
  public var gpuType: String?
  public var gpuUsd: Double?
  public var gpus: Int?
  public var id: String
  public var memGiBSeconds: Double
  public var metadata: VMap
  public var name: Value
  public var runningSeconds: Int
  public var vcpuSeconds: Int
}

/// UsageMachineListMatch is the typed request payload for UsageMachine.list.
public struct UsageMachineListMatch {
  public var from: String?
  public var limit: Int?
  public var metadata: [Value]?
  public var offset: Int?
  public var order: String?
  public var org: String?
  public var q: String?
  public var sort: String?
  public var to: String?
}

/// Webhook is the typed data model for the webhook entity.
public struct Webhook {
  public var createdAt: String
  public var description: String
  public var disabledReason: String?
  public var enabled: Bool
  public var events: [Value]
  public var failingSince: String?
  public var id: String
  public var orgId: String
  public var secret: String?
  public var updatedAt: String
  public var url: String
}

/// WebhookLoadMatch is the typed request payload for Webhook.load.
public struct WebhookLoadMatch {
  public var id: String
  public var orgId: String
}

/// WebhookListMatch is the typed request payload for Webhook.list.
public struct WebhookListMatch {
  public var orgId: String
}

/// WebhookCreateData is the typed request payload for Webhook.create.
public struct WebhookCreateData {
  public var orgId: String
  public var description: String?
  public var enabled: Bool?
  public var events: [Value]
  public var url: String
}

/// WebhookUpdateData is the typed request payload for Webhook.update.
public struct WebhookUpdateData {
  public var id: String
  public var orgId: String
  public var description: String?
  public var enabled: Bool?
  public var events: [Value]?
  public var url: String?
}

/// WebhookRemoveMatch is the typed request payload for Webhook.remove.
public struct WebhookRemoveMatch {
  public var id: String
  public var orgId: String
}

