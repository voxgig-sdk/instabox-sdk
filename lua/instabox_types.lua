-- Typed models for the Instabox SDK (LuaLS annotations).
--
-- GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
-- params (op.<name>.points[].g.params[]). Field/param types come from the
-- canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
-- @voxgig/apidef VALID_CANON). Annotations only — no runtime effect. Do not
-- edit by hand.

---@class ActivityLease
---@field expiresAt string
---@field id string
---@field machineId string
---@field ttlSeconds? number

---@class ActivityLeaseUpdateData
---@field id string
---@field machine_id string
---@field ttlSeconds? number

---@class ActivityLeaseRemoveMatch
---@field id string
---@field machine_id string

---@class App

---@class AppLoadMatch
---@field machine_id string

---@class AppTemplate
---@field authorGithub? string
---@field authors? table
---@field availableGpu? string
---@field extras? table
---@field gpus table
---@field id string
---@field installCount? number
---@field installScope? string
---@field kind? string
---@field recipeUrl? string
---@field title string

---@class AppTemplateListMatch
---@field available_for? string
---@field org? string

---@class Delivery
---@field attemptLog table
---@field attempts number
---@field createdAt string
---@field eventId string
---@field eventType string
---@field id string
---@field lastAttemptAt? string
---@field lastError? string
---@field lastStatus? number
---@field nextAttemptAt? string
---@field payload table
---@field retryable boolean
---@field state string

---@class DeliveryListMatch
---@field org_id string
---@field webhook_id string
---@field cursor? string
---@field limit? number

---@class DeliveryUpdateData
---@field id string
---@field org_id string
---@field webhook_id string
---@field attemptLog? table
---@field attempts? number
---@field createdAt? string
---@field eventId? string
---@field eventType? string
---@field lastAttemptAt? string
---@field lastError? string
---@field lastStatus? number
---@field nextAttemptAt? string
---@field payload? table
---@field retryable? boolean
---@field state? string

---@class ExecHistoryEntry
---@field command string
---@field cwd? string
---@field durationMs number
---@field endedAt string
---@field exitCode number
---@field id string
---@field machineId string
---@field outputTruncated boolean
---@field signal? string
---@field startedAt string
---@field status string
---@field stderr? string
---@field stderrBytes number
---@field stdout? string
---@field stdoutBytes number
---@field streamed boolean
---@field timedOut boolean
---@field truncated boolean
---@field userId number

---@class ExecHistoryEntryLoadMatch
---@field id string
---@field machine_id string

---@class ExecHistoryEntryListMatch
---@field machine_id string
---@field cursor? string
---@field limit? number

---@class Export
---@field bytes number
---@field createdAt string
---@field error? string
---@field expiresAt? string
---@field fileName string
---@field id string
---@field machineId? string
---@field name string
---@field orgId string
---@field readyAt? string
---@field requestedBy? number
---@field savedAt? string
---@field sha256? string
---@field snapshotId? string
---@field status string

---@class ExportLoadMatch
---@field id string

---@class ExportCreateData
---@field org_id string
---@field machineId? string
---@field snapshotId? string

---@class ExportSource
---@field dataSizeBytes number
---@field export? table
---@field exportable? boolean
---@field id string
---@field kind string
---@field name string

---@class ExportSourceListMatch
---@field org_id string

---@class FeedbackReport
---@field area? string
---@field client_version? string
---@field command? string
---@field component? string
---@field detail? string
---@field doc_ref? string
---@field error? string
---@field expected? string
---@field id string
---@field os? string
---@field sandbox? string
---@field severity? string
---@field status string
---@field ticket? table
---@field title? string
---@field type? string
---@field workaround? string

---@class FeedbackReportCreateData
---@field area? string
---@field client_version? string
---@field command? string
---@field component string
---@field detail string
---@field doc_ref? string
---@field error? string
---@field expected? string
---@field os? string
---@field sandbox? string
---@field severity? string
---@field title string
---@field type string
---@field workaround? string

