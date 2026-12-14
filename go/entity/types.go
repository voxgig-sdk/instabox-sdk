// Typed models for the Instabox SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Do not edit by hand.
package entity

import (
	"encoding/json"

	"github.com/voxgig-sdk/instabox-sdk/go/core"
)

// ActivityLease is the typed data model for the activity_lease entity.
type ActivityLease struct {
	ExpiresAt string `json:"expiresAt"`
	Id string `json:"id"`
	MachineId string `json:"machineId"`
	TtlSeconds *int `json:"ttlSeconds,omitempty"`
}

// ActivityLeaseUpdateData is the typed request payload for ActivityLeaseEntity.UpdateTyped.
type ActivityLeaseUpdateData struct {
	Id string `json:"id"`
	MachineId string `json:"machine_id"`
	TtlSeconds *int `json:"ttlSeconds,omitempty"`
}

// ActivityLeaseRemoveMatch is the typed request payload for ActivityLeaseEntity.RemoveTyped.
type ActivityLeaseRemoveMatch struct {
	Id string `json:"id"`
	MachineId string `json:"machine_id"`
}

// App is the typed data model for the app entity.
type App struct {
}

// AppLoadMatch is the typed request payload for AppEntity.LoadTyped.
type AppLoadMatch struct {
	MachineId string `json:"machine_id"`
}

// AppTemplate is the typed data model for the app_template entity.
type AppTemplate struct {
	AuthorGithub *string `json:"authorGithub,omitempty"`
	Authors *[]any `json:"authors,omitempty"`
	AvailableGpu *string `json:"availableGpu,omitempty"`
	Extras *[]any `json:"extras,omitempty"`
	Gpus []any `json:"gpus"`
	Id string `json:"id"`
	InstallCount *int `json:"installCount,omitempty"`
	InstallScope *string `json:"installScope,omitempty"`
	Kind *string `json:"kind,omitempty"`
	RecipeUrl *string `json:"recipeUrl,omitempty"`
	Title string `json:"title"`
}

// AppTemplateListMatch is the typed request payload for AppTemplateEntity.ListTyped.
type AppTemplateListMatch struct {
	AvailableFor *string `json:"available_for,omitempty"`
	Org *string `json:"org,omitempty"`
}

// Delivery is the typed data model for the delivery entity.
type Delivery struct {
	AttemptLog []any `json:"attemptLog"`
	Attempts int `json:"attempts"`
	CreatedAt string `json:"createdAt"`
	EventId string `json:"eventId"`
	EventType string `json:"eventType"`
	Id string `json:"id"`
	LastAttemptAt *string `json:"lastAttemptAt,omitempty"`
	LastError *string `json:"lastError,omitempty"`
	LastStatus *int `json:"lastStatus,omitempty"`
	NextAttemptAt *string `json:"nextAttemptAt,omitempty"`
	Payload map[string]any `json:"payload"`
	Retryable bool `json:"retryable"`
	State string `json:"state"`
}

// DeliveryListMatch is the typed request payload for DeliveryEntity.ListTyped.
type DeliveryListMatch struct {
	OrgId string `json:"org_id"`
	WebhookId string `json:"webhook_id"`
	Cursor *string `json:"cursor,omitempty"`
	Limit *int `json:"limit,omitempty"`
}

// DeliveryUpdateData is the typed request payload for DeliveryEntity.UpdateTyped.
type DeliveryUpdateData struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
	WebhookId string `json:"webhook_id"`
	AttemptLog *[]any `json:"attemptLog,omitempty"`
	Attempts *int `json:"attempts,omitempty"`
	CreatedAt *string `json:"createdAt,omitempty"`
	EventId *string `json:"eventId,omitempty"`
	EventType *string `json:"eventType,omitempty"`
	LastAttemptAt *string `json:"lastAttemptAt,omitempty"`
	LastError *string `json:"lastError,omitempty"`
	LastStatus *int `json:"lastStatus,omitempty"`
	NextAttemptAt *string `json:"nextAttemptAt,omitempty"`
	Payload *map[string]any `json:"payload,omitempty"`
	Retryable *bool `json:"retryable,omitempty"`
	State *string `json:"state,omitempty"`
}

// ExecHistoryEntry is the typed data model for the exec_history_entry entity.
type ExecHistoryEntry struct {
	Command string `json:"command"`
	Cwd *string `json:"cwd,omitempty"`
	DurationMs int `json:"durationMs"`
	EndedAt string `json:"endedAt"`
	ExitCode int `json:"exitCode"`
	Id string `json:"id"`
	MachineId string `json:"machineId"`
	OutputTruncated bool `json:"outputTruncated"`
	Signal *string `json:"signal,omitempty"`
	StartedAt string `json:"startedAt"`
	Status string `json:"status"`
	Stderr *string `json:"stderr,omitempty"`
	StderrBytes int `json:"stderrBytes"`
	Stdout *string `json:"stdout,omitempty"`
	StdoutBytes int `json:"stdoutBytes"`
	Streamed bool `json:"streamed"`
	TimedOut bool `json:"timedOut"`
	Truncated bool `json:"truncated"`
	UserId int `json:"userId"`
}

// ExecHistoryEntryLoadMatch is the typed request payload for ExecHistoryEntryEntity.LoadTyped.
type ExecHistoryEntryLoadMatch struct {
	Id string `json:"id"`
	MachineId string `json:"machine_id"`
}

// ExecHistoryEntryListMatch is the typed request payload for ExecHistoryEntryEntity.ListTyped.
type ExecHistoryEntryListMatch struct {
	MachineId string `json:"machine_id"`
	Cursor *string `json:"cursor,omitempty"`
	Limit *int `json:"limit,omitempty"`
}

// Export is the typed data model for the export entity.
type Export struct {
	Bytes int `json:"bytes"`
	CreatedAt string `json:"createdAt"`
	Error *string `json:"error,omitempty"`
	ExpiresAt *string `json:"expiresAt,omitempty"`
	FileName string `json:"fileName"`
	Id string `json:"id"`
	MachineId *string `json:"machineId,omitempty"`
	Name string `json:"name"`
	OrgId string `json:"orgId"`
	ReadyAt *string `json:"readyAt,omitempty"`
	RequestedBy *int `json:"requestedBy,omitempty"`
	SavedAt *string `json:"savedAt,omitempty"`
	Sha256 *string `json:"sha256,omitempty"`
	SnapshotId *string `json:"snapshotId,omitempty"`
	Status string `json:"status"`
}

// ExportLoadMatch is the typed request payload for ExportEntity.LoadTyped.
type ExportLoadMatch struct {
	Id string `json:"id"`
}

// ExportCreateData is the typed request payload for ExportEntity.CreateTyped.
type ExportCreateData struct {
	OrgId string `json:"org_id"`
	MachineId *string `json:"machineId,omitempty"`
	SnapshotId *string `json:"snapshotId,omitempty"`
}

// ExportSource is the typed data model for the export_source entity.
type ExportSource struct {
	DataSizeBytes int `json:"dataSizeBytes"`
	Export *map[string]any `json:"export,omitempty"`
	Exportable *bool `json:"exportable,omitempty"`
	Id string `json:"id"`
	Kind string `json:"kind"`
	Name string `json:"name"`
}

// ExportSourceListMatch is the typed request payload for ExportSourceEntity.ListTyped.
type ExportSourceListMatch struct {
	OrgId string `json:"org_id"`
}

