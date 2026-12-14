# Typed models for the Instabox SDK.
#
# GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
# params (op.<name>.points[].g.params[]). Field/param types come from the
# canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
# @voxgig/apidef VALID_CANON). Do not edit by hand.
#
# These are TypedDicts, not dataclasses: the SDK ops return/accept plain dicts
# at runtime, and a TypedDict IS a dict shape, so the types match the runtime.
# Optional (req:false) keys are modelled as TypedDict key-optionality
# (total=False), split into a required base + total=False subclass when a type
# has both required and optional keys.

from __future__ import annotations

from typing import TypedDict, Any


class ActivityLeaseRequired(TypedDict):
    expiresAt: str
    id: str
    machineId: str


class ActivityLease(ActivityLeaseRequired, total=False):
    ttlSeconds: int


class ActivityLeaseUpdateDataRequired(TypedDict):
    id: str
    machine_id: str


class ActivityLeaseUpdateData(ActivityLeaseUpdateDataRequired, total=False):
    ttlSeconds: int


class ActivityLeaseRemoveMatch(TypedDict):
    id: str
    machine_id: str


class App(TypedDict):
    pass


class AppLoadMatch(TypedDict):
    machine_id: str


class AppTemplateRequired(TypedDict):
    gpus: list
    id: str
    title: str


class AppTemplate(AppTemplateRequired, total=False):
    authorGithub: str
    authors: list
    availableGpu: str
    extras: list
    installCount: int
    installScope: str
    kind: str
    recipeUrl: str


class AppTemplateListMatch(TypedDict, total=False):
    available_for: str
    org: str


class DeliveryRequired(TypedDict):
    attemptLog: list
    attempts: int
    createdAt: str
    eventId: str
    eventType: str
    id: str
    payload: dict
    retryable: bool
    state: str


class Delivery(DeliveryRequired, total=False):
    lastAttemptAt: str
    lastError: str
    lastStatus: int
    nextAttemptAt: str


class DeliveryListMatchRequired(TypedDict):
    org_id: str
    webhook_id: str


class DeliveryListMatch(DeliveryListMatchRequired, total=False):
    cursor: str
    limit: int


class DeliveryUpdateDataRequired(TypedDict):
    id: str
    org_id: str
    webhook_id: str


class DeliveryUpdateData(DeliveryUpdateDataRequired, total=False):
    attemptLog: list
    attempts: int
    createdAt: str
    eventId: str
    eventType: str
    lastAttemptAt: str
    lastError: str
    lastStatus: int
    nextAttemptAt: str
    payload: dict
    retryable: bool
    state: str


class ExecHistoryEntryRequired(TypedDict):
    command: str
    durationMs: int
    endedAt: str
    exitCode: int
    id: str
    machineId: str
    outputTruncated: bool
    startedAt: str
    status: str
    stderrBytes: int
    stdoutBytes: int
    streamed: bool
    timedOut: bool
    truncated: bool
    userId: int


class ExecHistoryEntry(ExecHistoryEntryRequired, total=False):
    cwd: str
    signal: str
    stderr: str
    stdout: str


class ExecHistoryEntryLoadMatch(TypedDict):
    id: str
    machine_id: str


class ExecHistoryEntryListMatchRequired(TypedDict):
    machine_id: str


class ExecHistoryEntryListMatch(ExecHistoryEntryListMatchRequired, total=False):
    cursor: str
    limit: int


class ExportRequired(TypedDict):
    bytes: int
    createdAt: str
    fileName: str
    id: str
    name: str
    orgId: str
    status: str


class Export(ExportRequired, total=False):
    error: str
    expiresAt: str
    machineId: str
    readyAt: str
    requestedBy: int
    savedAt: str
    sha256: str
    snapshotId: str


class ExportLoadMatch(TypedDict):
    id: str


class ExportCreateDataRequired(TypedDict):
    org_id: str


class ExportCreateData(ExportCreateDataRequired, total=False):
    machineId: str
    snapshotId: str


