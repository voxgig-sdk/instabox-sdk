// Typed models for the Instabox SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Do not edit by hand.

export interface ActivityLease {
  expiresAt: string
  id: string
  machineId: string
  ttlSeconds?: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface ActivityLeaseMatch {
  expiresAt?: string
  id?: string
  machineId?: string
  ttlSeconds?: number
  machine_id?: string
}

export interface ActivityLeaseUpdateData {
  id: string
  machine_id: string
  ttlSeconds?: number
}

export interface ActivityLeaseRemoveMatch {
  id: string
  machine_id: string
}

export interface App {
}

// What match() holds: a field of the record or a path parameter of a route.
export interface AppMatch {
  machine_id?: string
}

export interface AppLoadMatch {
  machine_id: string
}

export interface AppTemplate {
  authorGithub?: string
  authors?: any[]
  availableGpu?: string
  extras?: any[]
  gpus: any[]
  id: string
  installCount?: number
  installScope?: string
  kind?: string
  recipeUrl?: string
  title: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface AppTemplateMatch {
  authorGithub?: string
  authors?: any[]
  availableGpu?: string
  extras?: any[]
  gpus?: any[]
  id?: string
  installCount?: number
  installScope?: string
  kind?: string
  recipeUrl?: string
  title?: string
}

export interface AppTemplateListMatch {
  available_for?: string
  org?: string
}

export interface Delivery {
  attemptLog: any[]
  attempts: number
  createdAt: string
  eventId: string
  eventType: string
  id: string
  lastAttemptAt?: string
  lastError?: string
  lastStatus?: number
  nextAttemptAt?: string
  payload: Record<string, any>
  retryable: boolean
  state: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface DeliveryMatch {
  attemptLog?: any[]
  attempts?: number
  createdAt?: string
  eventId?: string
  eventType?: string
  id?: string
  lastAttemptAt?: string
  lastError?: string
  lastStatus?: number
  nextAttemptAt?: string
  payload?: Record<string, any>
  retryable?: boolean
  state?: string
  org_id?: string
  webhook_id?: string
}

export interface DeliveryListMatch {
  org_id: string
  webhook_id: string
  cursor?: string
  limit?: number
}

export interface DeliveryUpdateData {
  id: string
  org_id: string
  webhook_id: string
  attemptLog?: any[]
  attempts?: number
  createdAt?: string
  eventId?: string
  eventType?: string
  lastAttemptAt?: string
  lastError?: string
  lastStatus?: number
  nextAttemptAt?: string
  payload?: Record<string, any>
  retryable?: boolean
  state?: string

  // Selects a custom action instead of the plain update:
  //   'retry'
  // The remaining keys are that action's own payload.
  $action?: string
  [action: string]: any
}

export interface ExecHistoryEntry {
  command: string
  cwd?: string
  durationMs: number
  endedAt: string
  exitCode: number
  id: string
  machineId: string
  outputTruncated: boolean
  signal?: string
  startedAt: string
  status: string
  stderr?: string
  stderrBytes: number
  stdout?: string
  stdoutBytes: number
  streamed: boolean
  timedOut: boolean
  truncated: boolean
  userId: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface ExecHistoryEntryMatch {
  command?: string
  cwd?: string
  durationMs?: number
  endedAt?: string
  exitCode?: number
  id?: string
  machineId?: string
  outputTruncated?: boolean
  signal?: string
  startedAt?: string
  status?: string
  stderr?: string
  stderrBytes?: number
  stdout?: string
  stdoutBytes?: number
  streamed?: boolean
  timedOut?: boolean
  truncated?: boolean
  userId?: number
  machine_id?: string
}

export interface ExecHistoryEntryLoadMatch {
  id: string
  machine_id: string
}

export interface ExecHistoryEntryListMatch {
  machine_id: string
  cursor?: string
  limit?: number
}

export interface Export {
  bytes: number
  createdAt: string
  error?: string
  expiresAt?: string
  fileName: string
  id: string
  machineId?: string
  name: string
  orgId: string
  readyAt?: string
  requestedBy?: number
  savedAt?: string
  sha256?: string
  snapshotId?: string
  status: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface ExportMatch {
  bytes?: number
  createdAt?: string
  error?: string
  expiresAt?: string
  fileName?: string
  id?: string
  machineId?: string
  name?: string
  orgId?: string
  readyAt?: string
  requestedBy?: number
  savedAt?: string
  sha256?: string
  snapshotId?: string
  status?: string
  org_id?: string
}

export interface ExportLoadMatch {
  id: string