// FeedbackReport is the typed data model for the feedback_report entity.
type FeedbackReport struct {
	Area *string `json:"area,omitempty"`
	ClientVersion *string `json:"client_version,omitempty"`
	Command *string `json:"command,omitempty"`
	Component *string `json:"component,omitempty"`
	Detail *string `json:"detail,omitempty"`
	DocRef *string `json:"doc_ref,omitempty"`
	Error *string `json:"error,omitempty"`
	Expected *string `json:"expected,omitempty"`
	Id string `json:"id"`
	Os *string `json:"os,omitempty"`
	Sandbox *string `json:"sandbox,omitempty"`
	Severity *string `json:"severity,omitempty"`
	Status string `json:"status"`
	Ticket *map[string]any `json:"ticket,omitempty"`
	Title *string `json:"title,omitempty"`
	Type *string `json:"type,omitempty"`
	Workaround *string `json:"workaround,omitempty"`
}

// FeedbackReportCreateData is the typed request payload for FeedbackReportEntity.CreateTyped.
type FeedbackReportCreateData struct {
	Area *string `json:"area,omitempty"`
	ClientVersion *string `json:"client_version,omitempty"`
	Command *string `json:"command,omitempty"`
	Component string `json:"component"`
	Detail string `json:"detail"`
	DocRef *string `json:"doc_ref,omitempty"`
	Error *string `json:"error,omitempty"`
	Expected *string `json:"expected,omitempty"`
	Os *string `json:"os,omitempty"`
	Sandbox *string `json:"sandbox,omitempty"`
	Severity *string `json:"severity,omitempty"`
	Title string `json:"title"`
	Type string `json:"type"`
	Workaround *string `json:"workaround,omitempty"`
}

// File is the typed data model for the file entity.
type File struct {
	Binary *bool `json:"binary,omitempty"`
	Content *string `json:"content,omitempty"`
	Created *bool `json:"created,omitempty"`
	Entries *[]any `json:"entries,omitempty"`
	ModTime *string `json:"modTime,omitempty"`
	Mode string `json:"mode"`
	Name *string `json:"name,omitempty"`
	Path *string `json:"path,omitempty"`
	Sha256 *string `json:"sha256,omitempty"`
	Size int `json:"size"`
	Target *string `json:"target,omitempty"`
	Truncated *bool `json:"truncated,omitempty"`
	Type *string `json:"type,omitempty"`
}

// FileLoadMatch is the typed request payload for FileEntity.LoadTyped.
type FileLoadMatch struct {
	MachineId string `json:"machine_id"`
	Path *string `json:"path,omitempty"`
}

// FileListMatch is the typed request payload for FileEntity.ListTyped.
type FileListMatch struct {
	MachineId string `json:"machine_id"`
	Path *string `json:"path,omitempty"`
}

// FileUpdateData is the typed request payload for FileEntity.UpdateTyped.
type FileUpdateData struct {
	MachineId string `json:"machine_id"`
	Mode *string `json:"mode,omitempty"`
	Parent *bool `json:"parent,omitempty"`
	Path string `json:"path"`
	Token *string `json:"token,omitempty"`
	Binary *bool `json:"binary,omitempty"`
	Content *string `json:"content,omitempty"`
	Created *bool `json:"created,omitempty"`
	Entries *[]any `json:"entries,omitempty"`
	ModTime *string `json:"modTime,omitempty"`
	Name *string `json:"name,omitempty"`
	Sha256 *string `json:"sha256,omitempty"`
	Size *int `json:"size,omitempty"`
	Target *string `json:"target,omitempty"`
	Truncated *bool `json:"truncated,omitempty"`
	Type *string `json:"type,omitempty"`
}

// GithubJob is the typed data model for the github_job entity.
type GithubJob struct {
	Actor *string `json:"actor,omitempty"`
	Branch *string `json:"branch,omitempty"`
	Commit *string `json:"commit,omitempty"`
	CompletedAt *string `json:"completedAt,omitempty"`
	CompletionSource *string `json:"completionSource,omitempty"`
	Conclusion *string `json:"conclusion,omitempty"`
	CreatedAt string `json:"createdAt"`
	Id int `json:"id"`
	Job *string `json:"job,omitempty"`
	Labels []any `json:"labels"`
	MachineId *string `json:"machineId,omitempty"`
	RanOn *string `json:"ranOn,omitempty"`
	ReadyAt *string `json:"readyAt,omitempty"`
	Reason *string `json:"reason,omitempty"`
	Repo string `json:"repo"`
	Size *string `json:"size,omitempty"`
	Snapshot *string `json:"snapshot,omitempty"`
	StartedAt *string `json:"startedAt,omitempty"`
	State string `json:"state"`
	Wait *string `json:"wait,omitempty"`
	Workflow *string `json:"workflow,omitempty"`
}

// GithubJobLoadMatch is the typed request payload for GithubJobEntity.LoadTyped.
type GithubJobLoadMatch struct {
	Id int `json:"id"`
	OrgId string `json:"org_id"`
}

// GithubJobListMatch is the typed request payload for GithubJobEntity.ListTyped.
type GithubJobListMatch struct {
	OrgId string `json:"org_id"`
	From *string `json:"from,omitempty"`
	Limit *int `json:"limit,omitempty"`
	Offset *int `json:"offset,omitempty"`
	State *string `json:"state,omitempty"`
	To *string `json:"to,omitempty"`
}

// GithubJobStat is the typed data model for the github_job_stat entity.
type GithubJobStat struct {
	Buckets *[]any `json:"buckets,omitempty"`
	BySize []any `json:"bySize"`
	Days int `json:"days"`
	Jobs int `json:"jobs"`
	Passed int `json:"passed"`
	PerDay []any `json:"perDay"`
	Ran int `json:"ran"`
	Run *map[string]any `json:"run,omitempty"`
	Step *int `json:"step,omitempty"`
	Wait *map[string]any `json:"wait,omitempty"`
}

// GithubJobStatLoadMatch is the typed request payload for GithubJobStatEntity.LoadTyped.
type GithubJobStatLoadMatch struct {
	OrgId string `json:"org_id"`
	From *string `json:"from,omitempty"`
	Step *int `json:"step,omitempty"`
	To *string `json:"to,omitempty"`
	Tz *string `json:"tz,omitempty"`
}

// GpuQueue is the typed data model for the gpu_queue entity.
type GpuQueue struct {
	Cancelling *bool `json:"cancelling,omitempty"`
	EnqueuedAt string `json:"enqueuedAt"`
	ExpiresAt string `json:"expiresAt"`
	GpuType string `json:"gpuType"`
	Gpus int `json:"gpus"`
	Id string `json:"id"`
	Kind string `json:"kind"`
	MachineId string `json:"machineId"`
	MachineName *string `json:"machineName,omitempty"`
	OrgId string `json:"orgId"`
	Position *int `json:"position,omitempty"`
	Reason *string `json:"reason,omitempty"`
	ResolvedAt *string `json:"resolvedAt,omitempty"`
	State string `json:"state"`
}

// GpuQueueListMatch is the typed request payload for GpuQueueEntity.ListTyped.
type GpuQueueListMatch struct {
	Cursor *string `json:"cursor,omitempty"`
	Limit *int `json:"limit,omitempty"`
	OrgId *string `json:"org_id,omitempty"`
	State *string `json:"state,omitempty"`
}

