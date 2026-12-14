// Typed reference models for the Instabox SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels (source of truth: @voxgig/apidef VALID_CANON). Do
// not edit by hand.
//
// These records are documentation/DX reference shapes ONLY. The SDK ops take
// and return the loose object model (Dictionary<string, object?> / object?) at
// runtime, so these types are not wired into the op signatures — use them to
// describe a payload before converting it to a dictionary. Optional (req:false)
// keys are modelled as nullable properties.

namespace InstaboxSdk.Types;

public record ActivityLease
{
    public string expiresAt { get; init; }
    public string id { get; init; }
    public string machineId { get; init; }
    public long? ttlSeconds { get; init; }
}

public record ActivityLeaseUpdateData
{
    public string id { get; init; }
    public string machine_id { get; init; }
    public long? ttlSeconds { get; init; }
}

public record ActivityLeaseRemoveMatch
{
    public string id { get; init; }
    public string machine_id { get; init; }
}

public record App();

public record AppLoadMatch
{
    public string machine_id { get; init; }
}

public record AppTemplate
{
    public string? authorGithub { get; init; }
    public List<object?>? authors { get; init; }
    public string? availableGpu { get; init; }
    public List<object?>? extras { get; init; }
    public List<object?> gpus { get; init; }
    public string id { get; init; }
    public long? installCount { get; init; }
    public string? installScope { get; init; }
    public string? kind { get; init; }
    public string? recipeUrl { get; init; }
    public string title { get; init; }
}

public record AppTemplateListMatch
{
    public string? available_for { get; init; }
    public string? org { get; init; }
}

public record Delivery
{
    public List<object?> attemptLog { get; init; }
    public long attempts { get; init; }
    public string createdAt { get; init; }
    public string eventId { get; init; }
    public string eventType { get; init; }
    public string id { get; init; }
    public string? lastAttemptAt { get; init; }
    public string? lastError { get; init; }
    public long? lastStatus { get; init; }
    public string? nextAttemptAt { get; init; }
    public Dictionary<string, object?> payload { get; init; }
    public bool retryable { get; init; }
    public string state { get; init; }
}

public record DeliveryListMatch
{
    public string org_id { get; init; }
    public string webhook_id { get; init; }
    public string? cursor { get; init; }
    public long? limit { get; init; }
}

public record DeliveryUpdateData
{
    public string id { get; init; }
    public string org_id { get; init; }
    public string webhook_id { get; init; }
    public List<object?>? attemptLog { get; init; }
    public long? attempts { get; init; }
    public string? createdAt { get; init; }
    public string? eventId { get; init; }
    public string? eventType { get; init; }
    public string? lastAttemptAt { get; init; }
    public string? lastError { get; init; }
    public long? lastStatus { get; init; }
    public string? nextAttemptAt { get; init; }
    public Dictionary<string, object?>? payload { get; init; }
    public bool? retryable { get; init; }
    public string? state { get; init; }
}

public record ExecHistoryEntry
{
    public string command { get; init; }
    public string? cwd { get; init; }
    public long durationMs { get; init; }
    public string endedAt { get; init; }
    public long exitCode { get; init; }
    public string id { get; init; }
    public string machineId { get; init; }
    public bool outputTruncated { get; init; }
    public string? signal { get; init; }
    public string startedAt { get; init; }
    public string status { get; init; }
    public string? stderr { get; init; }
    public long stderrBytes { get; init; }
    public string? stdout { get; init; }
    public long stdoutBytes { get; init; }
    public bool streamed { get; init; }
    public bool timedOut { get; init; }
    public bool truncated { get; init; }
    public long userId { get; init; }
}

public record ExecHistoryEntryLoadMatch
{
    public string id { get; init; }
    public string machine_id { get; init; }
}

public record ExecHistoryEntryListMatch
{
    public string machine_id { get; init; }
    public string? cursor { get; init; }
    public long? limit { get; init; }
}

public record Export
{
    public long bytes { get; init; }
    public string createdAt { get; init; }
    public string? error { get; init; }
    public string? expiresAt { get; init; }
    public string fileName { get; init; }
    public string id { get; init; }
    public string? machineId { get; init; }
    public string name { get; init; }
    public string orgId { get; init; }
    public string? readyAt { get; init; }
    public long? requestedBy { get; init; }
    public string? savedAt { get; init; }
    public string? sha256 { get; init; }
    public string? snapshotId { get; init; }
    public string status { get; init; }
}

public record ExportLoadMatch
{
    public string id { get; init; }
}

public record ExportCreateData
{
    public string org_id { get; init; }
    public string? machineId { get; init; }
    public string? snapshotId { get; init; }
}