class ExportSourceRequired(TypedDict):
    dataSizeBytes: int
    id: str
    kind: str
    name: str


class ExportSource(ExportSourceRequired, total=False):
    export: dict
    exportable: bool


class ExportSourceListMatch(TypedDict):
    org_id: str


class FeedbackReportRequired(TypedDict):
    id: str
    status: str


class FeedbackReport(FeedbackReportRequired, total=False):
    area: str
    client_version: str
    command: str
    component: str
    detail: str
    doc_ref: str
    error: str
    expected: str
    os: str
    sandbox: str
    severity: str
    ticket: dict
    title: str
    type: str
    workaround: str


class FeedbackReportCreateDataRequired(TypedDict):
    component: str
    detail: str
    title: str
    type: str


class FeedbackReportCreateData(FeedbackReportCreateDataRequired, total=False):
    area: str
    client_version: str
    command: str
    doc_ref: str
    error: str
    expected: str
    os: str
    sandbox: str
    severity: str
    workaround: str


class FileRequired(TypedDict):
    mode: str
    size: int


class File(FileRequired, total=False):
    binary: bool
    content: str
    created: bool
    entries: list
    modTime: str
    name: str
    path: str
    sha256: str
    target: str
    truncated: bool
    type: str


class FileLoadMatchRequired(TypedDict):
    machine_id: str


class FileLoadMatch(FileLoadMatchRequired, total=False):
    path: str


class FileListMatchRequired(TypedDict):
    machine_id: str


class FileListMatch(FileListMatchRequired, total=False):
    path: str


class FileUpdateDataRequired(TypedDict):
    machine_id: str
    path: str


class FileUpdateData(FileUpdateDataRequired, total=False):
    mode: str
    parent: bool
    token: str
    binary: bool
    content: str
    created: bool
    entries: list
    modTime: str
    name: str
    sha256: str
    size: int
    target: str
    truncated: bool
    type: str


class GithubJobRequired(TypedDict):
    createdAt: str
    id: int
    labels: list
    repo: str
    state: str


class GithubJob(GithubJobRequired, total=False):
    actor: str
    branch: str
    commit: str
    completedAt: str
    completionSource: str
    conclusion: str
    job: str
    machineId: str
    ranOn: str
    readyAt: str
    reason: str
    size: str
    snapshot: str
    startedAt: str
    wait: str
    workflow: str


class GithubJobLoadMatch(TypedDict):
    id: int
    org_id: str


GithubJobListMatchRequired = TypedDict('GithubJobListMatchRequired', {
    "org_id": str,
})

GithubJobListMatchOptional = TypedDict('GithubJobListMatchOptional', {
    "from": str,
    "limit": int,
    "offset": int,
    "state": str,
    "to": str,
}, total=False)


class GithubJobListMatch(GithubJobListMatchRequired, GithubJobListMatchOptional):
    pass


class GithubJobStatRequired(TypedDict):
    bySize: list
    days: int
    jobs: int
    passed: int
    perDay: list
    ran: int


class GithubJobStat(GithubJobStatRequired, total=False):
    buckets: list
    run: dict
    step: int
    wait: dict


GithubJobStatLoadMatchRequired = TypedDict('GithubJobStatLoadMatchRequired', {
    "org_id": str,
})

GithubJobStatLoadMatchOptional = TypedDict('GithubJobStatLoadMatchOptional', {
    "from": str,
    "step": int,
    "to": str,
    "tz": str,
}, total=False)


class GithubJobStatLoadMatch(GithubJobStatLoadMatchRequired, GithubJobStatLoadMatchOptional):
    pass


class GpuQueueRequired(TypedDict):
    enqueuedAt: str
    expiresAt: str
    gpuType: str
    gpus: int
    id: str
    kind: str
    machineId: str
    orgId: str
    state: str


class GpuQueue(GpuQueueRequired, total=False):
    cancelling: bool
    machineName: str
    position: int
    reason: str
    resolvedAt: str