// GpuQueueRemoveMatch is the typed request payload for GpuQueueEntity.RemoveTyped.
type GpuQueueRemoveMatch struct {
	Id string `json:"id"`
}

// Identity is the typed data model for the identity entity.
type Identity struct {
	Audience string `json:"audience"`
	ClaimMetadata []any `json:"claimMetadata"`
	CreatedAt string `json:"createdAt"`
	Header string `json:"header"`
	Hosts []any `json:"hosts"`
	Id string `json:"id"`
	Name string `json:"name"`
	OrgId string `json:"orgId"`
	UpdatedAt string `json:"updatedAt"`
	Version int `json:"version"`
}

// IdentityListMatch is the typed request payload for IdentityEntity.ListTyped.
type IdentityListMatch struct {
	OrgId string `json:"org_id"`
}

// IdentityUpdateData is the typed request payload for IdentityEntity.UpdateTyped.
type IdentityUpdateData struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
	Audience *string `json:"audience,omitempty"`
	ClaimMetadata *[]any `json:"claimMetadata,omitempty"`
	Header *string `json:"header,omitempty"`
	Hosts *[]any `json:"hosts,omitempty"`
}

// IdentityRemoveMatch is the typed request payload for IdentityEntity.RemoveTyped.
type IdentityRemoveMatch struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
}

// Invite is the typed data model for the invite entity.
type Invite struct {
	CreatedAt string `json:"createdAt"`
	CreatedBy int `json:"createdBy"`
	Email *string `json:"email,omitempty"`
	ExpiresAt string `json:"expiresAt"`
	Id string `json:"id"`
	OrgId string `json:"orgId"`
	RedeemedAt *string `json:"redeemedAt,omitempty"`
	RedeemedBy *int `json:"redeemedBy,omitempty"`
	RevokedAt *string `json:"revokedAt,omitempty"`
	Role string `json:"role"`
}

// InviteListMatch is the typed request payload for InviteEntity.ListTyped.
type InviteListMatch struct {
	OrgId string `json:"org_id"`
}

// InviteCreateData is the typed request payload for InviteEntity.CreateTyped.
type InviteCreateData struct {
	OrgId string `json:"org_id"`
	Email string `json:"email"`
	Role *string `json:"role,omitempty"`
}

// InviteRemoveMatch is the typed request payload for InviteEntity.RemoveTyped.
type InviteRemoveMatch struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
}

// InviteCode is the typed data model for the invite_code entity.
type InviteCode struct {
	Code string `json:"code"`
	CreatedAt string `json:"createdAt"`
	MaxUses int `json:"maxUses"`
	Redeemers []any `json:"redeemers"`
	State string `json:"state"`
	UseCount int `json:"useCount"`
}

// InviteCodeLoadMatch is the typed request payload for InviteCodeEntity.LoadTyped.
type InviteCodeLoadMatch struct {
	OrgId string `json:"org_id"`
}

// InviteCodeUpdateData is the typed request payload for InviteCodeEntity.UpdateTyped.
type InviteCodeUpdateData struct {
	OrgId string `json:"org_id"`
	Code *string `json:"code,omitempty"`
	CreatedAt *string `json:"createdAt,omitempty"`
	MaxUses *int `json:"maxUses,omitempty"`
	Redeemers *[]any `json:"redeemers,omitempty"`
	State *string `json:"state,omitempty"`
	UseCount *int `json:"useCount,omitempty"`
}

// MacQueue is the typed data model for the mac_queue entity.
type MacQueue struct {
	Id *string `json:"id,omitempty"`
}

// MacQueueRemoveMatch is the typed request payload for MacQueueEntity.RemoveTyped.
type MacQueueRemoveMatch struct {
	Id string `json:"id"`
}

// Machine is the typed data model for the machine entity.
type Machine struct {
	AbuseLock *map[string]any `json:"abuseLock,omitempty"`
	AcceptMinimumLease *bool `json:"acceptMinimumLease,omitempty"`
	AppServices *[]any `json:"appServices,omitempty"`
	AppTemplateId *string `json:"appTemplateId,omitempty"`
	Apply *string `json:"apply,omitempty"`
	ArchiveAt *any `json:"archiveAt,omitempty"`
	ArchiveSeconds *int `json:"archiveSeconds,omitempty"`
	AutoSuspendAfterSeconds any `json:"autoSuspendAfterSeconds"`
	AutoSuspendedAt *string `json:"autoSuspendedAt,omitempty"`
	CancelScheduled *bool `json:"cancelScheduled,omitempty"`
	CiJob *map[string]any `json:"ciJob,omitempty"`
	CooldownReason *string `json:"cooldownReason,omitempty"`
	CooldownUntil any `json:"cooldownUntil"`
	CreatedAt string `json:"createdAt"`
	CreatedByApp *map[string]any `json:"createdByApp,omitempty"`
	DeleteAfterSeconds *int `json:"deleteAfterSeconds,omitempty"`
	DeleteAt *any `json:"deleteAt,omitempty"`
	DesiredState string `json:"desiredState"`
	DirectSecrets *[]any `json:"directSecrets,omitempty"`
	EarlyAllowanceEnded *bool `json:"earlyAllowanceEnded,omitempty"`
	Env *map[string]any `json:"env,omitempty"`
	EnvNames *[]any `json:"envNames,omitempty"`
	EnvSecrets *[]any `json:"envSecrets,omitempty"`
	Error *any `json:"error,omitempty"`
	FailFast *bool `json:"failFast,omitempty"`
	ForkInherited *bool `json:"forkInherited,omitempty"`
	ForkMade *string `json:"forkMade,omitempty"`
	Free *bool `json:"free,omitempty"`
	Gpu *string `json:"gpu,omitempty"`
	GpuRuntimeExpiredMinutes *int `json:"gpuRuntimeExpiredMinutes,omitempty"`
	GuestUser string `json:"guestUser"`
	Id string `json:"id"`
	Identities *[]any `json:"identities,omitempty"`
	Image *any `json:"image,omitempty"`
	ImageId *string `json:"imageId,omitempty"`
	LastError *map[string]any `json:"lastError,omitempty"`
	LastOom *map[string]any `json:"lastOom,omitempty"`
	Lease *any `json:"lease,omitempty"`
	Machine *any `json:"machine,omitempty"`
	MachineId *string `json:"machineId,omitempty"`
	MaxRunMinutes int `json:"maxRunMinutes"`
	MemMiB *int `json:"memMiB,omitempty"`
	Metadata map[string]any `json:"metadata"`
	Model *string `json:"model,omitempty"`
	Name string `json:"name"`
	NetworkPolicy *map[string]any `json:"networkPolicy,omitempty"`
	OomKills *int `json:"oomKills,omitempty"`
	OperationId any `json:"operationId"`
	OrgId string `json:"orgId"`
	PersistentDiskGiB *int `json:"persistentDiskGiB,omitempty"`
	Phase *string `json:"phase,omitempty"`
	Pool *string `json:"pool,omitempty"`
	Queue *map[string]any `json:"queue,omitempty"`
	ReadyAt *string `json:"readyAt,omitempty"`
	Revision int `json:"revision"`
	RootDiskGiB *int `json:"rootDiskGiB,omitempty"`
	RunStartedAt any `json:"runStartedAt"`
	Runtime map[string]any `json:"runtime"`
	ScheduledAt *string `json:"scheduledAt,omitempty"`
	Secrets *any `json:"secrets,omitempty"`
	Snapshot *map[string]any `json:"snapshot,omitempty"`
	SnapshotId *string `json:"snapshotId,omitempty"`
	Spec map[string]any `json:"spec"`
	State string `json:"state"`
	Storage map[string]any `json:"storage"`
	Suspendable *bool `json:"suspendable,omitempty"`
	Template map[string]any `json:"template"`
	TemplateId *string `json:"templateId,omitempty"`
	TemplateVersion *string `json:"templateVersion,omitempty"`
	Trigger *string `json:"trigger,omitempty"`
	Twin *any `json:"twin,omitempty"`
	Type *string `json:"type,omitempty"`
	UpdatedAt string `json:"updatedAt"`
	Vault bool `json:"vault"`
	Vcpus *int `json:"vcpus,omitempty"`
}