public record ExportSource
{
    public long dataSizeBytes { get; init; }
    public Dictionary<string, object?>? export { get; init; }
    public bool? exportable { get; init; }
    public string id { get; init; }
    public string kind { get; init; }
    public string name { get; init; }
}

public record ExportSourceListMatch
{
    public string org_id { get; init; }
}

public record FeedbackReport
{
    public string? area { get; init; }
    public string? client_version { get; init; }
    public string? command { get; init; }
    public string? component { get; init; }
    public string? detail { get; init; }
    public string? doc_ref { get; init; }
    public string? error { get; init; }
    public string? expected { get; init; }
    public string id { get; init; }
    public string? os { get; init; }
    public string? sandbox { get; init; }
    public string? severity { get; init; }
    public string status { get; init; }
    public Dictionary<string, object?>? ticket { get; init; }
    public string? title { get; init; }
    public string? type { get; init; }
    public string? workaround { get; init; }
}

public record FeedbackReportCreateData
{
    public string? area { get; init; }
    public string? client_version { get; init; }
    public string? command { get; init; }
    public string component { get; init; }
    public string detail { get; init; }
    public string? doc_ref { get; init; }
    public string? error { get; init; }
    public string? expected { get; init; }
    public string? os { get; init; }
    public string? sandbox { get; init; }
    public string? severity { get; init; }
    public string title { get; init; }
    public string type { get; init; }
    public string? workaround { get; init; }
}

public record File
{
    public bool? binary { get; init; }
    public string? content { get; init; }
    public bool? created { get; init; }
    public List<object?>? entries { get; init; }
    public string? modTime { get; init; }
    public string mode { get; init; }
    public string? name { get; init; }
    public string? path { get; init; }
    public string? sha256 { get; init; }
    public long size { get; init; }
    public string? target { get; init; }
    public bool? truncated { get; init; }
    public string? type { get; init; }
}

public record FileLoadMatch
{
    public string machine_id { get; init; }
    public string? path { get; init; }
}

public record FileListMatch
{
    public string machine_id { get; init; }
    public string? path { get; init; }
}

public record FileUpdateData
{
    public string machine_id { get; init; }
    public string? mode { get; init; }
    public bool? parent { get; init; }
    public string path { get; init; }
    public string? token { get; init; }
    public bool? binary { get; init; }
    public string? content { get; init; }
    public bool? created { get; init; }
    public List<object?>? entries { get; init; }
    public string? modTime { get; init; }
    public string? name { get; init; }
    public string? sha256 { get; init; }
    public long? size { get; init; }
    public string? target { get; init; }
    public bool? truncated { get; init; }
    public string? type { get; init; }
}

public record GithubJob
{
    public string? actor { get; init; }
    public string? branch { get; init; }
    public string? commit { get; init; }
    public string? completedAt { get; init; }
    public string? completionSource { get; init; }
    public string? conclusion { get; init; }
    public string createdAt { get; init; }
    public long id { get; init; }
    public string? job { get; init; }
    public List<object?> labels { get; init; }
    public string? machineId { get; init; }
    public string? ranOn { get; init; }
    public string? readyAt { get; init; }
    public string? reason { get; init; }
    public string repo { get; init; }
    public string? size { get; init; }
    public string? snapshot { get; init; }
    public string? startedAt { get; init; }
    public string state { get; init; }
    public string? wait { get; init; }
    public string? workflow { get; init; }
}

public record GithubJobLoadMatch
{
    public long id { get; init; }
    public string org_id { get; init; }
}

public record GithubJobListMatch
{
    public string org_id { get; init; }
    public string? from { get; init; }
    public long? limit { get; init; }
    public long? offset { get; init; }
    public string? state { get; init; }
    public string? to { get; init; }
}

public record GithubJobStat
{
    public List<object?>? buckets { get; init; }
    public List<object?> bySize { get; init; }
    public long days { get; init; }
    public long jobs { get; init; }
    public long passed { get; init; }
    public List<object?> perDay { get; init; }
    public long ran { get; init; }
    public Dictionary<string, object?>? run { get; init; }
    public long? step { get; init; }
    public Dictionary<string, object?>? wait { get; init; }
}

public record GithubJobStatLoadMatch
{
    public string org_id { get; init; }
    public string? from { get; init; }
    public long? step { get; init; }
    public string? to { get; init; }
    public string? tz { get; init; }
}

public record GpuQueue
{
    public bool? cancelling { get; init; }
    public string enqueuedAt { get; init; }
    public string expiresAt { get; init; }
    public string gpuType { get; init; }
    public long gpus { get; init; }
    public string id { get; init; }
    public string kind { get; init; }
    public string machineId { get; init; }
    public string? machineName { get; init; }
    public string orgId { get; init; }
    public long? position { get; init; }
    public string? reason { get; init; }
    public string? resolvedAt { get; init; }
    public string state { get; init; }
}