---@class File
---@field binary? boolean
---@field content? string
---@field created? boolean
---@field entries? table
---@field modTime? string
---@field mode string
---@field name? string
---@field path? string
---@field sha256? string
---@field size number
---@field target? string
---@field truncated? boolean
---@field type? string

---@class FileLoadMatch
---@field machine_id string
---@field path? string

---@class FileListMatch
---@field machine_id string
---@field path? string

---@class FileUpdateData
---@field machine_id string
---@field mode? string
---@field parent? boolean
---@field path string
---@field token? string
---@field binary? boolean
---@field content? string
---@field created? boolean
---@field entries? table
---@field modTime? string
---@field name? string
---@field sha256? string
---@field size? number
---@field target? string
---@field truncated? boolean
---@field type? string

---@class GithubJob
---@field actor? string
---@field branch? string
---@field commit? string
---@field completedAt? string
---@field completionSource? string
---@field conclusion? string
---@field createdAt string
---@field id number
---@field job? string
---@field labels table
---@field machineId? string
---@field ranOn? string
---@field readyAt? string
---@field reason? string
---@field repo string
---@field size? string
---@field snapshot? string
---@field startedAt? string
---@field state string
---@field wait? string
---@field workflow? string

---@class GithubJobLoadMatch
---@field id number
---@field org_id string

---@class GithubJobListMatch
---@field org_id string
---@field from? string
---@field limit? number
---@field offset? number
---@field state? string
---@field to? string

---@class GithubJobStat
---@field buckets? table
---@field bySize table
---@field days number
---@field jobs number
---@field passed number
---@field perDay table
---@field ran number
---@field run? table
---@field step? number
---@field wait? table

---@class GithubJobStatLoadMatch
---@field org_id string
---@field from? string
---@field step? number
---@field to? string
---@field tz? string

---@class GpuQueue
---@field cancelling? boolean
---@field enqueuedAt string
---@field expiresAt string
---@field gpuType string
---@field gpus number
---@field id string
---@field kind string
---@field machineId string
---@field machineName? string
---@field orgId string
---@field position? number
---@field reason? string
---@field resolvedAt? string
---@field state string

---@class GpuQueueListMatch
---@field cursor? string
---@field limit? number
---@field org_id? string
---@field state? string

---@class GpuQueueRemoveMatch
---@field id string

---@class Identity
---@field audience string
---@field claimMetadata table
---@field createdAt string
---@field header string
---@field hosts table
---@field id string
---@field name string
---@field orgId string
---@field updatedAt string
---@field version number

---@class IdentityListMatch
---@field org_id string

---@class IdentityUpdateData
---@field id string
---@field org_id string
---@field audience? string
---@field claimMetadata? table
---@field header? string
---@field hosts? table

---@class IdentityRemoveMatch
---@field id string
---@field org_id string

---@class Invite
---@field createdAt string
---@field createdBy number
---@field email? string
---@field expiresAt string
---@field id string
---@field orgId string
---@field redeemedAt? string
---@field redeemedBy? number
---@field revokedAt? string
---@field role string

---@class InviteListMatch
---@field org_id string

---@class InviteCreateData
---@field org_id string
---@field email string
---@field role? string

---@class InviteRemoveMatch
---@field id string
---@field org_id string

---@class InviteCode
---@field code string
---@field createdAt string
---@field maxUses number
---@field redeemers table
---@field state string
---@field useCount number

---@class InviteCodeLoadMatch
---@field org_id string

---@class InviteCodeUpdateData
---@field org_id string
---@field code? string
---@field createdAt? string
---@field maxUses? number
---@field redeemers? table
---@field state? string
---@field useCount? number

---@class MacQueue
---@field id? string

---@class MacQueueRemoveMatch
---@field id string