// MachineLoadMatch is the typed request payload for MachineEntity.LoadTyped.
type MachineLoadMatch struct {
	Id string `json:"id"`
}

// MachineListMatch is the typed request payload for MachineEntity.ListTyped.
type MachineListMatch struct {
	Cursor *string `json:"cursor,omitempty"`
	Limit *int `json:"limit,omitempty"`
	Metadata *[]any `json:"metadata,omitempty"`
}

// MachineCreateData is the typed request payload for MachineEntity.CreateTyped.
type MachineCreateData struct {
	AcceptMinimumLease *bool `json:"acceptMinimumLease,omitempty"`
	AppServices *[]any `json:"appServices,omitempty"`
	AppTemplateId *string `json:"appTemplateId,omitempty"`
	ArchiveSeconds *int `json:"archiveSeconds,omitempty"`
	AutoSuspendAfterSeconds *any `json:"autoSuspendAfterSeconds,omitempty"`
	DeleteAfterSeconds *int `json:"deleteAfterSeconds,omitempty"`
	DesiredState *string `json:"desiredState,omitempty"`
	DirectSecrets *[]any `json:"directSecrets,omitempty"`
	Env *map[string]any `json:"env,omitempty"`
	EnvSecrets *[]any `json:"envSecrets,omitempty"`
	FailFast *bool `json:"failFast,omitempty"`
	Gpu *string `json:"gpu,omitempty"`
	Identities *[]any `json:"identities,omitempty"`
	ImageId *string `json:"imageId,omitempty"`
	MaxRunMinutes *int `json:"maxRunMinutes,omitempty"`
	MemMiB *int `json:"memMiB,omitempty"`
	Metadata *map[string]any `json:"metadata,omitempty"`
	Model *string `json:"model,omitempty"`
	Name *string `json:"name,omitempty"`
	NetworkPolicy *map[string]any `json:"networkPolicy,omitempty"`
	PersistentDiskGiB *int `json:"persistentDiskGiB,omitempty"`
	Pool *string `json:"pool,omitempty"`
	Queue *map[string]any `json:"queue,omitempty"`
	RootDiskGiB *int `json:"rootDiskGiB,omitempty"`
	Secrets *any `json:"secrets,omitempty"`
	SnapshotId *string `json:"snapshotId,omitempty"`
	TemplateId *string `json:"templateId,omitempty"`
	TemplateVersion *string `json:"templateVersion,omitempty"`
	Vault *bool `json:"vault,omitempty"`
	Vcpus *int `json:"vcpus,omitempty"`
}

// MachineUpdateData is the typed request payload for MachineEntity.UpdateTyped.
type MachineUpdateData struct {
	Id string `json:"id"`
	Apply *string `json:"apply,omitempty"`
	AutoSuspendAfterSeconds *any `json:"autoSuspendAfterSeconds,omitempty"`
	CancelScheduled *bool `json:"cancelScheduled,omitempty"`
	MaxRunMinutes *int `json:"maxRunMinutes,omitempty"`
	MemMiB *int `json:"memMiB,omitempty"`
	Metadata *map[string]any `json:"metadata,omitempty"`
	Name *string `json:"name,omitempty"`
	NetworkPolicy *map[string]any `json:"networkPolicy,omitempty"`
	PersistentDiskGiB *int `json:"persistentDiskGiB,omitempty"`
	RootDiskGiB *int `json:"rootDiskGiB,omitempty"`
	Vault *bool `json:"vault,omitempty"`
	Vcpus *int `json:"vcpus,omitempty"`
}

// MachineRemoveMatch is the typed request payload for MachineEntity.RemoveTyped.
type MachineRemoveMatch struct {
	Id string `json:"id"`
	Now *bool `json:"now,omitempty"`
}

// MachineIdentity is the typed data model for the machine_identity entity.
type MachineIdentity struct {
	Identities []any `json:"identities"`
	Items []any `json:"items"`
	State string `json:"state"`
}

// MachineIdentityLoadMatch is the typed request payload for MachineIdentityEntity.LoadTyped.
type MachineIdentityLoadMatch struct {
	MachineId string `json:"machine_id"`
}

// MachineIdentityUpdateData is the typed request payload for MachineIdentityEntity.UpdateTyped.
type MachineIdentityUpdateData struct {
	MachineId string `json:"machine_id"`
	Identities *[]any `json:"identities,omitempty"`
}

// MachineLog is the typed data model for the machine_log entity.
type MachineLog struct {
	Console string `json:"console"`
	ConsoleReset *bool `json:"consoleReset,omitempty"`
	ConsoleTruncated *bool `json:"consoleTruncated,omitempty"`
	ConsoleUnavailable *string `json:"consoleUnavailable,omitempty"`
	Cursor int `json:"cursor"`
	MachineId string `json:"machineId"`
	Operations []any `json:"operations"`
	State string `json:"state"`
}

// MachineLogLoadMatch is the typed request payload for MachineLogEntity.LoadTyped.
type MachineLogLoadMatch struct {
	MachineId string `json:"machine_id"`
	After *int `json:"after,omitempty"`
	Tail *int `json:"tail,omitempty"`
}

// MachineMetric is the typed data model for the machine_metric entity.
type MachineMetric struct {
	CpuCount int `json:"cpuCount"`
	CpuUsedPct float64 `json:"cpuUsedPct"`
	DiskReadBytesPerSec *float64 `json:"diskReadBytesPerSec,omitempty"`
	DiskTotal int `json:"diskTotal"`
	DiskUsed *int `json:"diskUsed,omitempty"`
	DiskWriteBytesPerSec *float64 `json:"diskWriteBytesPerSec,omitempty"`
	GpuCount *int `json:"gpuCount,omitempty"`
	GpuMemTotal *int `json:"gpuMemTotal,omitempty"`
	GpuMemUsed *int `json:"gpuMemUsed,omitempty"`
	GpuUsedPct *float64 `json:"gpuUsedPct,omitempty"`
	MemTotal int `json:"memTotal"`
	MemUsed int `json:"memUsed"`
	NetInBytesPerSec *float64 `json:"netInBytesPerSec,omitempty"`
	NetOutBytesPerSec *float64 `json:"netOutBytesPerSec,omitempty"`
	Timestamp string `json:"timestamp"`
}

// MachineMetricListMatch is the typed request payload for MachineMetricEntity.ListTyped.
type MachineMetricListMatch struct {
	MachineId string `json:"machine_id"`
	Since *string `json:"since,omitempty"`
}