public record GpuQueueListMatch
{
    public string? cursor { get; init; }
    public long? limit { get; init; }
    public string? org_id { get; init; }
    public string? state { get; init; }
}

public record GpuQueueRemoveMatch
{
    public string id { get; init; }
}

public record Identity
{
    public string audience { get; init; }
    public List<object?> claimMetadata { get; init; }
    public string createdAt { get; init; }
    public string header { get; init; }
    public List<object?> hosts { get; init; }
    public string id { get; init; }
    public string name { get; init; }
    public string orgId { get; init; }
    public string updatedAt { get; init; }
    public long version { get; init; }
}

public record IdentityListMatch
{
    public string org_id { get; init; }
}

public record IdentityUpdateData
{
    public string id { get; init; }
    public string org_id { get; init; }
    public string? audience { get; init; }
    public List<object?>? claimMetadata { get; init; }
    public string? header { get; init; }
    public List<object?>? hosts { get; init; }
}

public record IdentityRemoveMatch
{
    public string id { get; init; }
    public string org_id { get; init; }
}

public record Invite
{
    public string createdAt { get; init; }
    public long createdBy { get; init; }
    public string? email { get; init; }
    public string expiresAt { get; init; }
    public string id { get; init; }
    public string orgId { get; init; }
    public string? redeemedAt { get; init; }
    public long? redeemedBy { get; init; }
    public string? revokedAt { get; init; }
    public string role { get; init; }
}

public record InviteListMatch
{
    public string org_id { get; init; }
}

public record InviteCreateData
{
    public string org_id { get; init; }
    public string email { get; init; }
    public string? role { get; init; }
}

public record InviteRemoveMatch
{
    public string id { get; init; }
    public string org_id { get; init; }
}

public record InviteCode
{
    public string code { get; init; }
    public string createdAt { get; init; }
    public long maxUses { get; init; }
    public List<object?> redeemers { get; init; }
    public string state { get; init; }
    public long useCount { get; init; }
}

public record InviteCodeLoadMatch
{
    public string org_id { get; init; }
}

public record InviteCodeUpdateData
{
    public string org_id { get; init; }
    public string? code { get; init; }
    public string? createdAt { get; init; }
    public long? maxUses { get; init; }
    public List<object?>? redeemers { get; init; }
    public string? state { get; init; }
    public long? useCount { get; init; }
}

public record MacQueue
{
    public string? id { get; init; }
}

public record MacQueueRemoveMatch
{
    public string id { get; init; }
}

public record Machine
{
    public Dictionary<string, object?>? abuseLock { get; init; }
    public bool? acceptMinimumLease { get; init; }
    public List<object?>? appServices { get; init; }
    public string? appTemplateId { get; init; }
    public string? apply { get; init; }
    public object? archiveAt { get; init; }
    public long? archiveSeconds { get; init; }
    public object? autoSuspendAfterSeconds { get; init; }
    public string? autoSuspendedAt { get; init; }
    public bool? cancelScheduled { get; init; }
    public Dictionary<string, object?>? ciJob { get; init; }
    public string? cooldownReason { get; init; }
    public object? cooldownUntil { get; init; }
    public string createdAt { get; init; }
    public Dictionary<string, object?>? createdByApp { get; init; }
    public long? deleteAfterSeconds { get; init; }
    public object? deleteAt { get; init; }
    public string desiredState { get; init; }
    public List<object?>? directSecrets { get; init; }
    public bool? earlyAllowanceEnded { get; init; }
    public Dictionary<string, object?>? env { get; init; }
    public List<object?>? envNames { get; init; }
    public List<object?>? envSecrets { get; init; }
    public object? error { get; init; }
    public bool? failFast { get; init; }
    public bool? forkInherited { get; init; }
    public string? forkMade { get; init; }
    public bool? free { get; init; }
    public string? gpu { get; init; }
    public long? gpuRuntimeExpiredMinutes { get; init; }
    public string guestUser { get; init; }
    public string id { get; init; }
    public List<object?>? identities { get; init; }
    public object? image { get; init; }
    public string? imageId { get; init; }
    public Dictionary<string, object?>? lastError { get; init; }
    public Dictionary<string, object?>? lastOom { get; init; }
    public object? lease { get; init; }
    public object? machine { get; init; }
    public string? machineId { get; init; }
    public long maxRunMinutes { get; init; }
    public long? memMiB { get; init; }
    public Dictionary<string, object?> metadata { get; init; }
    public string? model { get; init; }
    public string name { get; init; }
    public Dictionary<string, object?>? networkPolicy { get; init; }
    public long? oomKills { get; init; }
    public object? operationId { get; init; }
    public string orgId { get; init; }
    public long? persistentDiskGiB { get; init; }
    public string? phase { get; init; }
    public string? pool { get; init; }
    public Dictionary<string, object?>? queue { get; init; }
    public string? readyAt { get; init; }
    public long revision { get; init; }
    public long? rootDiskGiB { get; init; }
    public object? runStartedAt { get; init; }
    public Dictionary<string, object?> runtime { get; init; }
    public string? scheduledAt { get; init; }
    public object? secrets { get; init; }
    public Dictionary<string, object?>? snapshot { get; init; }
    public string? snapshotId { get; init; }
    public Dictionary<string, object?> spec { get; init; }
    public string state { get; init; }
    public Dictionary<string, object?> storage { get; init; }
    public bool? suspendable { get; init; }
    public Dictionary<string, object?> template { get; init; }
    public string? templateId { get; init; }
    public string? templateVersion { get; init; }
    public string? trigger { get; init; }
    public object? twin { get; init; }
    public string? type { get; init; }
    public string updatedAt { get; init; }
    public bool vault { get; init; }
    public long? vcpus { get; init; }
}