class GpuQueueListMatch(TypedDict, total=False):
    cursor: str
    limit: int
    org_id: str
    state: str


class GpuQueueRemoveMatch(TypedDict):
    id: str


class Identity(TypedDict):
    audience: str
    claimMetadata: list
    createdAt: str
    header: str
    hosts: list
    id: str
    name: str
    orgId: str
    updatedAt: str
    version: int


class IdentityListMatch(TypedDict):
    org_id: str


class IdentityUpdateDataRequired(TypedDict):
    id: str
    org_id: str


class IdentityUpdateData(IdentityUpdateDataRequired, total=False):
    audience: str
    claimMetadata: list
    header: str
    hosts: list


class IdentityRemoveMatch(TypedDict):
    id: str
    org_id: str


class InviteRequired(TypedDict):
    createdAt: str
    createdBy: int
    expiresAt: str
    id: str
    orgId: str
    role: str


class Invite(InviteRequired, total=False):
    email: str
    redeemedAt: str
    redeemedBy: int
    revokedAt: str


class InviteListMatch(TypedDict):
    org_id: str


class InviteCreateDataRequired(TypedDict):
    org_id: str
    email: str


class InviteCreateData(InviteCreateDataRequired, total=False):
    role: str


class InviteRemoveMatch(TypedDict):
    id: str
    org_id: str


class InviteCode(TypedDict):
    code: str
    createdAt: str
    maxUses: int
    redeemers: list
    state: str
    useCount: int


class InviteCodeLoadMatch(TypedDict):
    org_id: str


class InviteCodeUpdateDataRequired(TypedDict):
    org_id: str


class InviteCodeUpdateData(InviteCodeUpdateDataRequired, total=False):
    code: str
    createdAt: str
    maxUses: int
    redeemers: list
    state: str
    useCount: int


class MacQueue(TypedDict, total=False):
    id: str


class MacQueueRemoveMatch(TypedDict):
    id: str


class MachineRequired(TypedDict):
    autoSuspendAfterSeconds: int | None
    cooldownUntil: str | None
    createdAt: str
    desiredState: str
    guestUser: str
    id: str
    maxRunMinutes: int
    metadata: dict
    name: str
    operationId: str | None
    orgId: str
    revision: int
    runStartedAt: str | None
    runtime: dict
    spec: dict
    state: str
    storage: dict
    template: dict
    updatedAt: str
    vault: bool


class Machine(MachineRequired, total=False):
    abuseLock: dict
    acceptMinimumLease: bool
    appServices: list
    appTemplateId: str
    apply: str
    archiveAt: str | None
    archiveSeconds: int
    autoSuspendedAt: str
    cancelScheduled: bool
    ciJob: dict
    cooldownReason: str
    createdByApp: dict
    deleteAfterSeconds: int
    deleteAt: str | None
    directSecrets: list
    earlyAllowanceEnded: bool
    env: dict
    envNames: list
    envSecrets: list
    error: Any
    failFast: bool
    forkInherited: bool
    forkMade: str
    free: bool
    gpu: str
    gpuRuntimeExpiredMinutes: int
    identities: list
    image: Any
    imageId: str
    lastError: dict
    lastOom: dict
    lease: Any
    machine: Any
    machineId: str
    memMiB: int
    model: str
    networkPolicy: dict
    oomKills: int
    persistentDiskGiB: int
    phase: str
    pool: str
    queue: dict
    readyAt: str
    rootDiskGiB: int
    scheduledAt: str
    secrets: Any
    snapshot: dict
    snapshotId: str
    suspendable: bool
    templateId: str
    templateVersion: str
    trigger: str
    twin: Any
    type: str
    vcpus: int


class MachineLoadMatch(TypedDict):
    id: str


class MachineListMatch(TypedDict, total=False):
    cursor: str
    limit: int
    metadata: list