---@class Machine
---@field abuseLock? table
---@field acceptMinimumLease? boolean
---@field appServices? table
---@field appTemplateId? string
---@field apply? string
---@field archiveAt? string|nil
---@field archiveSeconds? number
---@field autoSuspendAfterSeconds number|nil
---@field autoSuspendedAt? string
---@field cancelScheduled? boolean
---@field ciJob? table
---@field cooldownReason? string
---@field cooldownUntil string|nil
---@field createdAt string
---@field createdByApp? table
---@field deleteAfterSeconds? number
---@field deleteAt? string|nil
---@field desiredState string
---@field directSecrets? table
---@field earlyAllowanceEnded? boolean
---@field env? table
---@field envNames? table
---@field envSecrets? table
---@field error? any
---@field failFast? boolean
---@field forkInherited? boolean
---@field forkMade? string
---@field free? boolean
---@field gpu? string
---@field gpuRuntimeExpiredMinutes? number
---@field guestUser string
---@field id string
---@field identities? table
---@field image? any
---@field imageId? string
---@field lastError? table
---@field lastOom? table
---@field lease? any
---@field machine? any
---@field machineId? string
---@field maxRunMinutes number
---@field memMiB? number
---@field metadata table
---@field model? string
---@field name string
---@field networkPolicy? table
---@field oomKills? number
---@field operationId string|nil
---@field orgId string
---@field persistentDiskGiB? number
---@field phase? string
---@field pool? string
---@field queue? table
---@field readyAt? string
---@field revision number
---@field rootDiskGiB? number
---@field runStartedAt string|nil
---@field runtime table
---@field scheduledAt? string
---@field secrets? any
---@field snapshot? table
---@field snapshotId? string
---@field spec table
---@field state string
---@field storage table
---@field suspendable? boolean
---@field template table
---@field templateId? string
---@field templateVersion? string
---@field trigger? string
---@field twin? any
---@field type? string
---@field updatedAt string
---@field vault boolean
---@field vcpus? number

---@class MachineLoadMatch
---@field id string

---@class MachineListMatch
---@field cursor? string
---@field limit? number
---@field metadata? table

---@class MachineCreateData
---@field acceptMinimumLease? boolean
---@field appServices? table
---@field appTemplateId? string
---@field archiveSeconds? number
---@field autoSuspendAfterSeconds? number|nil
---@field deleteAfterSeconds? number
---@field desiredState? string
---@field directSecrets? table
---@field env? table
---@field envSecrets? table
---@field failFast? boolean
---@field gpu? string
---@field identities? table
---@field imageId? string
---@field maxRunMinutes? number
---@field memMiB? number
---@field metadata? table
---@field model? string
---@field name? string
---@field networkPolicy? table
---@field persistentDiskGiB? number
---@field pool? string
---@field queue? table
---@field rootDiskGiB? number
---@field secrets? any
---@field snapshotId? string
---@field templateId? string
---@field templateVersion? string
---@field vault? boolean
---@field vcpus? number

---@class MachineUpdateData
---@field id string
---@field apply? string
---@field autoSuspendAfterSeconds? number|nil
---@field cancelScheduled? boolean
---@field maxRunMinutes? number
---@field memMiB? number
---@field metadata? table
---@field name? string
---@field networkPolicy? table
---@field persistentDiskGiB? number
---@field rootDiskGiB? number
---@field vault? boolean
---@field vcpus? number

---@class MachineRemoveMatch
---@field id string
---@field now? boolean

---@class MachineIdentity
---@field identities table
---@field items table
---@field state string

---@class MachineIdentityLoadMatch
---@field machine_id string

---@class MachineIdentityUpdateData
---@field machine_id string
---@field identities? table

---@class MachineLog
---@field console string
---@field consoleReset? boolean
---@field consoleTruncated? boolean
---@field consoleUnavailable? string
---@field cursor number
---@field machineId string
---@field operations table
---@field state string

---@class MachineLogLoadMatch
---@field machine_id string
---@field after? number
---@field tail? number

---@class MachineMetric
---@field cpuCount number
---@field cpuUsedPct number
---@field diskReadBytesPerSec? number
---@field diskTotal number
---@field diskUsed? number
---@field diskWriteBytesPerSec? number
---@field gpuCount? number
---@field gpuMemTotal? number
---@field gpuMemUsed? number
---@field gpuUsedPct? number
---@field memTotal number
---@field memUsed number
---@field netInBytesPerSec? number
---@field netOutBytesPerSec? number
---@field timestamp string