public record MachineLoadMatch
{
    public string id { get; init; }
}

public record MachineListMatch
{
    public string? cursor { get; init; }
    public long? limit { get; init; }
    public List<object?>? metadata { get; init; }
}

public record MachineCreateData
{
    public bool? acceptMinimumLease { get; init; }
    public List<object?>? appServices { get; init; }
    public string? appTemplateId { get; init; }
    public long? archiveSeconds { get; init; }
    public object? autoSuspendAfterSeconds { get; init; }
    public long? deleteAfterSeconds { get; init; }
    public string? desiredState { get; init; }
    public List<object?>? directSecrets { get; init; }
    public Dictionary<string, object?>? env { get; init; }
    public List<object?>? envSecrets { get; init; }
    public bool? failFast { get; init; }
    public string? gpu { get; init; }
    public List<object?>? identities { get; init; }
    public string? imageId { get; init; }
    public long? maxRunMinutes { get; init; }
    public long? memMiB { get; init; }
    public Dictionary<string, object?>? metadata { get; init; }
    public string? model { get; init; }
    public string? name { get; init; }
    public Dictionary<string, object?>? networkPolicy { get; init; }
    public long? persistentDiskGiB { get; init; }
    public string? pool { get; init; }
    public Dictionary<string, object?>? queue { get; init; }
    public long? rootDiskGiB { get; init; }
    public object? secrets { get; init; }
    public string? snapshotId { get; init; }
    public string? templateId { get; init; }
    public string? templateVersion { get; init; }
    public bool? vault { get; init; }
    public long? vcpus { get; init; }
}

public record MachineUpdateData
{
    public string id { get; init; }
    public string? apply { get; init; }
    public object? autoSuspendAfterSeconds { get; init; }
    public bool? cancelScheduled { get; init; }
    public long? maxRunMinutes { get; init; }
    public long? memMiB { get; init; }
    public Dictionary<string, object?>? metadata { get; init; }
    public string? name { get; init; }
    public Dictionary<string, object?>? networkPolicy { get; init; }
    public long? persistentDiskGiB { get; init; }
    public long? rootDiskGiB { get; init; }
    public bool? vault { get; init; }
    public long? vcpus { get; init; }
}

public record MachineRemoveMatch
{
    public string id { get; init; }
    public bool? now { get; init; }
}

public record MachineIdentity
{
    public List<object?> identities { get; init; }
    public List<object?> items { get; init; }
    public string state { get; init; }
}

public record MachineIdentityLoadMatch
{
    public string machine_id { get; init; }
}

public record MachineIdentityUpdateData
{
    public string machine_id { get; init; }
    public List<object?>? identities { get; init; }
}

public record MachineLog
{
    public string console { get; init; }
    public bool? consoleReset { get; init; }
    public bool? consoleTruncated { get; init; }
    public string? consoleUnavailable { get; init; }
    public long cursor { get; init; }
    public string machineId { get; init; }
    public List<object?> operations { get; init; }
    public string state { get; init; }
}

public record MachineLogLoadMatch
{
    public string machine_id { get; init; }
    public long? after { get; init; }
    public long? tail { get; init; }
}

public record MachineMetric
{
    public long cpuCount { get; init; }
    public double cpuUsedPct { get; init; }
    public double? diskReadBytesPerSec { get; init; }
    public long diskTotal { get; init; }
    public long? diskUsed { get; init; }
    public double? diskWriteBytesPerSec { get; init; }
    public long? gpuCount { get; init; }
    public long? gpuMemTotal { get; init; }
    public long? gpuMemUsed { get; init; }
    public double? gpuUsedPct { get; init; }
    public long memTotal { get; init; }
    public long memUsed { get; init; }
    public double? netInBytesPerSec { get; init; }
    public double? netOutBytesPerSec { get; init; }
    public string timestamp { get; init; }
}