class MachineCreateData(TypedDict, total=False):
    acceptMinimumLease: bool
    appServices: list
    appTemplateId: str
    archiveSeconds: int
    autoSuspendAfterSeconds: int | None
    deleteAfterSeconds: int
    desiredState: str
    directSecrets: list
    env: dict
    envSecrets: list
    failFast: bool
    gpu: str
    identities: list
    imageId: str
    maxRunMinutes: int
    memMiB: int
    metadata: dict
    model: str
    name: str
    networkPolicy: dict
    persistentDiskGiB: int
    pool: str
    queue: dict
    rootDiskGiB: int
    secrets: Any
    snapshotId: str
    templateId: str
    templateVersion: str
    vault: bool
    vcpus: int


class MachineUpdateDataRequired(TypedDict):
    id: str


class MachineUpdateData(MachineUpdateDataRequired, total=False):
    apply: str
    autoSuspendAfterSeconds: int | None
    cancelScheduled: bool
    maxRunMinutes: int
    memMiB: int
    metadata: dict
    name: str
    networkPolicy: dict
    persistentDiskGiB: int
    rootDiskGiB: int
    vault: bool
    vcpus: int


class MachineRemoveMatchRequired(TypedDict):
    id: str


class MachineRemoveMatch(MachineRemoveMatchRequired, total=False):
    now: bool


class MachineIdentity(TypedDict):
    identities: list
    items: list
    state: str


class MachineIdentityLoadMatch(TypedDict):
    machine_id: str


class MachineIdentityUpdateDataRequired(TypedDict):
    machine_id: str


class MachineIdentityUpdateData(MachineIdentityUpdateDataRequired, total=False):
    identities: list


class MachineLogRequired(TypedDict):
    console: str
    cursor: int
    machineId: str
    operations: list
    state: str


class MachineLog(MachineLogRequired, total=False):
    consoleReset: bool
    consoleTruncated: bool
    consoleUnavailable: str


class MachineLogLoadMatchRequired(TypedDict):
    machine_id: str


class MachineLogLoadMatch(MachineLogLoadMatchRequired, total=False):
    after: int
    tail: int


class MachineMetricRequired(TypedDict):
    cpuCount: int
    cpuUsedPct: float
    diskTotal: int
    memTotal: int
    memUsed: int
    timestamp: str


class MachineMetric(MachineMetricRequired, total=False):
    diskReadBytesPerSec: float
    diskUsed: int
    diskWriteBytesPerSec: float
    gpuCount: int
    gpuMemTotal: int
    gpuMemUsed: int
    gpuUsedPct: float
    netInBytesPerSec: float
    netOutBytesPerSec: float


class MachineMetricListMatchRequired(TypedDict):
    machine_id: str


class MachineMetricListMatch(MachineMetricListMatchRequired, total=False):
    since: str


class MachineSecretRequired(TypedDict):
    directSecrets: list
    envSecrets: list
    items: list
    secrets: Any
    version: int


class MachineSecret(MachineSecretRequired, total=False):
    guest: dict
    proxy: dict
    usage: list


class MachineSecretLoadMatch(TypedDict):
    machine_id: str


class MachineSecretCreateDataRequired(TypedDict):
    machine_id: str
    directSecrets: list
    envSecrets: list
    items: list
    secrets: Any
    version: int


class MachineSecretCreateData(MachineSecretCreateDataRequired, total=False):
    guest: dict
    proxy: dict
    usage: list


class MachineSecretUpdateDataRequired(TypedDict):
    machine_id: str


class MachineSecretUpdateData(MachineSecretUpdateDataRequired, total=False):
    directSecrets: list
    envSecrets: list
    secrets: Any


class MachineVault(TypedDict, total=False):
    applied: Any
    at: str
    enabled: bool
    env: list
    error: str
    files: list
    items: list
    kept: list
    removed: list


class MachineVaultLoadMatch(TypedDict):
    machine_id: str


class MachineVaultUpdateDataRequired(TypedDict):
    machine_id: str