// MachineSecret is the typed data model for the machine_secret entity.
type MachineSecret struct {
	DirectSecrets []any `json:"directSecrets"`
	EnvSecrets []any `json:"envSecrets"`
	Guest *map[string]any `json:"guest,omitempty"`
	Items []any `json:"items"`
	Proxy *map[string]any `json:"proxy,omitempty"`
	Secrets any `json:"secrets"`
	Usage *[]any `json:"usage,omitempty"`
	Version int `json:"version"`
}

// MachineSecretLoadMatch is the typed request payload for MachineSecretEntity.LoadTyped.
type MachineSecretLoadMatch struct {
	MachineId string `json:"machine_id"`
}

// MachineSecretCreateData is the typed request payload for MachineSecretEntity.CreateTyped.
type MachineSecretCreateData struct {
	MachineId string `json:"machine_id"`
	DirectSecrets []any `json:"directSecrets"`
	EnvSecrets []any `json:"envSecrets"`
	Guest *map[string]any `json:"guest,omitempty"`
	Items []any `json:"items"`
	Proxy *map[string]any `json:"proxy,omitempty"`
	Secrets any `json:"secrets"`
	Usage *[]any `json:"usage,omitempty"`
	Version int `json:"version"`
}

// MachineSecretUpdateData is the typed request payload for MachineSecretEntity.UpdateTyped.
type MachineSecretUpdateData struct {
	MachineId string `json:"machine_id"`
	DirectSecrets *[]any `json:"directSecrets,omitempty"`
	EnvSecrets *[]any `json:"envSecrets,omitempty"`
	Secrets *any `json:"secrets,omitempty"`
}

// MachineVault is the typed data model for the machine_vault entity.
type MachineVault struct {
	Applied *any `json:"applied,omitempty"`
	At *string `json:"at,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Env *[]any `json:"env,omitempty"`
	Error *string `json:"error,omitempty"`
	Files *[]any `json:"files,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Kept *[]any `json:"kept,omitempty"`
	Removed *[]any `json:"removed,omitempty"`
}

// MachineVaultLoadMatch is the typed request payload for MachineVaultEntity.LoadTyped.
type MachineVaultLoadMatch struct {
	MachineId string `json:"machine_id"`
}