public record MachineMetricListMatch
{
    public string machine_id { get; init; }
    public string? since { get; init; }
}

public record MachineSecret
{
    public List<object?> directSecrets { get; init; }
    public List<object?> envSecrets { get; init; }
    public Dictionary<string, object?>? guest { get; init; }
    public List<object?> items { get; init; }
    public Dictionary<string, object?>? proxy { get; init; }
    public object? secrets { get; init; }
    public List<object?>? usage { get; init; }
    public long version { get; init; }
}

public record MachineSecretLoadMatch
{
    public string machine_id { get; init; }
}

public record MachineSecretCreateData
{
    public string machine_id { get; init; }
    public List<object?> directSecrets { get; init; }
    public List<object?> envSecrets { get; init; }
    public Dictionary<string, object?>? guest { get; init; }
    public List<object?> items { get; init; }
    public Dictionary<string, object?>? proxy { get; init; }
    public object? secrets { get; init; }
    public List<object?>? usage { get; init; }
    public long version { get; init; }
}

public record MachineSecretUpdateData
{
    public string machine_id { get; init; }
    public List<object?>? directSecrets { get; init; }
    public List<object?>? envSecrets { get; init; }
    public object? secrets { get; init; }
}

public record MachineVault
{
    public object? applied { get; init; }
    public string? at { get; init; }
    public bool? enabled { get; init; }
    public List<object?>? env { get; init; }
    public string? error { get; init; }
    public List<object?>? files { get; init; }
    public List<object?>? items { get; init; }
    public List<object?>? kept { get; init; }
    public List<object?>? removed { get; init; }
}

public record MachineVaultLoadMatch
{
    public string machine_id { get; init; }
}

public record MachineVaultUpdateData
{
    public string machine_id { get; init; }
    public object? applied { get; init; }
    public string? at { get; init; }
    public bool? enabled { get; init; }
    public List<object?>? env { get; init; }
    public string? error { get; init; }
    public List<object?>? files { get; init; }
    public List<object?>? items { get; init; }
    public List<object?>? kept { get; init; }
    public List<object?>? removed { get; init; }
}

public record Me
{
    public bool? activated { get; init; }
    public bool? admin { get; init; }
    public string? adminUrl { get; init; }
    public List<object?>? allowedSpecs { get; init; }
    public bool? alwaysOnAllowed { get; init; }
    public string? avatarUrl { get; init; }
    public bool? billingEnabled { get; init; }
    public string? csrfToken { get; init; }
    public bool? directSecretRefs { get; init; }
    public bool? disabled { get; init; }
    public string? diskResize { get; init; }
    public string? email { get; init; }
    public bool? emailInvites { get; init; }
    public bool? exportOnly { get; init; }
    public long? fixedAutoSuspendSeconds { get; init; }
    public List<object?>? idleChoicesSeconds { get; init; }
    public bool? inviteRequired { get; init; }
    public string? liveResize { get; init; }
    public string login { get; init; }
    public bool? macQueue { get; init; }
    public bool? machineMetrics { get; init; }
    public bool? manualLifecycle { get; init; }
    public bool? movePersonal { get; init; }
    public string? name { get; init; }
    public bool? networkPolicy { get; init; }
    public bool? oauthPublishing { get; init; }
    public object? org { get; init; }
    public string? orgId { get; init; }
    public bool? paidActivation { get; init; }
    public List<object?>? plans { get; init; }
    public bool? resizeRestart { get; init; }
    public string? termsVersion { get; init; }
    public long userId { get; init; }
    public Dictionary<string, object?>? waitlist { get; init; }
    public bool? webhooksEnabled { get; init; }
    public List<object?>? workspaces { get; init; }
}