class MachineVaultUpdateData(MachineVaultUpdateDataRequired, total=False):
    applied: Any
    at: str
    enabled: bool
    env: list
    error: str
    files: list
    items: list
    kept: list
    removed: list


class MeRequired(TypedDict):
    login: str
    userId: int


class Me(MeRequired, total=False):
    activated: bool
    admin: bool
    adminUrl: str
    allowedSpecs: list
    alwaysOnAllowed: bool
    avatarUrl: str
    billingEnabled: bool
    csrfToken: str
    directSecretRefs: bool
    disabled: bool
    diskResize: str
    email: str
    emailInvites: bool
    exportOnly: bool
    fixedAutoSuspendSeconds: int
    idleChoicesSeconds: list
    inviteRequired: bool
    liveResize: str
    macQueue: bool
    machineMetrics: bool
    manualLifecycle: bool
    movePersonal: bool
    name: str
    networkPolicy: bool
    oauthPublishing: bool
    org: Any
    orgId: str
    paidActivation: bool
    plans: list
    resizeRestart: bool
    termsVersion: str
    waitlist: dict
    webhooksEnabled: bool
    workspaces: list


class MeLoadMatch(TypedDict, total=False):
    activated: bool
    admin: bool
    adminUrl: str
    allowedSpecs: list
    alwaysOnAllowed: bool
    avatarUrl: str
    billingEnabled: bool
    csrfToken: str
    directSecretRefs: bool
    disabled: bool
    diskResize: str
    email: str
    emailInvites: bool
    exportOnly: bool
    fixedAutoSuspendSeconds: int
    idleChoicesSeconds: list
    inviteRequired: bool
    liveResize: str
    login: str
    macQueue: bool
    machineMetrics: bool
    manualLifecycle: bool
    movePersonal: bool
    name: str
    networkPolicy: bool
    oauthPublishing: bool
    org: Any
    orgId: str
    paidActivation: bool
    plans: list
    resizeRestart: bool
    termsVersion: str
    userId: int
    waitlist: dict
    webhooksEnabled: bool
    workspaces: list


class MemberRequired(TypedDict):
    createdAt: str
    login: str
    role: str
    userId: int


class Member(MemberRequired, total=False):
    email: str
    id: str


class MemberListMatch(TypedDict):
    org_id: str


class MemberUpdateDataRequired(TypedDict):
    id: int
    org_id: str


class MemberUpdateData(MemberUpdateDataRequired, total=False):
    role: str


class MemberRemoveMatch(TypedDict):
    id: int
    org_id: str


class OomClaimRequired(TypedDict):
    anonRssBytes: int
    at: str
    cgroup: bool
    pid: int
    process: str
    rssBytes: int


class OomClaim(OomClaimRequired, total=False):
    bootId: str
    uid: int


class OomClaimCreateData(TypedDict):
    machine_id: str
    bootId: str
    cgroup: bool


class OperationRequired(TypedDict):
    createdAt: str
    error: Any
    id: str
    machineId: str
    state: str
    type: str
    updatedAt: str


class Operation(OperationRequired, total=False):
    forkInherited: bool
    forkMade: str
    machine: Any
    phase: str
    scheduledAt: str
    trigger: str
    twin: Any


class OperationLoadMatchRequired(TypedDict):
    id: str


class OperationLoadMatch(OperationLoadMatchRequired, total=False):
    wait: str


class OrgRequired(TypedDict):
    createdAt: str
    id: str
    kind: str
    name: str
    personal: bool
    tier: str


class Org(OrgRequired, total=False):
    allowedSpecs: list
    billing: dict
    cardMissingAt: str
    disabledAt: str
    limits: dict
    purgeAt: str
    role: str
    usage: dict


class OrgLoadMatchRequired(TypedDict):
    id: str


class OrgLoadMatch(OrgLoadMatchRequired, total=False):
    period: str


