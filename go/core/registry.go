package core

var UtilityRegistrar func(u *Utility)

var NewBaseFeatureFunc func() Feature

var NewDebugFeatureFunc func() Feature

var NewIdempotencyFeatureFunc func() Feature

var NewMetricsFeatureFunc func() Feature

var NewPagingFeatureFunc func() Feature

var NewRatelimitFeatureFunc func() Feature

var NewRetryFeatureFunc func() Feature

var NewSecretsFeatureFunc func() Feature

var NewTestFeatureFunc func() Feature

var NewTimeoutFeatureFunc func() Feature

var NewActivityLeaseEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewAppEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewAppTemplateEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewDeliveryEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewExecHistoryEntryEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewExportEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewExportSourceEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewFeedbackReportEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewFileEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewGithubJobEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewGithubJobStatEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewGpuQueueEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewIdentityEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewInviteEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewInviteCodeEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMacQueueEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMachineEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMachineIdentityEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMachineLogEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMachineMetricEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMachineSecretEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMachineVaultEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMeEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewMemberEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewOomClaimEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewOperationEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewOrgEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewPortEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewProcessEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewSecretEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewSecretImportEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewSnapshotEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewSshTokenEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewTemplateEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewUploadUrlEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewUsageEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewUsageMachineEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

var NewWebhookEntityFunc func(client *InstaboxSDK, entopts map[string]any) InstaboxEntityBase