public record MeLoadMatch
{
    public bool? activated { get; init; }
    public bool? admin { get; init; }
    public string? adminUrl { get; init; }
    public List<object?>? allowedSpecs { get; init; }
    public bool? alwaysOnAllowed { get; init; }
    public string? avatarUrl { get; init; }
    public bool? billingEnabled { get; init; }
    public string? csrfToken { get; init; }
    public bool? directSecretRefs { get; init; }
    public bool? disabled { get; init; }
    public string? diskResize { get; init; }
    public string? email { get; init; }
    public bool? emailInvites { get; init; }
    public bool? exportOnly { get; init; }
    public long? fixedAutoSuspendSeconds { get; init; }
    public List<object?>? idleChoicesSeconds { get; init; }
    public bool? inviteRequired { get; init; }
    public string? liveResize { get; init; }
    public string? login { get; init; }
    public bool? macQueue { get; init; }
    public bool? machineMetrics { get; init; }
    public bool? manualLifecycle { get; init; }
    public bool? movePersonal { get; init; }
    public string? name { get; init; }
    public bool? networkPolicy { get; init; }
    public bool? oauthPublishing { get; init; }
    public object? org { get; init; }
    public string? orgId { get; init; }
    public bool? paidActivation { get; init; }
    public List<object?>? plans { get; init; }
    public bool? resizeRestart { get; init; }
    public string? termsVersion { get; init; }
    public long? userId { get; init; }
    public Dictionary<string, object?>? waitlist { get; init; }
    public bool? webhooksEnabled { get; init; }
    public List<object?>? workspaces { get; init; }
}

public record Member
{
    public string createdAt { get; init; }
    public string? email { get; init; }
    public string? id { get; init; }
    public string login { get; init; }
    public string role { get; init; }
    public long userId { get; init; }
}

public record MemberListMatch
{
    public string org_id { get; init; }
}

public record MemberUpdateData
{
    public long id { get; init; }
    public string org_id { get; init; }
    public string? role { get; init; }
}

public record MemberRemoveMatch
{
    public long id { get; init; }
    public string org_id { get; init; }
}

public record OomClaim
{
    public long anonRssBytes { get; init; }
    public string at { get; init; }
    public string? bootId { get; init; }
    public bool cgroup { get; init; }
    public long pid { get; init; }
    public string process { get; init; }
    public long rssBytes { get; init; }
    public long? uid { get; init; }
}

public record OomClaimCreateData
{
    public string machine_id { get; init; }
    public string bootId { get; init; }
    public bool cgroup { get; init; }
}

public record Operation
{
    public string createdAt { get; init; }
    public object? error { get; init; }
    public bool? forkInherited { get; init; }
    public string? forkMade { get; init; }
    public string id { get; init; }
    public object? machine { get; init; }
    public string machineId { get; init; }
    public string? phase { get; init; }
    public string? scheduledAt { get; init; }
    public string state { get; init; }
    public string? trigger { get; init; }
    public object? twin { get; init; }
    public string type { get; init; }
    public string updatedAt { get; init; }
}

public record OperationLoadMatch
{
    public string id { get; init; }
    public string? wait { get; init; }
}

public record Org
{
    public List<object?>? allowedSpecs { get; init; }
    public Dictionary<string, object?>? billing { get; init; }
    public string? cardMissingAt { get; init; }
    public string createdAt { get; init; }
    public string? disabledAt { get; init; }
    public string id { get; init; }
    public string kind { get; init; }
    public Dictionary<string, object?>? limits { get; init; }
    public string name { get; init; }
    public bool personal { get; init; }
    public string? purgeAt { get; init; }
    public string? role { get; init; }
    public string tier { get; init; }
    public Dictionary<string, object?>? usage { get; init; }
}

public record OrgLoadMatch
{
    public string id { get; init; }
    public string? period { get; init; }
}

public record OrgListMatch
{
    public List<object?>? allowedSpecs { get; init; }
    public Dictionary<string, object?>? billing { get; init; }
    public string? cardMissingAt { get; init; }
    public string? createdAt { get; init; }
    public string? disabledAt { get; init; }
    public string? id { get; init; }
    public string? kind { get; init; }
    public Dictionary<string, object?>? limits { get; init; }
    public string? name { get; init; }
    public bool? personal { get; init; }
    public string? purgeAt { get; init; }
    public string? role { get; init; }
    public string? tier { get; init; }
    public Dictionary<string, object?>? usage { get; init; }
}

public record OrgUpdateData
{
    public string id { get; init; }
    public string? name { get; init; }
}

public record Port
{
    public string access { get; init; }
    public string? address { get; init; }
    public string createdAt { get; init; }
    public object? expiresAt { get; init; }
    public string id { get; init; }
    public string machineId { get; init; }
    public string name { get; init; }
    public long port { get; init; }
    public string? protocol { get; init; }
    public bool? rotateToken { get; init; }
    public string? token { get; init; }
    public string? tokenUrl { get; init; }
    public string url { get; init; }
}

public record PortListMatch
{
    public string? access { get; init; }
    public string? address { get; init; }
    public string? createdAt { get; init; }
    public object? expiresAt { get; init; }
    public string? id { get; init; }
    public string? machineId { get; init; }
    public string? name { get; init; }
    public long? port { get; init; }
    public string? protocol { get; init; }
    public bool? rotateToken { get; init; }
    public string? token { get; init; }
    public string? tokenUrl { get; init; }
    public string? url { get; init; }
}