  // Selects a custom action instead of the plain load:
  //   'download'
  // The remaining keys are that action's own payload.
  $action?: string
  [action: string]: any
}

export interface ExportCreateData {
  org_id: string
  machineId?: string
  snapshotId?: string
}

export interface ExportSource {
  dataSizeBytes: number
  export?: Record<string, any>
  exportable?: boolean
  id: string
  kind: string
  name: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface ExportSourceMatch {
  dataSizeBytes?: number
  export?: Record<string, any>
  exportable?: boolean
  id?: string
  kind?: string
  name?: string
  org_id?: string
}

export interface ExportSourceListMatch {
  org_id: string
}

export interface FeedbackReport {
  area?: string
  client_version?: string
  command?: string
  component?: string
  detail?: string
  doc_ref?: string
  error?: string
  expected?: string
  id: string
  os?: string
  sandbox?: string
  severity?: string
  status: string
  ticket?: Record<string, any>
  title?: string
  type?: string
  workaround?: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface FeedbackReportMatch {
  area?: string
  client_version?: string
  command?: string
  component?: string
  detail?: string
  doc_ref?: string
  error?: string
  expected?: string
  id?: string
  os?: string
  sandbox?: string
  severity?: string
  status?: string
  ticket?: Record<string, any>
  title?: string
  type?: string
  workaround?: string
}

export interface FeedbackReportCreateData {
  area?: string
  client_version?: string
  command?: string
  component: string
  detail: string
  doc_ref?: string
  error?: string
  expected?: string
  os?: string
  sandbox?: string
  severity?: string
  title: string
  type: string
  workaround?: string
}

export interface File {
  binary?: boolean
  content?: string
  created?: boolean
  entries?: any[]
  modTime?: string
  mode: string
  name?: string
  path?: string
  sha256?: string
  size: number
  target?: string
  truncated?: boolean
  type?: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface FileMatch {
  binary?: boolean
  content?: string
  created?: boolean
  entries?: any[]
  modTime?: string
  mode?: string
  name?: string
  path?: string
  sha256?: string
  size?: number
  target?: string
  truncated?: boolean
  type?: string
  machine_id?: string
  snapshot_id?: string
}

export interface FileLoadMatch {
  machine_id: string
  path?: string
}

export interface FileListMatch {
  machine_id: string
  path?: string
}

export interface FileUpdateData {
  machine_id: string
  mode?: string
  parent?: boolean
  path: string
  token?: string
  binary?: boolean
  content?: string
  created?: boolean
  entries?: any[]
  modTime?: string
  name?: string
  sha256?: string
  size?: number
  target?: string
  truncated?: boolean
  type?: string
  $body?: Uint8Array | ArrayBuffer | Blob | ReadableStream | AsyncIterable<Uint8Array> | string
}

export interface GithubJob {
  actor?: string
  branch?: string
  commit?: string
  completedAt?: string
  completionSource?: string
  conclusion?: string
  createdAt: string
  id: number
  job?: string
  labels: any[]
  machineId?: string
  ranOn?: string
  readyAt?: string
  reason?: string
  repo: string
  size?: string
  snapshot?: string
  startedAt?: string
  state: string
  wait?: string
  workflow?: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface GithubJobMatch {
  actor?: string
  branch?: string
  commit?: string
  completedAt?: string
  completionSource?: string
  conclusion?: string
  createdAt?: string
  id?: number
  job?: string
  labels?: any[]
  machineId?: string
  ranOn?: string
  readyAt?: string
  reason?: string
  repo?: string
  size?: string
  snapshot?: string
  startedAt?: string
  state?: string
  wait?: string
  workflow?: string
  org_id?: string
}

export interface GithubJobLoadMatch {
  id: number
  org_id: string
}

export interface GithubJobListMatch {
  org_id: string
  from?: string
  limit?: number
  offset?: number
  state?: string
  to?: string
}

export interface GithubJobStat {
  buckets?: any[]
  bySize: any[]
  days: number
  jobs: number
  passed: number
  perDay: any[]
  ran: number
  run?: Record<string, any>
  step?: number
  wait?: Record<string, any>
}

// What match() holds: a field of the record or a path parameter of a route.
export interface GithubJobStatMatch {
  buckets?: any[]
  bySize?: any[]
  days?: number
  jobs?: number
  passed?: number
  perDay?: any[]
  ran?: number
  run?: Record<string, any>
  step?: number
  wait?: Record<string, any>
  org_id?: string
}

export interface GithubJobStatLoadMatch {
  org_id: string
  from?: string
  step?: number
  to?: string
  tz?: string
}

export interface GpuQueue {
  cancelling?: boolean
  enqueuedAt: string
  expiresAt: string
  gpuType: string
  gpus: number
  id: string
  kind: string
  machineId: string
  machineName?: string
  orgId: string
  position?: number
  reason?: string
  resolvedAt?: string
  state: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface GpuQueueMatch {
  cancelling?: boolean
  enqueuedAt?: string
  expiresAt?: string
  gpuType?: string
  gpus?: number
  id?: string
  kind?: string
  machineId?: string
  machineName?: string
  orgId?: string
  position?: number
  reason?: string
  resolvedAt?: string
  state?: string
}

export interface GpuQueueListMatch {
  cursor?: string
  limit?: number
  org_id?: string
  state?: string
}

export interface GpuQueueRemoveMatch {
  id: string
}

export interface Identity {
  audience: string
  claimMetadata: any[]
  createdAt: string
  header: string
  hosts: any[]
  id: string
  name: string
  orgId: string
  updatedAt: string
  version: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface IdentityMatch {
  audience?: string
  claimMetadata?: any[]
  createdAt?: string
  header?: string
  hosts?: any[]
  id?: string
  name?: string
  orgId?: string
  updatedAt?: string
  version?: number
  org_id?: string
}

export interface IdentityListMatch {
  org_id: string
}

export interface IdentityUpdateData {
  id: string
  org_id: string
  audience?: string
  claimMetadata?: any[]
  header?: string
  hosts?: any[]
}

export interface IdentityRemoveMatch {
  id: string
  org_id: string
}

export interface Invite {
  createdAt: string
  createdBy: number
  email?: string
  expiresAt: string
  id: string
  orgId: string
  redeemedAt?: string
  redeemedBy?: number
  revokedAt?: string
  role: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface InviteMatch {
  createdAt?: string
  createdBy?: number
  email?: string
  expiresAt?: string
  id?: string
  orgId?: string
  redeemedAt?: string
  redeemedBy?: number
  revokedAt?: string
  role?: string
  org_id?: string
}

export interface InviteListMatch {
  org_id: string
}

export interface InviteCreateData {
  org_id: string
  email: string
  role?: string