---@class MachineMetricListMatch
---@field machine_id string
---@field since? string

---@class MachineSecret
---@field directSecrets table
---@field envSecrets table
---@field guest? table
---@field items table
---@field proxy? table
---@field secrets any
---@field usage? table
---@field version number

---@class MachineSecretLoadMatch
---@field machine_id string

---@class MachineSecretCreateData
---@field machine_id string
---@field directSecrets table
---@field envSecrets table
---@field guest? table
---@field items table
---@field proxy? table
---@field secrets any
---@field usage? table
---@field version number

---@class MachineSecretUpdateData
---@field machine_id string
---@field directSecrets? table
---@field envSecrets? table
---@field secrets? any

---@class MachineVault
---@field applied? any
---@field at? string
---@field enabled? boolean
---@field env? table
---@field error? string
---@field files? table
---@field items? table
---@field kept? table
---@field removed? table

---@class MachineVaultLoadMatch
---@field machine_id string

---@class MachineVaultUpdateData
---@field machine_id string
---@field applied? any
---@field at? string
---@field enabled? boolean
---@field env? table
---@field error? string
---@field files? table
---@field items? table
---@field kept? table
---@field removed? table

---@class Me
---@field activated? boolean
---@field admin? boolean
---@field adminUrl? string
---@field allowedSpecs? table
---@field alwaysOnAllowed? boolean
---@field avatarUrl? string
---@field billingEnabled? boolean
---@field csrfToken? string
---@field directSecretRefs? boolean
---@field disabled? boolean
---@field diskResize? string
---@field email? string
---@field emailInvites? boolean
---@field exportOnly? boolean
---@field fixedAutoSuspendSeconds? number
---@field idleChoicesSeconds? table
---@field inviteRequired? boolean
---@field liveResize? string
---@field login string
---@field macQueue? boolean
---@field machineMetrics? boolean
---@field manualLifecycle? boolean
---@field movePersonal? boolean
---@field name? string
---@field networkPolicy? boolean
---@field oauthPublishing? boolean
---@field org? any
---@field orgId? string
---@field paidActivation? boolean
---@field plans? table
---@field resizeRestart? boolean
---@field termsVersion? string
---@field userId number
---@field waitlist? table
---@field webhooksEnabled? boolean
---@field workspaces? table

---@class MeLoadMatch
---@field activated? boolean
---@field admin? boolean
---@field adminUrl? string
---@field allowedSpecs? table
---@field alwaysOnAllowed? boolean
---@field avatarUrl? string
---@field billingEnabled? boolean
---@field csrfToken? string
---@field directSecretRefs? boolean
---@field disabled? boolean
---@field diskResize? string
---@field email? string
---@field emailInvites? boolean
---@field exportOnly? boolean
---@field fixedAutoSuspendSeconds? number
---@field idleChoicesSeconds? table
---@field inviteRequired? boolean
---@field liveResize? string
---@field login? string
---@field macQueue? boolean
---@field machineMetrics? boolean
---@field manualLifecycle? boolean
---@field movePersonal? boolean
---@field name? string
---@field networkPolicy? boolean
---@field oauthPublishing? boolean
---@field org? any
---@field orgId? string
---@field paidActivation? boolean
---@field plans? table
---@field resizeRestart? boolean
---@field termsVersion? string
---@field userId? number
---@field waitlist? table
---@field webhooksEnabled? boolean
---@field workspaces? table

---@class Member
---@field createdAt string
---@field email? string
---@field id? string
---@field login string
---@field role string
---@field userId number

---@class MemberListMatch
---@field org_id string

---@class MemberUpdateData
---@field id number
---@field org_id string
---@field role? string

---@class MemberRemoveMatch
---@field id number
---@field org_id string

---@class OomClaim
---@field anonRssBytes number
---@field at string
---@field bootId? string
---@field cgroup boolean
---@field pid number
---@field process string
---@field rssBytes number
---@field uid? number