// MachineVaultUpdateData is the typed request payload for MachineVaultEntity.UpdateTyped.
type MachineVaultUpdateData struct {
	MachineId string `json:"machine_id"`
	Applied *any `json:"applied,omitempty"`
	At *string `json:"at,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Env *[]any `json:"env,omitempty"`
	Error *string `json:"error,omitempty"`
	Files *[]any `json:"files,omitempty"`
	Items *[]any `json:"items,omitempty"`
	Kept *[]any `json:"kept,omitempty"`
	Removed *[]any `json:"removed,omitempty"`
}

// Me is the typed data model for the me entity.
type Me struct {
	Activated *bool `json:"activated,omitempty"`
	Admin *bool `json:"admin,omitempty"`
	AdminUrl *string `json:"adminUrl,omitempty"`
	AllowedSpecs *[]any `json:"allowedSpecs,omitempty"`
	AlwaysOnAllowed *bool `json:"alwaysOnAllowed,omitempty"`
	AvatarUrl *string `json:"avatarUrl,omitempty"`
	BillingEnabled *bool `json:"billingEnabled,omitempty"`
	CsrfToken *string `json:"csrfToken,omitempty"`
	DirectSecretRefs *bool `json:"directSecretRefs,omitempty"`
	Disabled *bool `json:"disabled,omitempty"`
	DiskResize *string `json:"diskResize,omitempty"`
	Email *string `json:"email,omitempty"`
	EmailInvites *bool `json:"emailInvites,omitempty"`
	ExportOnly *bool `json:"exportOnly,omitempty"`
	FixedAutoSuspendSeconds *int `json:"fixedAutoSuspendSeconds,omitempty"`
	IdleChoicesSeconds *[]any `json:"idleChoicesSeconds,omitempty"`
	InviteRequired *bool `json:"inviteRequired,omitempty"`
	LiveResize *string `json:"liveResize,omitempty"`
	Login string `json:"login"`
	MacQueue *bool `json:"macQueue,omitempty"`
	MachineMetrics *bool `json:"machineMetrics,omitempty"`
	ManualLifecycle *bool `json:"manualLifecycle,omitempty"`
	MovePersonal *bool `json:"movePersonal,omitempty"`
	Name *string `json:"name,omitempty"`
	NetworkPolicy *bool `json:"networkPolicy,omitempty"`
	OauthPublishing *bool `json:"oauthPublishing,omitempty"`
	Org *any `json:"org,omitempty"`
	OrgId *string `json:"orgId,omitempty"`
	PaidActivation *bool `json:"paidActivation,omitempty"`
	Plans *[]any `json:"plans,omitempty"`
	ResizeRestart *bool `json:"resizeRestart,omitempty"`
	TermsVersion *string `json:"termsVersion,omitempty"`
	UserId int `json:"userId"`
	Waitlist *map[string]any `json:"waitlist,omitempty"`
	WebhooksEnabled *bool `json:"webhooksEnabled,omitempty"`
	Workspaces *[]any `json:"workspaces,omitempty"`
}

// MeLoadMatch is the typed request payload for MeEntity.LoadTyped.
type MeLoadMatch struct {
	Activated *bool `json:"activated,omitempty"`
	Admin *bool `json:"admin,omitempty"`
	AdminUrl *string `json:"adminUrl,omitempty"`
	AllowedSpecs *[]any `json:"allowedSpecs,omitempty"`
	AlwaysOnAllowed *bool `json:"alwaysOnAllowed,omitempty"`
	AvatarUrl *string `json:"avatarUrl,omitempty"`
	BillingEnabled *bool `json:"billingEnabled,omitempty"`
	CsrfToken *string `json:"csrfToken,omitempty"`
	DirectSecretRefs *bool `json:"directSecretRefs,omitempty"`
	Disabled *bool `json:"disabled,omitempty"`
	DiskResize *string `json:"diskResize,omitempty"`
	Email *string `json:"email,omitempty"`
	EmailInvites *bool `json:"emailInvites,omitempty"`
	ExportOnly *bool `json:"exportOnly,omitempty"`
	FixedAutoSuspendSeconds *int `json:"fixedAutoSuspendSeconds,omitempty"`
	IdleChoicesSeconds *[]any `json:"idleChoicesSeconds,omitempty"`
	InviteRequired *bool `json:"inviteRequired,omitempty"`
	LiveResize *string `json:"liveResize,omitempty"`
	Login *string `json:"login,omitempty"`
	MacQueue *bool `json:"macQueue,omitempty"`
	MachineMetrics *bool `json:"machineMetrics,omitempty"`
	ManualLifecycle *bool `json:"manualLifecycle,omitempty"`
	MovePersonal *bool `json:"movePersonal,omitempty"`
	Name *string `json:"name,omitempty"`
	NetworkPolicy *bool `json:"networkPolicy,omitempty"`
	OauthPublishing *bool `json:"oauthPublishing,omitempty"`
	Org *any `json:"org,omitempty"`
	OrgId *string `json:"orgId,omitempty"`
	PaidActivation *bool `json:"paidActivation,omitempty"`
	Plans *[]any `json:"plans,omitempty"`
	ResizeRestart *bool `json:"resizeRestart,omitempty"`
	TermsVersion *string `json:"termsVersion,omitempty"`
	UserId *int `json:"userId,omitempty"`
	Waitlist *map[string]any `json:"waitlist,omitempty"`
	WebhooksEnabled *bool `json:"webhooksEnabled,omitempty"`
	Workspaces *[]any `json:"workspaces,omitempty"`
}

// Member is the typed data model for the member entity.
type Member struct {
	CreatedAt string `json:"createdAt"`
	Email *string `json:"email,omitempty"`
	Id *string `json:"id,omitempty"`
	Login string `json:"login"`
	Role string `json:"role"`
	UserId int `json:"userId"`
}

// MemberListMatch is the typed request payload for MemberEntity.ListTyped.
type MemberListMatch struct {
	OrgId string `json:"org_id"`
}

// MemberUpdateData is the typed request payload for MemberEntity.UpdateTyped.
type MemberUpdateData struct {
	Id int `json:"id"`
	OrgId string `json:"org_id"`
	Role *string `json:"role,omitempty"`
}

// MemberRemoveMatch is the typed request payload for MemberEntity.RemoveTyped.
type MemberRemoveMatch struct {
	Id int `json:"id"`
	OrgId string `json:"org_id"`
}

// OomClaim is the typed data model for the oom_claim entity.
type OomClaim struct {
	AnonRssBytes int `json:"anonRssBytes"`
	At string `json:"at"`
	BootId *string `json:"bootId,omitempty"`
	Cgroup bool `json:"cgroup"`
	Pid int `json:"pid"`
	Process string `json:"process"`
	RssBytes int `json:"rssBytes"`
	Uid *int `json:"uid,omitempty"`
}

// OomClaimCreateData is the typed request payload for OomClaimEntity.CreateTyped.
type OomClaimCreateData struct {
	MachineId string `json:"machine_id"`
	BootId string `json:"bootId"`
	Cgroup bool `json:"cgroup"`
}

// Operation is the typed data model for the operation entity.
type Operation struct {
	CreatedAt string `json:"createdAt"`
	Error any `json:"error"`
	ForkInherited *bool `json:"forkInherited,omitempty"`
	ForkMade *string `json:"forkMade,omitempty"`
	Id string `json:"id"`
	Machine *any `json:"machine,omitempty"`
	MachineId string `json:"machineId"`
	Phase *string `json:"phase,omitempty"`
	ScheduledAt *string `json:"scheduledAt,omitempty"`
	State string `json:"state"`
	Trigger *string `json:"trigger,omitempty"`
	Twin *any `json:"twin,omitempty"`
	Type string `json:"type"`
	UpdatedAt string `json:"updatedAt"`
}

// OperationLoadMatch is the typed request payload for OperationEntity.LoadTyped.
type OperationLoadMatch struct {
	Id string `json:"id"`
	Wait *string `json:"wait,omitempty"`
}

// Org is the typed data model for the org entity.
type Org struct {
	AllowedSpecs *[]any `json:"allowedSpecs,omitempty"`
	Billing *map[string]any `json:"billing,omitempty"`
	CardMissingAt *string `json:"cardMissingAt,omitempty"`
	CreatedAt string `json:"createdAt"`
	DisabledAt *string `json:"disabledAt,omitempty"`
	Id string `json:"id"`
	Kind string `json:"kind"`
	Limits *map[string]any `json:"limits,omitempty"`
	Name string `json:"name"`
	Personal bool `json:"personal"`
	PurgeAt *string `json:"purgeAt,omitempty"`
	Role *string `json:"role,omitempty"`
	Tier string `json:"tier"`
	Usage *map[string]any `json:"usage,omitempty"`
}

// OrgLoadMatch is the typed request payload for OrgEntity.LoadTyped.
type OrgLoadMatch struct {
	Id string `json:"id"`
	Period *string `json:"period,omitempty"`
}

// OrgListMatch is the typed request payload for OrgEntity.ListTyped.
type OrgListMatch struct {
	AllowedSpecs *[]any `json:"allowedSpecs,omitempty"`
	Billing *map[string]any `json:"billing,omitempty"`
	CardMissingAt *string `json:"cardMissingAt,omitempty"`
	CreatedAt *string `json:"createdAt,omitempty"`
	DisabledAt *string `json:"disabledAt,omitempty"`
	Id *string `json:"id,omitempty"`
	Kind *string `json:"kind,omitempty"`
	Limits *map[string]any `json:"limits,omitempty"`
	Name *string `json:"name,omitempty"`
	Personal *bool `json:"personal,omitempty"`
	PurgeAt *string `json:"purgeAt,omitempty"`
	Role *string `json:"role,omitempty"`
	Tier *string `json:"tier,omitempty"`
	Usage *map[string]any `json:"usage,omitempty"`
}

// OrgUpdateData is the typed request payload for OrgEntity.UpdateTyped.
type OrgUpdateData struct {
	Id string `json:"id"`
	Name *string `json:"name,omitempty"`
}

// Port is the typed data model for the port entity.
type Port struct {
	Access string `json:"access"`
	Address *string `json:"address,omitempty"`
	CreatedAt string `json:"createdAt"`
	ExpiresAt *any `json:"expiresAt,omitempty"`
	Id string `json:"id"`
	MachineId string `json:"machineId"`
	Name string `json:"name"`
	Port int `json:"port"`
	Protocol *string `json:"protocol,omitempty"`
	RotateToken *bool `json:"rotateToken,omitempty"`
	Token *string `json:"token,omitempty"`
	TokenUrl *string `json:"tokenUrl,omitempty"`
	Url string `json:"url"`
}

// PortListMatch is the typed request payload for PortEntity.ListTyped.
type PortListMatch struct {
	Access *string `json:"access,omitempty"`
	Address *string `json:"address,omitempty"`
	CreatedAt *string `json:"createdAt,omitempty"`
	ExpiresAt *any `json:"expiresAt,omitempty"`
	Id *string `json:"id,omitempty"`
	MachineId *string `json:"machineId,omitempty"`
	Name *string `json:"name,omitempty"`
	Port *int `json:"port,omitempty"`
	Protocol *string `json:"protocol,omitempty"`
	RotateToken *bool `json:"rotateToken,omitempty"`
	Token *string `json:"token,omitempty"`
	TokenUrl *string `json:"tokenUrl,omitempty"`
	Url *string `json:"url,omitempty"`
}

// PortCreateData is the typed request payload for PortEntity.CreateTyped.
type PortCreateData struct {
	MachineId string `json:"machine_id"`
	Access *string `json:"access,omitempty"`
	Name *string `json:"name,omitempty"`
	Port int `json:"port"`
	Protocol *string `json:"protocol,omitempty"`
	RotateToken *bool `json:"rotateToken,omitempty"`
}

// PortRemoveMatch is the typed request payload for PortEntity.RemoveTyped.
type PortRemoveMatch struct {
	Id int `json:"id"`
	MachineId string `json:"machine_id"`
}

// Process is the typed data model for the process entity.
type Process struct {
	Command string `json:"command"`
	CpuPercent float64 `json:"cpuPercent"`
	ElapsedSeconds int `json:"elapsedSeconds"`
	MemPercent float64 `json:"memPercent"`
	Pid int `json:"pid"`
	Ppid int `json:"ppid"`
	User string `json:"user"`
}

// ProcessListMatch is the typed request payload for ProcessEntity.ListTyped.
type ProcessListMatch struct {
	MachineId string `json:"machine_id"`
	All *bool `json:"all,omitempty"`
}

// Secret is the typed data model for the secret entity.
type Secret struct {
	CreatedAt string `json:"createdAt"`
	Delivery string `json:"delivery"`
	Hosts []any `json:"hosts"`
	Id string `json:"id"`
	Name string `json:"name"`
	OrgId string `json:"orgId"`
	Size int `json:"size"`
	UpdatedAt string `json:"updatedAt"`
	Value *string `json:"value,omitempty"`
	Version int `json:"version"`
}

// SecretListMatch is the typed request payload for SecretEntity.ListTyped.
type SecretListMatch struct {
	OrgId string `json:"org_id"`
}

// SecretUpdateData is the typed request payload for SecretEntity.UpdateTyped.
type SecretUpdateData struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
	Delivery *string `json:"delivery,omitempty"`
	Hosts *[]any `json:"hosts,omitempty"`
	Value *string `json:"value,omitempty"`
}

// SecretRemoveMatch is the typed request payload for SecretEntity.RemoveTyped.
type SecretRemoveMatch struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
}

// SecretImport is the typed data model for the secret_import entity.
type SecretImport struct {
	Delivery *string `json:"delivery,omitempty"`
	Hosts *[]any `json:"hosts,omitempty"`
	Items []any `json:"items"`
	Values *map[string]any `json:"values,omitempty"`
}

// SecretImportCreateData is the typed request payload for SecretImportEntity.CreateTyped.
type SecretImportCreateData struct {
	OrgId string `json:"org_id"`
	Delivery string `json:"delivery"`
	Hosts *[]any `json:"hosts,omitempty"`
	Values map[string]any `json:"values"`
}

// Snapshot is the typed data model for the snapshot entity.
type Snapshot struct {
	CreatedAt string `json:"createdAt"`
	DataSizeBytes *int `json:"dataSizeBytes,omitempty"`
	DefaultSpec *any `json:"defaultSpec,omitempty"`
	Description *string `json:"description,omitempty"`
	Error *string `json:"error,omitempty"`
	ExclusiveBytes *int `json:"exclusiveBytes,omitempty"`
	ForFork *bool `json:"forFork,omitempty"`
	GuestUser *string `json:"guestUser,omitempty"`
	Id string `json:"id"`
	Name string `json:"name"`
	OrgId string `json:"orgId"`
	PublishedAt *string `json:"publishedAt,omitempty"`
	PublisherLogin *string `json:"publisherLogin,omitempty"`
	RootOnly *bool `json:"rootOnly,omitempty"`
	RootSizeBytes int `json:"rootSizeBytes"`
	SizeLocked *bool `json:"sizeLocked,omitempty"`
	SourceMachineId string `json:"sourceMachineId"`
	SourceSnapshotSeq int `json:"sourceSnapshotSeq"`
	Status string `json:"status"`
	Template map[string]any `json:"template"`
	Visibility *string `json:"visibility,omitempty"`
}

// SnapshotLoadMatch is the typed request payload for SnapshotEntity.LoadTyped.
type SnapshotLoadMatch struct {
	Id string `json:"id"`
}

// SnapshotListMatch is the typed request payload for SnapshotEntity.ListTyped.
type SnapshotListMatch struct {
	CreatedAt *string `json:"createdAt,omitempty"`
	DataSizeBytes *int `json:"dataSizeBytes,omitempty"`
	DefaultSpec *any `json:"defaultSpec,omitempty"`
	Description *string `json:"description,omitempty"`
	Error *string `json:"error,omitempty"`
	ExclusiveBytes *int `json:"exclusiveBytes,omitempty"`
	ForFork *bool `json:"forFork,omitempty"`
	GuestUser *string `json:"guestUser,omitempty"`
	Id *string `json:"id,omitempty"`
	Name *string `json:"name,omitempty"`
	OrgId *string `json:"orgId,omitempty"`
	PublishedAt *string `json:"publishedAt,omitempty"`
	PublisherLogin *string `json:"publisherLogin,omitempty"`
	RootOnly *bool `json:"rootOnly,omitempty"`
	RootSizeBytes *int `json:"rootSizeBytes,omitempty"`
	SizeLocked *bool `json:"sizeLocked,omitempty"`
	SourceMachineId *string `json:"sourceMachineId,omitempty"`
	SourceSnapshotSeq *int `json:"sourceSnapshotSeq,omitempty"`
	Status *string `json:"status,omitempty"`
	Template *map[string]any `json:"template,omitempty"`
	Visibility *string `json:"visibility,omitempty"`
}

// SnapshotCreateData is the typed request payload for SnapshotEntity.CreateTyped.
type SnapshotCreateData struct {
	MachineId string `json:"machine_id"`
	Description *string `json:"description,omitempty"`
	ForFork *bool `json:"forFork,omitempty"`
	Name string `json:"name"`
	RootOnly *bool `json:"rootOnly,omitempty"`
}

// SnapshotRemoveMatch is the typed request payload for SnapshotEntity.RemoveTyped.
type SnapshotRemoveMatch struct {
	Id string `json:"id"`
}

// SshToken is the typed data model for the ssh_token entity.
type SshToken struct {
	Background *bool `json:"background,omitempty"`
	BackgroundActive *bool `json:"backgroundActive,omitempty"`
	Command *string `json:"command,omitempty"`
	CreatedAt *string `json:"createdAt,omitempty"`
	ExpiresAt *string `json:"expiresAt,omitempty"`
	Host *string `json:"host,omitempty"`
	HostKeyFingerprint *string `json:"hostKeyFingerprint,omitempty"`
	Id string `json:"id"`
	MachineId *string `json:"machineId,omitempty"`
	MoshCommand *string `json:"moshCommand,omitempty"`
	Name string `json:"name"`
	NoExpiry *bool `json:"noExpiry,omitempty"`
	Port *int `json:"port,omitempty"`
	RevokedAt *string `json:"revokedAt,omitempty"`
	Token *string `json:"token,omitempty"`
	TtlSeconds *int `json:"ttlSeconds,omitempty"`
}

// SshTokenListMatch is the typed request payload for SshTokenEntity.ListTyped.
type SshTokenListMatch struct {
	MachineId string `json:"machine_id"`
}

// SshTokenCreateData is the typed request payload for SshTokenEntity.CreateTyped.
type SshTokenCreateData struct {
	MachineId string `json:"machine_id"`
	Background *bool `json:"background,omitempty"`
	Name *string `json:"name,omitempty"`
	NoExpiry *bool `json:"noExpiry,omitempty"`
	TtlSeconds *int `json:"ttlSeconds,omitempty"`
}

// SshTokenRemoveMatch is the typed request payload for SshTokenEntity.RemoveTyped.
type SshTokenRemoveMatch struct {
	Id string `json:"id"`
	MachineId string `json:"machine_id"`
}

// Template is the typed data model for the template entity.
type Template struct {
	Arch string `json:"arch"`
	Capabilities *[]any `json:"capabilities,omitempty"`
	Creatable *bool `json:"creatable,omitempty"`
	Default *bool `json:"default,omitempty"`
	DefaultSpec map[string]any `json:"defaultSpec"`
	Description *string `json:"description,omitempty"`
	Digest string `json:"digest"`
	Gpu *bool `json:"gpu,omitempty"`
	GpuMode *string `json:"gpuMode,omitempty"`
	GpuTypes *[]any `json:"gpuTypes,omitempty"`
	Hidden *bool `json:"hidden,omitempty"`
	Id string `json:"id"`
	Kernel *string `json:"kernel,omitempty"`
	Latest *bool `json:"latest,omitempty"`
	MinimumLease *any `json:"minimumLease,omitempty"`
	Os *string `json:"os,omitempty"`
	OwnSize *bool `json:"ownSize,omitempty"`
	Pool *string `json:"pool,omitempty"`
	Preboot *bool `json:"preboot,omitempty"`
	PrebootSpecs *[]any `json:"prebootSpecs,omitempty"`
	Restricted *bool `json:"restricted,omitempty"`
	Runtime *map[string]any `json:"runtime,omitempty"`
	Sizes *[]any `json:"sizes,omitempty"`
	Staged *bool `json:"staged,omitempty"`
	Version string `json:"version"`
}

// TemplateListMatch is the typed request payload for TemplateEntity.ListTyped.
type TemplateListMatch struct {
	OrgId *string `json:"org_id,omitempty"`
}

// UploadUrl is the typed data model for the upload_url entity.
type UploadUrl struct {
	ExpiresAt string `json:"expiresAt"`
	ExpiresInSeconds *int `json:"expiresInSeconds,omitempty"`
	MaxBytes int `json:"maxBytes"`
	Method string `json:"method"`
	Mode *string `json:"mode,omitempty"`
	Parents *bool `json:"parents,omitempty"`
	Path string `json:"path"`
	Url string `json:"url"`
}

// UploadUrlCreateData is the typed request payload for UploadUrlEntity.CreateTyped.
type UploadUrlCreateData struct {
	MachineId string `json:"machine_id"`
	ExpiresInSeconds *int `json:"expiresInSeconds,omitempty"`
	Mode *string `json:"mode,omitempty"`
	Parents *bool `json:"parents,omitempty"`
	Path string `json:"path"`
}

// Usage is the typed data model for the usage entity.
type Usage struct {
	AllocatedDiskGiB *int `json:"allocatedDiskGiB,omitempty"`
	ComputedAt any `json:"computedAt"`
	Cost *any `json:"cost,omitempty"`
	ExclusiveBytes int `json:"exclusiveBytes"`
	Images int `json:"images"`
	Limits map[string]any `json:"limits"`
	LogicalBytes int `json:"logicalBytes"`
	Machines int `json:"machines"`
	Org *any `json:"org,omitempty"`
	Snapshots int `json:"snapshots"`
	Storage *any `json:"storage,omitempty"`
	StoredBytes int `json:"storedBytes"`
}

// UsageLoadMatch is the typed request payload for UsageEntity.LoadTyped.
type UsageLoadMatch struct {
	Org *string `json:"org,omitempty"`
}

// UsageMachine is the typed data model for the usage_machine entity.
type UsageMachine struct {
	ComputeUSD float64 `json:"computeUSD"`
	DeletedAt *string `json:"deletedAt,omitempty"`
	DiskGiBSeconds int `json:"diskGiBSeconds"`
	DiskUSD float64 `json:"diskUSD"`
	EgressBytes int `json:"egressBytes"`
	EgressUSD float64 `json:"egressUSD"`
	Free bool `json:"free"`
	GpuSeconds *int `json:"gpuSeconds,omitempty"`
	GpuType *string `json:"gpuType,omitempty"`
	GpuUSD *float64 `json:"gpuUSD,omitempty"`
	Gpus *int `json:"gpus,omitempty"`
	Id string `json:"id"`
	MemGiBSeconds float64 `json:"memGiBSeconds"`
	Metadata map[string]any `json:"metadata"`
	Name any `json:"name"`
	RunningSeconds int `json:"runningSeconds"`
	VcpuSeconds int `json:"vcpuSeconds"`
}

// UsageMachineListMatch is the typed request payload for UsageMachineEntity.ListTyped.
type UsageMachineListMatch struct {
	From *string `json:"from,omitempty"`
	Limit *int `json:"limit,omitempty"`
	Metadata *[]any `json:"metadata,omitempty"`
	Offset *int `json:"offset,omitempty"`
	Order *string `json:"order,omitempty"`
	Org *string `json:"org,omitempty"`
	Q *string `json:"q,omitempty"`
	Sort *string `json:"sort,omitempty"`
	To *string `json:"to,omitempty"`
}

// Webhook is the typed data model for the webhook entity.
type Webhook struct {
	CreatedAt string `json:"createdAt"`
	Description string `json:"description"`
	DisabledReason *string `json:"disabledReason,omitempty"`
	Enabled bool `json:"enabled"`
	Events []any `json:"events"`
	FailingSince *string `json:"failingSince,omitempty"`
	Id string `json:"id"`
	OrgId string `json:"orgId"`
	Secret *string `json:"secret,omitempty"`
	UpdatedAt string `json:"updatedAt"`
	Url string `json:"url"`
}

// WebhookLoadMatch is the typed request payload for WebhookEntity.LoadTyped.
type WebhookLoadMatch struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
}

// WebhookListMatch is the typed request payload for WebhookEntity.ListTyped.
type WebhookListMatch struct {
	OrgId string `json:"org_id"`
}

// WebhookCreateData is the typed request payload for WebhookEntity.CreateTyped.
type WebhookCreateData struct {
	OrgId string `json:"org_id"`
	Description *string `json:"description,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Events []any `json:"events"`
	Url string `json:"url"`
}