  // Selects a custom action instead of the plain create:
  //   'resend'
  // The remaining keys are that action's own payload.
  $action?: string
  [action: string]: any
}

export interface InviteRemoveMatch {
  id: string
  org_id: string
}

export interface InviteCode {
  code: string
  createdAt: string
  maxUses: number
  redeemers: any[]
  state: string
  useCount: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface InviteCodeMatch {
  code?: string
  createdAt?: string
  maxUses?: number
  redeemers?: any[]
  state?: string
  useCount?: number
  org_id?: string
}

export interface InviteCodeLoadMatch {
  org_id: string
}

export interface InviteCodeUpdateData {
  org_id: string
  code?: string
  createdAt?: string
  maxUses?: number
  redeemers?: any[]
  state?: string
  useCount?: number

  // Selects a custom action instead of the plain update:
  //   'regenerate'
  // The remaining keys are that action's own payload.
  $action?: string
  [action: string]: any
}

export interface MacQueue {
  id?: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MacQueueMatch {
  id?: string
}

export interface MacQueueRemoveMatch {
  id: string
}

export interface Machine {
  abuseLock?: Record<string, any>
  acceptMinimumLease?: boolean
  appServices?: any[]
  appTemplateId?: string
  apply?: string
  archiveAt?: string | null
  archiveSeconds?: number
  autoSuspendAfterSeconds: number | null
  autoSuspendedAt?: string
  cancelScheduled?: boolean
  ciJob?: Record<string, any>
  cooldownReason?: string
  cooldownUntil: string | null
  createdAt: string
  createdByApp?: Record<string, any>
  deleteAfterSeconds?: number
  deleteAt?: string | null
  desiredState: string
  directSecrets?: any[]
  earlyAllowanceEnded?: boolean
  env?: Record<string, any>
  envNames?: any[]
  envSecrets?: any[]
  error?: any
  failFast?: boolean
  forkInherited?: boolean
  forkMade?: string
  free?: boolean
  gpu?: string
  gpuRuntimeExpiredMinutes?: number
  guestUser: string
  id: string
  identities?: any[]
  image?: any
  imageId?: string
  lastError?: Record<string, any>
  lastOom?: Record<string, any>
  lease?: any
  machine?: any
  machineId?: string
  maxRunMinutes: number
  memMiB?: number
  metadata: Record<string, any>
  model?: string
  name: string
  networkPolicy?: Record<string, any>
  oomKills?: number
  operationId: string | null
  orgId: string
  persistentDiskGiB?: number
  phase?: string
  pool?: string
  queue?: Record<string, any>
  readyAt?: string
  revision: number
  rootDiskGiB?: number
  runStartedAt: string | null
  runtime: Record<string, any>
  scheduledAt?: string
  secrets?: any
  snapshot?: Record<string, any>
  snapshotId?: string
  spec: Record<string, any>
  state: string
  storage: Record<string, any>
  suspendable?: boolean
  template: Record<string, any>
  templateId?: string
  templateVersion?: string
  trigger?: string
  twin?: any
  type?: string
  updatedAt: string
  vault: boolean
  vcpus?: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MachineMatch {
  abuseLock?: Record<string, any>
  acceptMinimumLease?: boolean
  appServices?: any[]
  appTemplateId?: string
  apply?: string
  archiveAt?: string | null
  archiveSeconds?: number
  autoSuspendAfterSeconds?: number | null
  autoSuspendedAt?: string
  cancelScheduled?: boolean
  ciJob?: Record<string, any>
  cooldownReason?: string
  cooldownUntil?: string | null
  createdAt?: string
  createdByApp?: Record<string, any>
  deleteAfterSeconds?: number
  deleteAt?: string | null
  desiredState?: string
  directSecrets?: any[]
  earlyAllowanceEnded?: boolean
  env?: Record<string, any>
  envNames?: any[]
  envSecrets?: any[]
  error?: any
  failFast?: boolean
  forkInherited?: boolean
  forkMade?: string
  free?: boolean
  gpu?: string
  gpuRuntimeExpiredMinutes?: number
  guestUser?: string
  id?: string
  identities?: any[]
  image?: any
  imageId?: string
  lastError?: Record<string, any>
  lastOom?: Record<string, any>
  lease?: any
  machine?: any
  machineId?: string
  maxRunMinutes?: number
  memMiB?: number
  metadata?: Record<string, any>
  model?: string
  name?: string
  networkPolicy?: Record<string, any>
  oomKills?: number
  operationId?: string | null
  orgId?: string
  persistentDiskGiB?: number
  phase?: string
  pool?: string
  queue?: Record<string, any>
  readyAt?: string
  revision?: number
  rootDiskGiB?: number
  runStartedAt?: string | null
  runtime?: Record<string, any>
  scheduledAt?: string
  secrets?: any
  snapshot?: Record<string, any>
  snapshotId?: string
  spec?: Record<string, any>
  state?: string
  storage?: Record<string, any>
  suspendable?: boolean
  template?: Record<string, any>
  templateId?: string
  templateVersion?: string
  trigger?: string
  twin?: any
  type?: string
  updatedAt?: string
  vault?: boolean
  vcpus?: number
}

export interface MachineLoadMatch {
  id: string