public record PortCreateData
{
    public string machine_id { get; init; }
    public string? access { get; init; }
    public string? name { get; init; }
    public long port { get; init; }
    public string? protocol { get; init; }
    public bool? rotateToken { get; init; }
}

public record PortRemoveMatch
{
    public long id { get; init; }
    public string machine_id { get; init; }
}

public record Process
{
    public string command { get; init; }
    public double cpuPercent { get; init; }
    public long elapsedSeconds { get; init; }
    public double memPercent { get; init; }
    public long pid { get; init; }
    public long ppid { get; init; }
    public string user { get; init; }
}

public record ProcessListMatch
{
    public string machine_id { get; init; }
    public bool? all { get; init; }
}

public record Secret
{
    public string createdAt { get; init; }
    public string delivery { get; init; }
    public List<object?> hosts { get; init; }
    public string id { get; init; }
    public string name { get; init; }
    public string orgId { get; init; }
    public long size { get; init; }
    public string updatedAt { get; init; }
    public string? value { get; init; }
    public long version { get; init; }
}

public record SecretListMatch
{
    public string org_id { get; init; }
}

public record SecretUpdateData
{
    public string id { get; init; }
    public string org_id { get; init; }
    public string? delivery { get; init; }
    public List<object?>? hosts { get; init; }
    public string? value { get; init; }
}

public record SecretRemoveMatch
{
    public string id { get; init; }
    public string org_id { get; init; }
}

public record SecretImport
{
    public string? delivery { get; init; }
    public List<object?>? hosts { get; init; }
    public List<object?> items { get; init; }
    public Dictionary<string, object?>? values { get; init; }
}

public record SecretImportCreateData
{
    public string org_id { get; init; }
    public string delivery { get; init; }
    public List<object?>? hosts { get; init; }
    public Dictionary<string, object?> values { get; init; }
}

public record Snapshot
{
    public string createdAt { get; init; }
    public long? dataSizeBytes { get; init; }
    public object? defaultSpec { get; init; }
    public string? description { get; init; }
    public string? error { get; init; }
    public long? exclusiveBytes { get; init; }
    public bool? forFork { get; init; }
    public string? guestUser { get; init; }
    public string id { get; init; }
    public string name { get; init; }
    public string orgId { get; init; }
    public string? publishedAt { get; init; }
    public string? publisherLogin { get; init; }
    public bool? rootOnly { get; init; }
    public long rootSizeBytes { get; init; }
    public bool? sizeLocked { get; init; }
    public string sourceMachineId { get; init; }
    public long sourceSnapshotSeq { get; init; }
    public string status { get; init; }
    public Dictionary<string, object?> template { get; init; }
    public string? visibility { get; init; }
}

public record SnapshotLoadMatch
{
    public string id { get; init; }
}

public record SnapshotListMatch
{
    public string? createdAt { get; init; }
    public long? dataSizeBytes { get; init; }
    public object? defaultSpec { get; init; }
    public string? description { get; init; }
    public string? error { get; init; }
    public long? exclusiveBytes { get; init; }
    public bool? forFork { get; init; }
    public string? guestUser { get; init; }
    public string? id { get; init; }
    public string? name { get; init; }
    public string? orgId { get; init; }
    public string? publishedAt { get; init; }
    public string? publisherLogin { get; init; }
    public bool? rootOnly { get; init; }
    public long? rootSizeBytes { get; init; }
    public bool? sizeLocked { get; init; }
    public string? sourceMachineId { get; init; }
    public long? sourceSnapshotSeq { get; init; }
    public string? status { get; init; }
    public Dictionary<string, object?>? template { get; init; }
    public string? visibility { get; init; }
}

public record SnapshotCreateData
{
    public string machine_id { get; init; }
    public string? description { get; init; }
    public bool? forFork { get; init; }
    public string name { get; init; }
    public bool? rootOnly { get; init; }
}

public record SnapshotRemoveMatch
{
    public string id { get; init; }
}

public record SshToken
{
    public bool? background { get; init; }
    public bool? backgroundActive { get; init; }
    public string? command { get; init; }
    public string? createdAt { get; init; }
    public string? expiresAt { get; init; }
    public string? host { get; init; }
    public string? hostKeyFingerprint { get; init; }
    public string id { get; init; }
    public string? machineId { get; init; }
    public string? moshCommand { get; init; }
    public string name { get; init; }
    public bool? noExpiry { get; init; }
    public long? port { get; init; }
    public string? revokedAt { get; init; }
    public string? token { get; init; }
    public long? ttlSeconds { get; init; }
}

public record SshTokenListMatch
{
    public string machine_id { get; init; }
}