// WebhookUpdateData is the typed request payload for WebhookEntity.UpdateTyped.
type WebhookUpdateData struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
	Description *string `json:"description,omitempty"`
	Enabled *bool `json:"enabled,omitempty"`
	Events *[]any `json:"events,omitempty"`
	Url *string `json:"url,omitempty"`
}

// WebhookRemoveMatch is the typed request payload for WebhookEntity.RemoveTyped.
type WebhookRemoveMatch struct {
	Id string `json:"id"`
	OrgId string `json:"org_id"`
}

// asMap turns a typed request/data struct into the map[string]any the
// runtime op pipeline consumes, honouring the json tags above.
func asMap(v any) map[string]any {
	out := map[string]any{}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}

// entityData unwraps an entity to its data map.
//
// Operations resolve to the ENTITY, not the raw data, and an
// entity's fields are UNEXPORTED — marshalling one directly yields `{}`, so
// every typed accessor would silently hand back a zero-valued struct. The
// typed boundary therefore takes the data hop first.
func entityData(v any) any {
	if ent, ok := v.(core.Entity); ok {
		return ent.Data()
	}
	return v
}

// typedFrom decodes a runtime value (an entity, or the map[string]any the op
// pipeline produced) into a typed model T via a JSON round-trip. On any error
// it returns the zero value of T; the op's own (value, error) tuple carries
// the real error.
func typedFrom[T any](v any) T {
	var out T
	v = entityData(v)
	if v == nil {
		return out
	}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}

// typedSliceFrom decodes a runtime list value into a typed slice []T via a
// JSON round-trip, for list ops. `list` resolves to a slice of ENTITY
// instances, so each element takes the data hop.
func typedSliceFrom[T any](v any) []T {
	var out []T
	if v == nil {
		return out
	}
	if list, ok := v.([]any); ok {
		unwrapped := make([]any, 0, len(list))
		for _, item := range list {
			unwrapped = append(unwrapped, entityData(item))
		}
		v = unwrapped
	}
	b, err := json.Marshal(v)
	if err != nil {
		return out
	}
	_ = json.Unmarshal(b, &out)
	return out
}