---@class OomClaimCreateData
---@field machine_id string
---@field bootId string
---@field cgroup boolean

---@class Operation
---@field createdAt string
---@field error any
---@field forkInherited? boolean
---@field forkMade? string
---@field id string
---@field machine? any
---@field machineId string
---@field phase? string
---@field scheduledAt? string
---@field state string
---@field trigger? string
---@field twin? any
---@field type string
---@field updatedAt string

---@class OperationLoadMatch
---@field id string
---@field wait? string

---@class Org
---@field allowedSpecs? table
---@field billing? table
---@field cardMissingAt? string
---@field createdAt string
---@field disabledAt? string
---@field id string
---@field kind string
---@field limits? table
---@field name string
---@field personal boolean
---@field purgeAt? string
---@field role? string
---@field tier string
---@field usage? table

---@class OrgLoadMatch
---@field id string
---@field period? string

---@class OrgListMatch
---@field allowedSpecs? table
---@field billing? table
---@field cardMissingAt? string
---@field createdAt? string
---@field disabledAt? string
---@field id? string
---@field kind? string
---@field limits? table
---@field name? string
---@field personal? boolean
---@field purgeAt? string
---@field role? string
---@field tier? string
---@field usage? table

---@class OrgUpdateData
---@field id string
---@field name? string

---@class Port
---@field access string
---@field address? string
---@field createdAt string
---@field expiresAt? nil
---@field id string
---@field machineId string
---@field name string
---@field port number
---@field protocol? string
---@field rotateToken? boolean
---@field token? string
---@field tokenUrl? string
---@field url string

---@class PortListMatch
---@field access? string
---@field address? string
---@field createdAt? string
---@field expiresAt? nil
---@field id? string
---@field machineId? string
---@field name? string
---@field port? number
---@field protocol? string
---@field rotateToken? boolean
---@field token? string
---@field tokenUrl? string
---@field url? string

---@class PortCreateData
---@field machine_id string
---@field access? string
---@field name? string
---@field port number
---@field protocol? string
---@field rotateToken? boolean

---@class PortRemoveMatch
---@field id number
---@field machine_id string

---@class Process
---@field command string
---@field cpuPercent number
---@field elapsedSeconds number
---@field memPercent number
---@field pid number
---@field ppid number
---@field user string

---@class ProcessListMatch
---@field machine_id string
---@field all? boolean

---@class Secret
---@field createdAt string
---@field delivery string
---@field hosts table
---@field id string
---@field name string
---@field orgId string
---@field size number
---@field updatedAt string
---@field value? string
---@field version number

---@class SecretListMatch
---@field org_id string

---@class SecretUpdateData
---@field id string
---@field org_id string
---@field delivery? string
---@field hosts? table
---@field value? string

---@class SecretRemoveMatch
---@field id string
---@field org_id string

---@class SecretImport
---@field delivery? string
---@field hosts? table
---@field items table
---@field values? table

---@class SecretImportCreateData
---@field org_id string
---@field delivery string
---@field hosts? table
---@field values table

---@class Snapshot
---@field createdAt string
---@field dataSizeBytes? number
---@field defaultSpec? any
---@field description? string
---@field error? string
---@field exclusiveBytes? number
---@field forFork? boolean
---@field guestUser? string
---@field id string
---@field name string
---@field orgId string
---@field publishedAt? string
---@field publisherLogin? string
---@field rootOnly? boolean
---@field rootSizeBytes number
---@field sizeLocked? boolean
---@field sourceMachineId string
---@field sourceSnapshotSeq number
---@field status string
---@field template table
---@field visibility? string

---@class SnapshotLoadMatch
---@field id string