class OrgListMatch(TypedDict, total=False):
    allowedSpecs: list
    billing: dict
    cardMissingAt: str
    createdAt: str
    disabledAt: str
    id: str
    kind: str
    limits: dict
    name: str
    personal: bool
    purgeAt: str
    role: str
    tier: str
    usage: dict


class OrgUpdateDataRequired(TypedDict):
    id: str


class OrgUpdateData(OrgUpdateDataRequired, total=False):
    name: str


class PortRequired(TypedDict):
    access: str
    createdAt: str
    id: str
    machineId: str
    name: str
    port: int
    url: str


class Port(PortRequired, total=False):
    address: str
    expiresAt: None
    protocol: str
    rotateToken: bool
    token: str
    tokenUrl: str


class PortListMatch(TypedDict, total=False):
    access: str
    address: str
    createdAt: str
    expiresAt: None
    id: str
    machineId: str
    name: str
    port: int
    protocol: str
    rotateToken: bool
    token: str
    tokenUrl: str
    url: str


class PortCreateDataRequired(TypedDict):
    machine_id: str
    port: int


class PortCreateData(PortCreateDataRequired, total=False):
    access: str
    name: str
    protocol: str
    rotateToken: bool


class PortRemoveMatch(TypedDict):
    id: int
    machine_id: str


class Process(TypedDict):
    command: str
    cpuPercent: float
    elapsedSeconds: int
    memPercent: float
    pid: int
    ppid: int
    user: str


class ProcessListMatchRequired(TypedDict):
    machine_id: str


class ProcessListMatch(ProcessListMatchRequired, total=False):
    all: bool


class SecretRequired(TypedDict):
    createdAt: str
    delivery: str
    hosts: list
    id: str
    name: str
    orgId: str
    size: int
    updatedAt: str
    version: int


class Secret(SecretRequired, total=False):
    value: str


class SecretListMatch(TypedDict):
    org_id: str


class SecretUpdateDataRequired(TypedDict):
    id: str
    org_id: str


class SecretUpdateData(SecretUpdateDataRequired, total=False):
    delivery: str
    hosts: list
    value: str


class SecretRemoveMatch(TypedDict):
    id: str
    org_id: str


class SecretImportRequired(TypedDict):
    items: list


class SecretImport(SecretImportRequired, total=False):
    delivery: str
    hosts: list
    values: dict


class SecretImportCreateDataRequired(TypedDict):
    org_id: str
    delivery: str
    values: dict


class SecretImportCreateData(SecretImportCreateDataRequired, total=False):
    hosts: list


class SnapshotRequired(TypedDict):
    createdAt: str
    id: str
    name: str
    orgId: str
    rootSizeBytes: int
    sourceMachineId: str
    sourceSnapshotSeq: int
    status: str
    template: dict


class Snapshot(SnapshotRequired, total=False):
    dataSizeBytes: int
    defaultSpec: Any
    description: str
    error: str
    exclusiveBytes: int
    forFork: bool
    guestUser: str
    publishedAt: str
    publisherLogin: str
    rootOnly: bool
    sizeLocked: bool
    visibility: str


class SnapshotLoadMatch(TypedDict):
    id: str


class SnapshotListMatch(TypedDict, total=False):
    createdAt: str
    dataSizeBytes: int
    defaultSpec: Any
    description: str
    error: str
    exclusiveBytes: int
    forFork: bool
    guestUser: str
    id: str
    name: str
    orgId: str
    publishedAt: str
    publisherLogin: str
    rootOnly: bool
    rootSizeBytes: int
    sizeLocked: bool
    sourceMachineId: str
    sourceSnapshotSeq: int
    status: str
    template: dict
    visibility: str


class SnapshotCreateDataRequired(TypedDict):
    machine_id: str
    name: str


class SnapshotCreateData(SnapshotCreateDataRequired, total=False):
    description: str
    forFork: bool
    rootOnly: bool


class SnapshotRemoveMatch(TypedDict):
    id: str


class SshTokenRequired(TypedDict):
    id: str
    name: str