  // Selects a custom action instead of the plain load:
  //   'connection_info' | 'disk' | 'usage'
  // The remaining keys are that action's own payload.
  $action?: string
  [action: string]: any
}

export interface MachineListMatch {
  cursor?: string
  limit?: number
  metadata?: any[]
}

export interface MachineCreateData {
  acceptMinimumLease?: boolean
  appServices?: any[]
  appTemplateId?: string
  archiveSeconds?: number
  autoSuspendAfterSeconds?: number | null
  deleteAfterSeconds?: number
  desiredState?: string
  directSecrets?: any[]
  env?: Record<string, any>
  envSecrets?: any[]
  failFast?: boolean
  gpu?: string
  identities?: any[]
  imageId?: string
  maxRunMinutes?: number
  memMiB?: number
  metadata?: Record<string, any>
  model?: string
  name?: string
  networkPolicy?: Record<string, any>
  persistentDiskGiB?: number
  pool?: string
  queue?: Record<string, any>
  rootDiskGiB?: number
  secrets?: any
  snapshotId?: string
  templateId?: string
  templateVersion?: string
  vault?: boolean
  vcpus?: number

  // Selects a custom action instead of the plain create:
  //   'access' | 'app_open' | 'app_retry' | 'connections' | 'desktop' | 'desktop_stream' | 'exec' | 'fork' | 'port_agent' | 'restore' | 'resume' | 'start' | 'stop' | 'suspend' | 'wake'
  // The remaining keys are that action's own payload.
  $action?: string
  [action: string]: any
}

export interface MachineUpdateData {
  id: string
  apply?: string
  autoSuspendAfterSeconds?: number | null
  cancelScheduled?: boolean
  maxRunMinutes?: number
  memMiB?: number
  metadata?: Record<string, any>
  name?: string
  networkPolicy?: Record<string, any>
  persistentDiskGiB?: number
  rootDiskGiB?: number
  vault?: boolean
  vcpus?: number
}

export interface MachineRemoveMatch {
  id: string
  now?: boolean

