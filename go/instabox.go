// Package voxgiginstaboxsdk: Unofficial generated Go SDK for the InstaBox public API. Not affiliated with or endorsed by the upstream API provider.
package voxgiginstaboxsdk

import (
	"github.com/voxgig-sdk/instabox-sdk/go/core"
	"github.com/voxgig-sdk/instabox-sdk/go/entity"
	"github.com/voxgig-sdk/instabox-sdk/go/feature"
	_ "github.com/voxgig-sdk/instabox-sdk/go/utility"
)

// Type aliases preserve external API.
type InstaboxSDK = core.InstaboxSDK
type Context = core.Context
type Utility = core.Utility
type Feature = core.Feature
type Entity = core.Entity
type InstaboxEntityBase = core.InstaboxEntityBase

// Deprecated: use InstaboxEntityBase.
type InstaboxEntity = core.InstaboxEntityBase

type StreamItem = core.StreamItem
type FetcherFunc = core.FetcherFunc
type Spec = core.Spec
type Result = core.Result
type Response = core.Response
type Operation = core.Operation
type Control = core.Control
type InstaboxError = core.InstaboxError
type BinarySource = core.BinarySource
type ParamDef = core.ParamDef

// BaseFeature from feature package.
type BaseFeature = feature.BaseFeature

func init() {
	core.NewBaseFeatureFunc = func() core.Feature {
		return feature.NewBaseFeature()
	}
	core.NewDebugFeatureFunc = func() core.Feature {
		return feature.NewDebugFeature()
	}
	core.NewIdempotencyFeatureFunc = func() core.Feature {
		return feature.NewIdempotencyFeature()
	}
	core.NewMetricsFeatureFunc = func() core.Feature {
		return feature.NewMetricsFeature()
	}
	core.NewPagingFeatureFunc = func() core.Feature {
		return feature.NewPagingFeature()
	}
	core.NewRatelimitFeatureFunc = func() core.Feature {
		return feature.NewRatelimitFeature()
	}
	core.NewRetryFeatureFunc = func() core.Feature {
		return feature.NewRetryFeature()
	}
	core.NewSecretsFeatureFunc = func() core.Feature {
		return feature.NewSecretsFeature()
	}
	core.NewTestFeatureFunc = func() core.Feature {
		return feature.NewTestFeature()
	}
	core.NewTimeoutFeatureFunc = func() core.Feature {
		return feature.NewTimeoutFeature()
	}
	core.NewActivityLeaseEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewActivityLeaseEntity(client, entopts)
	}
	core.NewAppEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewAppEntity(client, entopts)
	}
	core.NewAppTemplateEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewAppTemplateEntity(client, entopts)
	}
	core.NewDeliveryEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewDeliveryEntity(client, entopts)
	}
	core.NewExecHistoryEntryEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewExecHistoryEntryEntity(client, entopts)
	}
	core.NewExportEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewExportEntity(client, entopts)
	}
	core.NewExportSourceEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewExportSourceEntity(client, entopts)
	}
	core.NewFeedbackReportEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewFeedbackReportEntity(client, entopts)
	}
	core.NewFileEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewFileEntity(client, entopts)
	}
	core.NewGithubJobEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewGithubJobEntity(client, entopts)
	}
	core.NewGithubJobStatEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewGithubJobStatEntity(client, entopts)
	}
	core.NewGpuQueueEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewGpuQueueEntity(client, entopts)
	}
	core.NewIdentityEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewIdentityEntity(client, entopts)
	}
	core.NewInviteEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewInviteEntity(client, entopts)
	}
	core.NewInviteCodeEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewInviteCodeEntity(client, entopts)
	}
	core.NewMacQueueEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMacQueueEntity(client, entopts)
	}
	core.NewMachineEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMachineEntity(client, entopts)
	}
	core.NewMachineIdentityEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMachineIdentityEntity(client, entopts)
	}
	core.NewMachineLogEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMachineLogEntity(client, entopts)
	}
	core.NewMachineMetricEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMachineMetricEntity(client, entopts)
	}
	core.NewMachineSecretEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMachineSecretEntity(client, entopts)
	}
	core.NewMachineVaultEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMachineVaultEntity(client, entopts)
	}
	core.NewMeEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMeEntity(client, entopts)
	}
	core.NewMemberEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewMemberEntity(client, entopts)
	}
	core.NewOomClaimEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewOomClaimEntity(client, entopts)
	}
	core.NewOperationEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewOperationEntity(client, entopts)
	}
	core.NewOrgEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewOrgEntity(client, entopts)
	}
	core.NewPortEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewPortEntity(client, entopts)
	}
	core.NewProcessEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewProcessEntity(client, entopts)
	}
	core.NewSecretEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewSecretEntity(client, entopts)
	}
	core.NewSecretImportEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewSecretImportEntity(client, entopts)
	}
	core.NewSnapshotEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewSnapshotEntity(client, entopts)
	}
	core.NewSshTokenEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewSshTokenEntity(client, entopts)
	}
	core.NewTemplateEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewTemplateEntity(client, entopts)
	}
	core.NewUploadUrlEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewUploadUrlEntity(client, entopts)
	}
	core.NewUsageEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewUsageEntity(client, entopts)
	}
	core.NewUsageMachineEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewUsageMachineEntity(client, entopts)
	}
	core.NewWebhookEntityFunc = func(client *core.InstaboxSDK, entopts map[string]any) core.InstaboxEntityBase {
		return entity.NewWebhookEntity(client, entopts)
	}
}

// Constructor re-exports.
var NewInstaboxSDK = core.NewInstaboxSDK
var TestSDK = core.TestSDK
var NewContext = core.NewContext
var NewSpec = core.NewSpec
var NewResult = core.NewResult
var NewResponse = core.NewResponse
var NewOperation = core.NewOperation
var MakeConfig = core.MakeConfig
var SharedConfig = core.SharedConfig

// Builds the file sources a binary field or a raw body takes.
var Binary = core.BinaryMaker{}

// No-arg convenience constructors. Go has no default-argument syntax,
// so these aliases let callers write `sdk.New()` / `sdk.Test()`
// instead of `sdk.NewInstaboxSDK(nil)` / `sdk.TestSDK(nil, nil)`
// for the common no-options case.
func New() (*InstaboxSDK, error) { return NewInstaboxSDK(nil) }
func Test() *InstaboxSDK          { return TestSDK(nil, nil) }
var NewBaseFeature = feature.NewBaseFeature
var NewDebugFeature = feature.NewDebugFeature
var NewIdempotencyFeature = feature.NewIdempotencyFeature
var NewMetricsFeature = feature.NewMetricsFeature
var NewPagingFeature = feature.NewPagingFeature
var NewRatelimitFeature = feature.NewRatelimitFeature
var NewRetryFeature = feature.NewRetryFeature
var NewSecretsFeature = feature.NewSecretsFeature
var NewTestFeature = feature.NewTestFeature
var NewTimeoutFeature = feature.NewTimeoutFeature