---@class SnapshotListMatch
---@field createdAt? string
---@field dataSizeBytes? number
---@field defaultSpec? any
---@field description? string
---@field error? string
---@field exclusiveBytes? number
---@field forFork? boolean
---@field guestUser? string
---@field id? string
---@field name? string
---@field orgId? string
---@field publishedAt? string
---@field publisherLogin? string
---@field rootOnly? boolean
---@field rootSizeBytes? number
---@field sizeLocked? boolean
---@field sourceMachineId? string
---@field sourceSnapshotSeq? number
---@field status? string
---@field template? table
---@field visibility? string

---@class SnapshotCreateData
---@field machine_id string
---@field description? string
---@field forFork? boolean
---@field name string
---@field rootOnly? boolean

---@class SnapshotRemoveMatch
---@field id string

---@class SshToken
---@field background? boolean
---@field backgroundActive? boolean
---@field command? string
---@field createdAt? string
---@field expiresAt? string
---@field host? string
---@field hostKeyFingerprint? string
---@field id string
---@field machineId? string
---@field moshCommand? string
---@field name string
---@field noExpiry? boolean
---@field port? number
---@field revokedAt? string
---@field token? string
---@field ttlSeconds? number

---@class SshTokenListMatch
---@field machine_id string

---@class SshTokenCreateData
---@field machine_id string
---@field background? boolean
---@field name? string
---@field noExpiry? boolean
---@field ttlSeconds? number

---@class SshTokenRemoveMatch
---@field id string
---@field machine_id string

---@class Template
---@field arch string
---@field capabilities? table
---@field creatable? boolean
---@field default? boolean
---@field defaultSpec table
---@field description? string
---@field digest string
---@field gpu? boolean
---@field gpuMode? string
---@field gpuTypes? table
---@field hidden? boolean
---@field id string
---@field kernel? string
---@field latest? boolean
---@field minimumLease? any
---@field os? string
---@field ownSize? boolean
---@field pool? string
---@field preboot? boolean
---@field prebootSpecs? table
---@field restricted? boolean
---@field runtime? table
---@field sizes? table
---@field staged? boolean
---@field version string

---@class TemplateListMatch
---@field org_id? string

---@class UploadUrl
---@field expiresAt string
---@field expiresInSeconds? number
---@field maxBytes number
---@field method string
---@field mode? string
---@field parents? boolean
---@field path string
---@field url string

---@class UploadUrlCreateData
---@field machine_id string
---@field expiresInSeconds? number
---@field mode? string
---@field parents? boolean
---@field path string

---@class Usage
---@field allocatedDiskGiB? number
---@field computedAt string|nil
---@field cost? any
---@field exclusiveBytes number
---@field images number
---@field limits table
---@field logicalBytes number
---@field machines number
---@field org? any
---@field snapshots number
---@field storage? any
---@field storedBytes number

---@class UsageLoadMatch
---@field org? string

---@class UsageMachine
---@field computeUSD number
---@field deletedAt? string
---@field diskGiBSeconds number
---@field diskUSD number
---@field egressBytes number
---@field egressUSD number
---@field free boolean
---@field gpuSeconds? number
---@field gpuType? string
---@field gpuUSD? number
---@field gpus? number
---@field id string
---@field memGiBSeconds number
---@field metadata table
---@field name string|nil
---@field runningSeconds number
---@field vcpuSeconds number

---@class UsageMachineListMatch
---@field from? string
---@field limit? number
---@field metadata? table
---@field offset? number
---@field order? string
---@field org? string
---@field q? string
---@field sort? string
---@field to? string

---@class Webhook
---@field createdAt string
---@field description string
---@field disabledReason? string
---@field enabled boolean
---@field events table
---@field failingSince? string
---@field id string
---@field orgId string
---@field secret? string
---@field updatedAt string
---@field url string

---@class WebhookLoadMatch
---@field id string
---@field org_id string

---@class WebhookListMatch
---@field org_id string

---@class WebhookCreateData
---@field org_id string
---@field description? string
---@field enabled? boolean
---@field events table
---@field url string

---@class WebhookUpdateData
---@field id string
---@field org_id string
---@field description? string
---@field enabled? boolean
---@field events? table
---@field url? string

---@class WebhookRemoveMatch
---@field id string
---@field org_id string

local M = {}

return M