public record SshTokenCreateData
{
    public string machine_id { get; init; }
    public bool? background { get; init; }
    public string? name { get; init; }
    public bool? noExpiry { get; init; }
    public long? ttlSeconds { get; init; }
}

public record SshTokenRemoveMatch
{
    public string id { get; init; }
    public string machine_id { get; init; }
}

public record Template
{
    public string arch { get; init; }
    public List<object?>? capabilities { get; init; }
    public bool? creatable { get; init; }
    public bool? @default { get; init; }
    public Dictionary<string, object?> defaultSpec { get; init; }
    public string? description { get; init; }
    public string digest { get; init; }
    public bool? gpu { get; init; }
    public string? gpuMode { get; init; }
    public List<object?>? gpuTypes { get; init; }
    public bool? hidden { get; init; }
    public string id { get; init; }
    public string? kernel { get; init; }
    public bool? latest { get; init; }
    public object? minimumLease { get; init; }
    public string? os { get; init; }
    public bool? ownSize { get; init; }
    public string? pool { get; init; }
    public bool? preboot { get; init; }
    public List<object?>? prebootSpecs { get; init; }
    public bool? restricted { get; init; }
    public Dictionary<string, object?>? runtime { get; init; }
    public List<object?>? sizes { get; init; }
    public bool? staged { get; init; }
    public string version { get; init; }
}

public record TemplateListMatch
{
    public string? org_id { get; init; }
}

public record UploadUrl
{
    public string expiresAt { get; init; }
    public long? expiresInSeconds { get; init; }
    public long maxBytes { get; init; }
    public string method { get; init; }
    public string? mode { get; init; }
    public bool? parents { get; init; }
    public string path { get; init; }
    public string url { get; init; }
}

public record UploadUrlCreateData
{
    public string machine_id { get; init; }
    public long? expiresInSeconds { get; init; }
    public string? mode { get; init; }
    public bool? parents { get; init; }
    public string path { get; init; }
}

public record Usage
{
    public long? allocatedDiskGiB { get; init; }
    public object? computedAt { get; init; }
    public object? cost { get; init; }
    public long exclusiveBytes { get; init; }
    public long images { get; init; }
    public Dictionary<string, object?> limits { get; init; }
    public long logicalBytes { get; init; }
    public long machines { get; init; }
    public object? org { get; init; }
    public long snapshots { get; init; }
    public object? storage { get; init; }
    public long storedBytes { get; init; }
}

public record UsageLoadMatch
{
    public string? org { get; init; }
}

public record UsageMachine
{
    public double computeUSD { get; init; }
    public string? deletedAt { get; init; }
    public long diskGiBSeconds { get; init; }
    public double diskUSD { get; init; }
    public long egressBytes { get; init; }
    public double egressUSD { get; init; }
    public bool free { get; init; }
    public long? gpuSeconds { get; init; }
    public string? gpuType { get; init; }
    public double? gpuUSD { get; init; }
    public long? gpus { get; init; }
    public string id { get; init; }
    public double memGiBSeconds { get; init; }
    public Dictionary<string, object?> metadata { get; init; }
    public object? name { get; init; }
    public long runningSeconds { get; init; }
    public long vcpuSeconds { get; init; }
}

public record UsageMachineListMatch
{
    public string? from { get; init; }
    public long? limit { get; init; }
    public List<object?>? metadata { get; init; }
    public long? offset { get; init; }
    public string? order { get; init; }
    public string? org { get; init; }
    public string? q { get; init; }
    public string? sort { get; init; }
    public string? to { get; init; }
}

public record Webhook
{
    public string createdAt { get; init; }
    public string description { get; init; }
    public string? disabledReason { get; init; }
    public bool enabled { get; init; }
    public List<object?> events { get; init; }
    public string? failingSince { get; init; }
    public string id { get; init; }
    public string orgId { get; init; }
    public string? secret { get; init; }
    public string updatedAt { get; init; }
    public string url { get; init; }
}

public record WebhookLoadMatch
{
    public string id { get; init; }
    public string org_id { get; init; }
}

public record WebhookListMatch
{
    public string org_id { get; init; }
}

public record WebhookCreateData
{
    public string org_id { get; init; }
    public string? description { get; init; }
    public bool? enabled { get; init; }
    public List<object?> events { get; init; }
    public string url { get; init; }
}

public record WebhookUpdateData
{
    public string id { get; init; }
    public string org_id { get; init; }
    public string? description { get; init; }
    public bool? enabled { get; init; }
    public List<object?>? events { get; init; }
    public string? url { get; init; }
}

public record WebhookRemoveMatch
{
    public string id { get; init; }
    public string org_id { get; init; }
}