  // Selects a custom action instead of the plain remove:
  //   'desktop_stream' | 'ssh_tokens'
  // The remaining keys are that action's own payload.
  $action?: string
  [action: string]: any
}

export interface MachineIdentity {
  identities: any[]
  items: any[]
  state: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MachineIdentityMatch {
  identities?: any[]
  items?: any[]
  state?: string
  machine_id?: string
}

export interface MachineIdentityLoadMatch {
  machine_id: string
}

export interface MachineIdentityUpdateData {
  machine_id: string
  identities?: any[]
}

export interface MachineLog {
  console: string
  consoleReset?: boolean
  consoleTruncated?: boolean
  consoleUnavailable?: string
  cursor: number
  machineId: string
  operations: any[]
  state: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MachineLogMatch {
  console?: string
  consoleReset?: boolean
  consoleTruncated?: boolean
  consoleUnavailable?: string
  cursor?: number
  machineId?: string
  operations?: any[]
  state?: string
  machine_id?: string
}

export interface MachineLogLoadMatch {
  machine_id: string
  after?: number
  tail?: number
}

export interface MachineMetric {
  cpuCount: number
  cpuUsedPct: number
  diskReadBytesPerSec?: number
  diskTotal: number
  diskUsed?: number
  diskWriteBytesPerSec?: number
  gpuCount?: number
  gpuMemTotal?: number
  gpuMemUsed?: number
  gpuUsedPct?: number
  memTotal: number
  memUsed: number
  netInBytesPerSec?: number
  netOutBytesPerSec?: number
  timestamp: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MachineMetricMatch {
  cpuCount?: number
  cpuUsedPct?: number
  diskReadBytesPerSec?: number
  diskTotal?: number
  diskUsed?: number
  diskWriteBytesPerSec?: number
  gpuCount?: number
  gpuMemTotal?: number
  gpuMemUsed?: number
  gpuUsedPct?: number
  memTotal?: number
  memUsed?: number
  netInBytesPerSec?: number
  netOutBytesPerSec?: number
  timestamp?: string
  machine_id?: string
}

export interface MachineMetricListMatch {
  machine_id: string
  since?: string
}

export interface MachineSecret {
  directSecrets: any[]
  envSecrets: any[]
  guest?: Record<string, any>
  items: any[]
  proxy?: Record<string, any>
  secrets: any
  usage?: any[]
  version: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MachineSecretMatch {
  directSecrets?: any[]
  envSecrets?: any[]
  guest?: Record<string, any>
  items?: any[]
  proxy?: Record<string, any>
  secrets?: any
  usage?: any[]
  version?: number
  machine_id?: string
}

export interface MachineSecretLoadMatch {
  machine_id: string
}

export interface MachineSecretCreateData {
  machine_id: string
  directSecrets: any[]
  envSecrets: any[]
  guest?: Record<string, any>
  items: any[]
  proxy?: Record<string, any>
  secrets: any
  usage?: any[]
  version: number
}

export interface MachineSecretUpdateData {
  machine_id: string
  directSecrets?: any[]
  envSecrets?: any[]
  secrets?: any
}

export interface MachineVault {
  applied?: any
  at?: string
  enabled?: boolean
  env?: any[]
  error?: string
  files?: any[]
  items?: any[]
  kept?: any[]
  removed?: any[]
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MachineVaultMatch {
  applied?: any
  at?: string
  enabled?: boolean
  env?: any[]
  error?: string
  files?: any[]
  items?: any[]
  kept?: any[]
  removed?: any[]
  machine_id?: string
}

export interface MachineVaultLoadMatch {
  machine_id: string
}

export interface MachineVaultUpdateData {
  machine_id: string
  applied?: any
  at?: string
  enabled?: boolean
  env?: any[]
  error?: string
  files?: any[]
  items?: any[]
  kept?: any[]
  removed?: any[]
}

export interface Me {
  activated?: boolean
  admin?: boolean
  adminUrl?: string
  allowedSpecs?: any[]
  alwaysOnAllowed?: boolean
  avatarUrl?: string
  billingEnabled?: boolean
  csrfToken?: string
  directSecretRefs?: boolean
  disabled?: boolean
  diskResize?: string
  email?: string
  emailInvites?: boolean
  exportOnly?: boolean
  fixedAutoSuspendSeconds?: number
  idleChoicesSeconds?: any[]
  inviteRequired?: boolean
  liveResize?: string
  login: string
  macQueue?: boolean
  machineMetrics?: boolean
  manualLifecycle?: boolean
  movePersonal?: boolean
  name?: string
  networkPolicy?: boolean
  oauthPublishing?: boolean
  org?: any
  orgId?: string
  paidActivation?: boolean
  plans?: any[]
  resizeRestart?: boolean
  termsVersion?: string
  userId: number
  waitlist?: Record<string, any>
  webhooksEnabled?: boolean
  workspaces?: any[]
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MeMatch {
  activated?: boolean
  admin?: boolean
  adminUrl?: string
  allowedSpecs?: any[]
  alwaysOnAllowed?: boolean
  avatarUrl?: string
  billingEnabled?: boolean
  csrfToken?: string
  directSecretRefs?: boolean
  disabled?: boolean
  diskResize?: string
  email?: string
  emailInvites?: boolean
  exportOnly?: boolean
  fixedAutoSuspendSeconds?: number
  idleChoicesSeconds?: any[]
  inviteRequired?: boolean
  liveResize?: string
  login?: string
  macQueue?: boolean
  machineMetrics?: boolean
  manualLifecycle?: boolean
  movePersonal?: boolean
  name?: string
  networkPolicy?: boolean
  oauthPublishing?: boolean
  org?: any
  orgId?: string
  paidActivation?: boolean
  plans?: any[]
  resizeRestart?: boolean
  termsVersion?: string
  userId?: number
  waitlist?: Record<string, any>
  webhooksEnabled?: boolean
  workspaces?: any[]
}

export interface MeLoadMatch {
  activated?: boolean
  admin?: boolean
  adminUrl?: string
  allowedSpecs?: any[]
  alwaysOnAllowed?: boolean
  avatarUrl?: string
  billingEnabled?: boolean
  csrfToken?: string
  directSecretRefs?: boolean
  disabled?: boolean
  diskResize?: string
  email?: string
  emailInvites?: boolean
  exportOnly?: boolean
  fixedAutoSuspendSeconds?: number
  idleChoicesSeconds?: any[]
  inviteRequired?: boolean
  liveResize?: string
  login?: string
  macQueue?: boolean
  machineMetrics?: boolean
  manualLifecycle?: boolean
  movePersonal?: boolean
  name?: string
  networkPolicy?: boolean
  oauthPublishing?: boolean
  org?: any
  orgId?: string
  paidActivation?: boolean
  plans?: any[]
  resizeRestart?: boolean
  termsVersion?: string
  userId?: number
  waitlist?: Record<string, any>
  webhooksEnabled?: boolean
  workspaces?: any[]
}

export interface Member {
  createdAt: string
  email?: string
  id?: string
  login: string
  role: string
  userId: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface MemberMatch {
  createdAt?: string
  email?: string
  id?: string | number
  login?: string
  role?: string
  userId?: number
  org_id?: string
}

export interface MemberListMatch {
  org_id: string
}

export interface MemberUpdateData {
  id: number
  org_id: string
  role?: string
}

export interface MemberRemoveMatch {
  id: number
  org_id: string
}

export interface OomClaim {
  anonRssBytes: number
  at: string
  bootId?: string
  cgroup: boolean
  pid: number
  process: string
  rssBytes: number
  uid?: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface OomClaimMatch {
  anonRssBytes?: number
  at?: string
  bootId?: string
  cgroup?: boolean
  pid?: number
  process?: string
  rssBytes?: number
  uid?: number
  machine_id?: string
}

export interface OomClaimCreateData {
  machine_id: string
  bootId: string
  cgroup: boolean
}

export interface OperationType {
  createdAt: string
  error: any
  forkInherited?: boolean
  forkMade?: string
  id: string
  machine?: any
  machineId: string
  phase?: string
  scheduledAt?: string
  state: string
  trigger?: string
  twin?: any
  type: string
  updatedAt: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface OperationMatch {
  createdAt?: string
  error?: any
  forkInherited?: boolean
  forkMade?: string
  id?: string
  machine?: any
  machineId?: string
  phase?: string
  scheduledAt?: string
  state?: string
  trigger?: string
  twin?: any
  type?: string
  updatedAt?: string
}

export interface OperationLoadMatch {
  id: string
  wait?: string
}

export interface Org {
  allowedSpecs?: any[]
  billing?: Record<string, any>
  cardMissingAt?: string
  createdAt: string
  disabledAt?: string
  id: string
  kind: string
  limits?: Record<string, any>
  name: string
  personal: boolean
  purgeAt?: string
  role?: string
  tier: string
  usage?: Record<string, any>
}

// What match() holds: a field of the record or a path parameter of a route.
export interface OrgMatch {
  allowedSpecs?: any[]
  billing?: Record<string, any>
  cardMissingAt?: string
  createdAt?: string
  disabledAt?: string
  id?: string
  kind?: string
  limits?: Record<string, any>
  name?: string
  personal?: boolean
  purgeAt?: string
  role?: string
  tier?: string
  usage?: Record<string, any>
}

export interface OrgLoadMatch {
  id: string
  period?: string
}

export interface OrgListMatch {
  allowedSpecs?: any[]
  billing?: Record<string, any>
  cardMissingAt?: string
  createdAt?: string
  disabledAt?: string
  id?: string
  kind?: string
  limits?: Record<string, any>
  name?: string
  personal?: boolean
  purgeAt?: string
  role?: string
  tier?: string
  usage?: Record<string, any>
}

export interface OrgUpdateData {
  id: string
  name?: string
}

export interface Port {
  access: string
  address?: string
  createdAt: string
  expiresAt?: null
  id: string
  machineId: string
  name: string
  port: number
  protocol?: string
  rotateToken?: boolean
  token?: string
  tokenUrl?: string
  url: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface PortMatch {
  access?: string
  address?: string
  createdAt?: string
  expiresAt?: null
  id?: string | number
  machineId?: string
  name?: string
  port?: number
  protocol?: string
  rotateToken?: boolean
  token?: string
  tokenUrl?: string
  url?: string
  machine_id?: string
}

export interface PortListMatch {
  access?: string
  address?: string
  createdAt?: string
  expiresAt?: null
  id?: string
  machineId?: string
  name?: string
  port?: number
  protocol?: string
  rotateToken?: boolean
  token?: string
  tokenUrl?: string
  url?: string
}

export interface PortCreateData {
  machine_id: string
  access?: string
  name?: string
  port: number
  protocol?: string
  rotateToken?: boolean
}

export interface PortRemoveMatch {
  id: number
  machine_id: string
}

export interface Process {
  command: string
  cpuPercent: number
  elapsedSeconds: number
  memPercent: number
  pid: number
  ppid: number
  user: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface ProcessMatch {
  command?: string
  cpuPercent?: number
  elapsedSeconds?: number
  memPercent?: number
  pid?: number
  ppid?: number
  user?: string
  machine_id?: string
}

export interface ProcessListMatch {
  machine_id: string
  all?: boolean
}

export interface Secret {
  createdAt: string
  delivery: string
  hosts: any[]
  id: string
  name: string
  orgId: string
  size: number
  updatedAt: string
  value?: string
  version: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface SecretMatch {
  createdAt?: string
  delivery?: string
  hosts?: any[]
  id?: string
  name?: string
  orgId?: string
  size?: number
  updatedAt?: string
  value?: string
  version?: number
  org_id?: string
}

export interface SecretListMatch {
  org_id: string
}

export interface SecretUpdateData {
  id: string
  org_id: string
  delivery?: string
  hosts?: any[]
  value?: string
}

export interface SecretRemoveMatch {
  id: string
  org_id: string
}

export interface SecretImport {
  delivery?: string
  hosts?: any[]
  items: any[]
  values?: Record<string, any>
}

// What match() holds: a field of the record or a path parameter of a route.
export interface SecretImportMatch {
  delivery?: string
  hosts?: any[]
  items?: any[]
  values?: Record<string, any>
  org_id?: string
}

export interface SecretImportCreateData {
  org_id: string
  delivery: string
  hosts?: any[]
  values: Record<string, any>
}

export interface Snapshot {
  createdAt: string
  dataSizeBytes?: number
  defaultSpec?: any
  description?: string
  error?: string
  exclusiveBytes?: number
  forFork?: boolean
  guestUser?: string
  id: string
  name: string
  orgId: string
  publishedAt?: string
  publisherLogin?: string
  rootOnly?: boolean
  rootSizeBytes: number
  sizeLocked?: boolean
  sourceMachineId: string
  sourceSnapshotSeq: number
  status: string
  template: Record<string, any>
  visibility?: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface SnapshotMatch {
  createdAt?: string
  dataSizeBytes?: number
  defaultSpec?: any
  description?: string
  error?: string
  exclusiveBytes?: number
  forFork?: boolean
  guestUser?: string
  id?: string
  name?: string
  orgId?: string
  publishedAt?: string
  publisherLogin?: string
  rootOnly?: boolean
  rootSizeBytes?: number
  sizeLocked?: boolean
  sourceMachineId?: string
  sourceSnapshotSeq?: number
  status?: string
  template?: Record<string, any>
  visibility?: string
  machine_id?: string
}

export interface SnapshotLoadMatch {
  id: string
}

export interface SnapshotListMatch {
  createdAt?: string
  dataSizeBytes?: number
  defaultSpec?: any
  description?: string
  error?: string
  exclusiveBytes?: number
  forFork?: boolean
  guestUser?: string
  id?: string
  name?: string
  orgId?: string
  publishedAt?: string
  publisherLogin?: string
  rootOnly?: boolean
  rootSizeBytes?: number
  sizeLocked?: boolean
  sourceMachineId?: string
  sourceSnapshotSeq?: number
  status?: string
  template?: Record<string, any>
  visibility?: string
}

export interface SnapshotCreateData {
  machine_id: string
  description?: string
  forFork?: boolean
  name: string
  rootOnly?: boolean
}

export interface SnapshotRemoveMatch {
  id: string
}

export interface SshToken {
  background?: boolean
  backgroundActive?: boolean
  command?: string
  createdAt?: string
  expiresAt?: string
  host?: string
  hostKeyFingerprint?: string
  id: string
  machineId?: string
  moshCommand?: string
  name: string
  noExpiry?: boolean
  port?: number
  revokedAt?: string
  token?: string
  ttlSeconds?: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface SshTokenMatch {
  background?: boolean
  backgroundActive?: boolean
  command?: string
  createdAt?: string
  expiresAt?: string
  host?: string
  hostKeyFingerprint?: string
  id?: string
  machineId?: string
  moshCommand?: string
  name?: string
  noExpiry?: boolean
  port?: number
  revokedAt?: string
  token?: string
  ttlSeconds?: number
  machine_id?: string
}

export interface SshTokenListMatch {
  machine_id: string
}

export interface SshTokenCreateData {
  machine_id: string
  background?: boolean
  name?: string
  noExpiry?: boolean
  ttlSeconds?: number
}

export interface SshTokenRemoveMatch {
  id: string
  machine_id: string
}

export interface Template {
  arch: string
  capabilities?: any[]
  creatable?: boolean
  default?: boolean
  defaultSpec: Record<string, any>
  description?: string
  digest: string
  gpu?: boolean
  gpuMode?: string
  gpuTypes?: any[]
  hidden?: boolean
  id: string
  kernel?: string
  latest?: boolean
  minimumLease?: any
  os?: string
  ownSize?: boolean
  pool?: string
  preboot?: boolean
  prebootSpecs?: any[]
  restricted?: boolean
  runtime?: Record<string, any>
  sizes?: any[]
  staged?: boolean
  version: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface TemplateMatch {
  arch?: string
  capabilities?: any[]
  creatable?: boolean
  default?: boolean
  defaultSpec?: Record<string, any>
  description?: string
  digest?: string
  gpu?: boolean
  gpuMode?: string
  gpuTypes?: any[]
  hidden?: boolean
  id?: string
  kernel?: string
  latest?: boolean
  minimumLease?: any
  os?: string
  ownSize?: boolean
  pool?: string
  preboot?: boolean
  prebootSpecs?: any[]
  restricted?: boolean
  runtime?: Record<string, any>
  sizes?: any[]
  staged?: boolean
  version?: string
}

export interface TemplateListMatch {
  org_id?: string
}

export interface UploadUrl {
  expiresAt: string
  expiresInSeconds?: number
  maxBytes: number
  method: string
  mode?: string
  parents?: boolean
  path: string
  url: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface UploadUrlMatch {
  expiresAt?: string
  expiresInSeconds?: number
  maxBytes?: number
  method?: string
  mode?: string
  parents?: boolean
  path?: string
  url?: string
  machine_id?: string
}

export interface UploadUrlCreateData {
  machine_id: string
  expiresInSeconds?: number
  mode?: string
  parents?: boolean
  path: string
}

export interface Usage {
  allocatedDiskGiB?: number
  computedAt: string | null
  cost?: any
  exclusiveBytes: number
  images: number
  limits: Record<string, any>
  logicalBytes: number
  machines: number
  org?: any
  snapshots: number
  storage?: any
  storedBytes: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface UsageMatch {
  allocatedDiskGiB?: number
  computedAt?: string | null
  cost?: any
  exclusiveBytes?: number
  images?: number
  limits?: Record<string, any>
  logicalBytes?: number
  machines?: number
  org?: any
  snapshots?: number
  storage?: any
  storedBytes?: number
}

export interface UsageLoadMatch {
  org?: string
}

export interface UsageMachine {
  computeUSD: number
  deletedAt?: string
  diskGiBSeconds: number
  diskUSD: number
  egressBytes: number
  egressUSD: number
  free: boolean
  gpuSeconds?: number
  gpuType?: string
  gpuUSD?: number
  gpus?: number
  id: string
  memGiBSeconds: number
  metadata: Record<string, any>
  name: string | null
  runningSeconds: number
  vcpuSeconds: number
}

// What match() holds: a field of the record or a path parameter of a route.
export interface UsageMachineMatch {
  computeUSD?: number
  deletedAt?: string
  diskGiBSeconds?: number
  diskUSD?: number
  egressBytes?: number
  egressUSD?: number
  free?: boolean
  gpuSeconds?: number
  gpuType?: string
  gpuUSD?: number
  gpus?: number
  id?: string
  memGiBSeconds?: number
  metadata?: Record<string, any>
  name?: string | null
  runningSeconds?: number
  vcpuSeconds?: number
}

export interface UsageMachineListMatch {
  from?: string
  limit?: number
  metadata?: any[]
  offset?: number
  order?: string
  org?: string
  q?: string
  sort?: string
  to?: string
}

export interface Webhook {
  createdAt: string
  description: string
  disabledReason?: string
  enabled: boolean
  events: any[]
  failingSince?: string
  id: string
  orgId: string
  secret?: string
  updatedAt: string
  url: string
}

// What match() holds: a field of the record or a path parameter of a route.
export interface WebhookMatch {
  createdAt?: string
  description?: string
  disabledReason?: string
  enabled?: boolean
  events?: any[]
  failingSince?: string
  id?: string
  orgId?: string
  secret?: string
  updatedAt?: string
  url?: string
  org_id?: string
}

export interface WebhookLoadMatch {
  id: string
  org_id: string
}

export interface WebhookListMatch {
  org_id: string
}

export interface WebhookCreateData {
  org_id: string
  description?: string
  enabled?: boolean
  events: any[]
  url: string

  // Selects a custom action instead of the plain create:
  //   'rotate' | 'test'
  // The remaining keys are that action's own payload.
  $action?: string
  [action: string]: any
}

export interface WebhookUpdateData {
  id: string
  org_id: string
  description?: string
  enabled?: boolean
  events?: any[]
  url?: string
}

export interface WebhookRemoveMatch {
  id: string
  org_id: string
}