class SshToken(SshTokenRequired, total=False):
    background: bool
    backgroundActive: bool
    command: str
    createdAt: str
    expiresAt: str
    host: str
    hostKeyFingerprint: str
    machineId: str
    moshCommand: str
    noExpiry: bool
    port: int
    revokedAt: str
    token: str
    ttlSeconds: int


class SshTokenListMatch(TypedDict):
    machine_id: str


class SshTokenCreateDataRequired(TypedDict):
    machine_id: str


class SshTokenCreateData(SshTokenCreateDataRequired, total=False):
    background: bool
    name: str
    noExpiry: bool
    ttlSeconds: int


class SshTokenRemoveMatch(TypedDict):
    id: str
    machine_id: str


class TemplateRequired(TypedDict):
    arch: str
    defaultSpec: dict
    digest: str
    id: str
    version: str


class Template(TemplateRequired, total=False):
    capabilities: list
    creatable: bool
    default: bool
    description: str
    gpu: bool
    gpuMode: str
    gpuTypes: list
    hidden: bool
    kernel: str
    latest: bool
    minimumLease: Any
    os: str
    ownSize: bool
    pool: str
    preboot: bool
    prebootSpecs: list
    restricted: bool
    runtime: dict
    sizes: list
    staged: bool


class TemplateListMatch(TypedDict, total=False):
    org_id: str


class UploadUrlRequired(TypedDict):
    expiresAt: str
    maxBytes: int
    method: str
    path: str
    url: str


class UploadUrl(UploadUrlRequired, total=False):
    expiresInSeconds: int
    mode: str
    parents: bool


class UploadUrlCreateDataRequired(TypedDict):
    machine_id: str
    path: str


class UploadUrlCreateData(UploadUrlCreateDataRequired, total=False):
    expiresInSeconds: int
    mode: str
    parents: bool


class UsageRequired(TypedDict):
    computedAt: str | None
    exclusiveBytes: int
    images: int
    limits: dict
    logicalBytes: int
    machines: int
    snapshots: int
    storedBytes: int


class Usage(UsageRequired, total=False):
    allocatedDiskGiB: int
    cost: Any
    org: Any
    storage: Any


class UsageLoadMatch(TypedDict, total=False):
    org: str


class UsageMachineRequired(TypedDict):
    computeUSD: float
    diskGiBSeconds: int
    diskUSD: float
    egressBytes: int
    egressUSD: float
    free: bool
    id: str
    memGiBSeconds: float
    metadata: dict
    name: str | None
    runningSeconds: int
    vcpuSeconds: int


class UsageMachine(UsageMachineRequired, total=False):
    deletedAt: str
    gpuSeconds: int
    gpuType: str
    gpuUSD: float
    gpus: int


UsageMachineListMatch = TypedDict('UsageMachineListMatch', {
    "from": str,
    "limit": int,
    "metadata": list,
    "offset": int,
    "order": str,
    "org": str,
    "q": str,
    "sort": str,
    "to": str,
}, total=False)


class WebhookRequired(TypedDict):
    createdAt: str
    description: str
    enabled: bool
    events: list
    id: str
    orgId: str
    updatedAt: str
    url: str


class Webhook(WebhookRequired, total=False):
    disabledReason: str
    failingSince: str
    secret: str


class WebhookLoadMatch(TypedDict):
    id: str
    org_id: str


class WebhookListMatch(TypedDict):
    org_id: str


class WebhookCreateDataRequired(TypedDict):
    org_id: str
    events: list
    url: str


class WebhookCreateData(WebhookCreateDataRequired, total=False):
    description: str
    enabled: bool


class WebhookUpdateDataRequired(TypedDict):
    id: str
    org_id: str


class WebhookUpdateData(WebhookUpdateDataRequired, total=False):
    description: str
    enabled: bool
    events: list
    url: str


class WebhookRemoveMatch(TypedDict):
    id: str
    org_id: str
