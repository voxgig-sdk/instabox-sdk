<?php
declare(strict_types=1);

// Typed models for the Instabox SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
// @voxgig/apidef VALID_CANON). Do not edit by hand.
//
// These are documentation-grade value objects (PHP 8 typed properties),
// registered on the composer classmap autoload. The SDK boundary exchanges
// assoc-arrays; these classes name the shapes for tooling and typed callers.

/** ActivityLease entity data model. */
class ActivityLease
{
    public string $expiresAt;
    public string $id;
    public string $machineId;
    public ?int $ttlSeconds = null;
}

/** Request payload for ActivityLease#update. */
class ActivityLeaseUpdateData
{
    public string $id;
    public string $machine_id;
    public ?int $ttlSeconds = null;
}

/** Request payload for ActivityLease#remove. */
class ActivityLeaseRemoveMatch
{
    public string $id;
    public string $machine_id;
}

/** App entity data model. */
class App
{
}

/** Request payload for App#load. */
class AppLoadMatch
{
    public string $machine_id;
}

/** AppTemplate entity data model. */
class AppTemplate
{
    public ?string $authorGithub = null;
    public ?array $authors = null;
    public ?string $availableGpu = null;
    public ?array $extras = null;
    public array $gpus;
    public string $id;
    public ?int $installCount = null;
    public ?string $installScope = null;
    public ?string $kind = null;
    public ?string $recipeUrl = null;
    public string $title;
}

/** Request payload for AppTemplate#list. */
class AppTemplateListMatch
{
    public ?string $available_for = null;
    public ?string $org = null;
}

/** Delivery entity data model. */
class Delivery
{
    public array $attemptLog;
    public int $attempts;
    public string $createdAt;
    public string $eventId;
    public string $eventType;
    public string $id;
    public ?string $lastAttemptAt = null;
    public ?string $lastError = null;
    public ?int $lastStatus = null;
    public ?string $nextAttemptAt = null;
    public array $payload;
    public bool $retryable;
    public string $state;
}

/** Request payload for Delivery#list. */
class DeliveryListMatch
{
    public string $org_id;
    public string $webhook_id;
    public ?string $cursor = null;
    public ?int $limit = null;
}

/** Request payload for Delivery#update. */
class DeliveryUpdateData
{
    public string $id;
    public string $org_id;
    public string $webhook_id;
    public ?array $attemptLog = null;
    public ?int $attempts = null;
    public ?string $createdAt = null;
    public ?string $eventId = null;
    public ?string $eventType = null;
    public ?string $lastAttemptAt = null;
    public ?string $lastError = null;
    public ?int $lastStatus = null;
    public ?string $nextAttemptAt = null;
    public ?array $payload = null;
    public ?bool $retryable = null;
    public ?string $state = null;
}

/** ExecHistoryEntry entity data model. */
class ExecHistoryEntry
{
    public string $command;
    public ?string $cwd = null;
    public int $durationMs;
    public string $endedAt;
    public int $exitCode;
    public string $id;
    public string $machineId;
    public bool $outputTruncated;
    public ?string $signal = null;
    public string $startedAt;
    public string $status;
    public ?string $stderr = null;
    public int $stderrBytes;
    public ?string $stdout = null;
    public int $stdoutBytes;
    public bool $streamed;
    public bool $timedOut;
    public bool $truncated;
    public int $userId;
}

/** Request payload for ExecHistoryEntry#load. */
class ExecHistoryEntryLoadMatch
{
    public string $id;
    public string $machine_id;
}

/** Request payload for ExecHistoryEntry#list. */
class ExecHistoryEntryListMatch
{
    public string $machine_id;
    public ?string $cursor = null;
    public ?int $limit = null;
}

/** Export entity data model. */
class Export
{
    public int $bytes;
    public string $createdAt;
    public ?string $error = null;
    public ?string $expiresAt = null;
    public string $fileName;
    public string $id;
    public ?string $machineId = null;
    public string $name;
    public string $orgId;
    public ?string $readyAt = null;
    public ?int $requestedBy = null;
    public ?string $savedAt = null;
    public ?string $sha256 = null;
    public ?string $snapshotId = null;
    public string $status;
}

/** Request payload for Export#load. */
class ExportLoadMatch
{
    public string $id;
}

/** Request payload for Export#create. */
class ExportCreateData
{
    public string $org_id;
    public ?string $machineId = null;
    public ?string $snapshotId = null;
}

/** ExportSource entity data model. */
class ExportSource
{
    public int $dataSizeBytes;
    public ?array $export = null;
    public ?bool $exportable = null;
    public string $id;
    public string $kind;
    public string $name;
}

/** Request payload for ExportSource#list. */
class ExportSourceListMatch
{
    public string $org_id;
}

/** FeedbackReport entity data model. */
class FeedbackReport
{
    public ?string $area = null;
    public ?string $client_version = null;
    public ?string $command = null;
    public ?string $component = null;
    public ?string $detail = null;
    public ?string $doc_ref = null;
    public ?string $error = null;
    public ?string $expected = null;
    public string $id;
    public ?string $os = null;
    public ?string $sandbox = null;
    public ?string $severity = null;
    public string $status;
    public ?array $ticket = null;
    public ?string $title = null;
    public ?string $type = null;
    public ?string $workaround = null;
}

/** Request payload for FeedbackReport#create. */
class FeedbackReportCreateData
{
    public ?string $area = null;
    public ?string $client_version = null;
    public ?string $command = null;
    public string $component;
    public string $detail;
    public ?string $doc_ref = null;
    public ?string $error = null;
    public ?string $expected = null;
    public ?string $os = null;
    public ?string $sandbox = null;
    public ?string $severity = null;
    public string $title;
    public string $type;
    public ?string $workaround = null;
}

/** File entity data model. */
class File
{
    public ?bool $binary = null;
    public ?string $content = null;
    public ?bool $created = null;
    public ?array $entries = null;
    public ?string $modTime = null;
    public string $mode;
    public ?string $name = null;
    public ?string $path = null;
    public ?string $sha256 = null;
    public int $size;
    public ?string $target = null;
    public ?bool $truncated = null;
    public ?string $type = null;
}

/** Request payload for File#load. */
class FileLoadMatch
{
    public string $machine_id;
    public ?string $path = null;
}

/** Request payload for File#list. */
class FileListMatch
{
    public string $machine_id;
    public ?string $path = null;
}

/** Request payload for File#update. */
class FileUpdateData
{
    public string $machine_id;
    public ?string $mode = null;
    public ?bool $parent = null;
    public string $path;
    public ?string $token = null;
    public ?bool $binary = null;
    public ?string $content = null;
    public ?bool $created = null;
    public ?array $entries = null;
    public ?string $modTime = null;
    public ?string $name = null;
    public ?string $sha256 = null;
    public ?int $size = null;
    public ?string $target = null;
    public ?bool $truncated = null;
    public ?string $type = null;
}

/** GithubJob entity data model. */
class GithubJob
{
    public ?string $actor = null;
    public ?string $branch = null;
    public ?string $commit = null;
    public ?string $completedAt = null;
    public ?string $completionSource = null;
    public ?string $conclusion = null;
    public string $createdAt;
    public int $id;
    public ?string $job = null;
    public array $labels;
    public ?string $machineId = null;
    public ?string $ranOn = null;
    public ?string $readyAt = null;
    public ?string $reason = null;
    public string $repo;
    public ?string $size = null;
    public ?string $snapshot = null;
    public ?string $startedAt = null;
    public string $state;
    public ?string $wait = null;
    public ?string $workflow = null;
}

/** Request payload for GithubJob#load. */
class GithubJobLoadMatch
{
    public int $id;
    public string $org_id;
}

/** Request payload for GithubJob#list. */
class GithubJobListMatch
{
    public string $org_id;
    public ?string $from = null;
    public ?int $limit = null;
    public ?int $offset = null;
    public ?string $state = null;
    public ?string $to = null;
}

/** GithubJobStat entity data model. */
class GithubJobStat
{
    public ?array $buckets = null;
    public array $bySize;
    public int $days;
    public int $jobs;
    public int $passed;
    public array $perDay;
    public int $ran;
    public ?array $run = null;
    public ?int $step = null;
    public ?array $wait = null;
}

/** Request payload for GithubJobStat#load. */
class GithubJobStatLoadMatch
{
    public string $org_id;
    public ?string $from = null;
    public ?int $step = null;
    public ?string $to = null;
    public ?string $tz = null;
}

/** GpuQueue entity data model. */
class GpuQueue
{
    public ?bool $cancelling = null;
    public string $enqueuedAt;
    public string $expiresAt;
    public string $gpuType;
    public int $gpus;
    public string $id;
    public string $kind;
    public string $machineId;
    public ?string $machineName = null;
    public string $orgId;
    public ?int $position = null;
    public ?string $reason = null;
    public ?string $resolvedAt = null;
    public string $state;
}

/** Request payload for GpuQueue#list. */
class GpuQueueListMatch
{
    public ?string $cursor = null;
    public ?int $limit = null;
    public ?string $org_id = null;
    public ?string $state = null;
}

/** Request payload for GpuQueue#remove. */
class GpuQueueRemoveMatch
{
    public string $id;
}

/** Identity entity data model. */
class Identity
{
    public string $audience;
    public array $claimMetadata;
    public string $createdAt;
    public string $header;
    public array $hosts;
    public string $id;
    public string $name;
    public string $orgId;
    public string $updatedAt;
    public int $version;
}

/** Request payload for Identity#list. */
class IdentityListMatch
{
    public string $org_id;
}

/** Request payload for Identity#update. */
class IdentityUpdateData
{
    public string $id;
    public string $org_id;
    public ?string $audience = null;
    public ?array $claimMetadata = null;
    public ?string $header = null;
    public ?array $hosts = null;
}

/** Request payload for Identity#remove. */
class IdentityRemoveMatch
{
    public string $id;
    public string $org_id;
}

/** Invite entity data model. */
class Invite
{
    public string $createdAt;
    public int $createdBy;
    public ?string $email = null;
    public string $expiresAt;
    public string $id;
    public string $orgId;
    public ?string $redeemedAt = null;
    public ?int $redeemedBy = null;
    public ?string $revokedAt = null;
    public string $role;
}

/** Request payload for Invite#list. */
class InviteListMatch
{
    public string $org_id;
}

/** Request payload for Invite#create. */
class InviteCreateData
{
    public string $org_id;
    public string $email;
    public ?string $role = null;
}

/** Request payload for Invite#remove. */
class InviteRemoveMatch
{
    public string $id;
    public string $org_id;
}

/** InviteCode entity data model. */
class InviteCode
{
    public string $code;
    public string $createdAt;
    public int $maxUses;
    public array $redeemers;
    public string $state;
    public int $useCount;
}

/** Request payload for InviteCode#load. */
class InviteCodeLoadMatch
{
    public string $org_id;
}

/** Request payload for InviteCode#update. */
class InviteCodeUpdateData
{
    public string $org_id;
    public ?string $code = null;
    public ?string $createdAt = null;
    public ?int $maxUses = null;
    public ?array $redeemers = null;
    public ?string $state = null;
    public ?int $useCount = null;
}

/** MacQueue entity data model. */
class MacQueue
{
    public ?string $id = null;
}

/** Request payload for MacQueue#remove. */
class MacQueueRemoveMatch
{
    public string $id;
}

/** Machine entity data model. */
class Machine
{
    public ?array $abuseLock = null;
    public ?bool $acceptMinimumLease = null;
    public ?array $appServices = null;
    public ?string $appTemplateId = null;
    public ?string $apply = null;
    public mixed $archiveAt = null;
    public ?int $archiveSeconds = null;
    public mixed $autoSuspendAfterSeconds;
    public ?string $autoSuspendedAt = null;
    public ?bool $cancelScheduled = null;
    public ?array $ciJob = null;
    public ?string $cooldownReason = null;
    public mixed $cooldownUntil;
    public string $createdAt;
    public ?array $createdByApp = null;
    public ?int $deleteAfterSeconds = null;
    public mixed $deleteAt = null;
    public string $desiredState;
    public ?array $directSecrets = null;
    public ?bool $earlyAllowanceEnded = null;
    public ?array $env = null;
    public ?array $envNames = null;
    public ?array $envSecrets = null;
    public mixed $error = null;
    public ?bool $failFast = null;
    public ?bool $forkInherited = null;
    public ?string $forkMade = null;
    public ?bool $free = null;
    public ?string $gpu = null;
    public ?int $gpuRuntimeExpiredMinutes = null;
    public string $guestUser;
    public string $id;
    public ?array $identities = null;
    public mixed $image = null;
    public ?string $imageId = null;
    public ?array $lastError = null;
    public ?array $lastOom = null;
    public mixed $lease = null;
    public mixed $machine = null;
    public ?string $machineId = null;
    public int $maxRunMinutes;
    public ?int $memMiB = null;
    public array $metadata;
    public ?string $model = null;
    public string $name;
    public ?array $networkPolicy = null;
    public ?int $oomKills = null;
    public mixed $operationId;
    public string $orgId;
    public ?int $persistentDiskGiB = null;
    public ?string $phase = null;
    public ?string $pool = null;
    public ?array $queue = null;
    public ?string $readyAt = null;
    public int $revision;
    public ?int $rootDiskGiB = null;
    public mixed $runStartedAt;
    public array $runtime;
    public ?string $scheduledAt = null;
    public mixed $secrets = null;
    public ?array $snapshot = null;
    public ?string $snapshotId = null;
    public array $spec;
    public string $state;
    public array $storage;
    public ?bool $suspendable = null;
    public array $template;
    public ?string $templateId = null;
    public ?string $templateVersion = null;
    public ?string $trigger = null;
    public mixed $twin = null;
    public ?string $type = null;
    public string $updatedAt;
    public bool $vault;
    public ?int $vcpus = null;
}

/** Request payload for Machine#load. */
class MachineLoadMatch
{
    public string $id;
}

/** Request payload for Machine#list. */
class MachineListMatch
{
    public ?string $cursor = null;
    public ?int $limit = null;
    public ?array $metadata = null;
}

/** Request payload for Machine#create. */
class MachineCreateData
{
    public ?bool $acceptMinimumLease = null;
    public ?array $appServices = null;
    public ?string $appTemplateId = null;
    public ?int $archiveSeconds = null;
    public mixed $autoSuspendAfterSeconds = null;
    public ?int $deleteAfterSeconds = null;
    public ?string $desiredState = null;
    public ?array $directSecrets = null;
    public ?array $env = null;
    public ?array $envSecrets = null;
    public ?bool $failFast = null;
    public ?string $gpu = null;
    public ?array $identities = null;
    public ?string $imageId = null;
    public ?int $maxRunMinutes = null;
    public ?int $memMiB = null;
    public ?array $metadata = null;
    public ?string $model = null;
    public ?string $name = null;
    public ?array $networkPolicy = null;
    public ?int $persistentDiskGiB = null;
    public ?string $pool = null;
    public ?array $queue = null;
    public ?int $rootDiskGiB = null;
    public mixed $secrets = null;
    public ?string $snapshotId = null;
    public ?string $templateId = null;
    public ?string $templateVersion = null;
    public ?bool $vault = null;
    public ?int $vcpus = null;
}

/** Request payload for Machine#update. */
class MachineUpdateData
{
    public string $id;
    public ?string $apply = null;
    public mixed $autoSuspendAfterSeconds = null;
    public ?bool $cancelScheduled = null;
    public ?int $maxRunMinutes = null;
    public ?int $memMiB = null;
    public ?array $metadata = null;
    public ?string $name = null;
    public ?array $networkPolicy = null;
    public ?int $persistentDiskGiB = null;
    public ?int $rootDiskGiB = null;
    public ?bool $vault = null;
    public ?int $vcpus = null;
}

/** Request payload for Machine#remove. */
class MachineRemoveMatch
{
    public string $id;
    public ?bool $now = null;
}

/** MachineIdentity entity data model. */
class MachineIdentity
{
    public array $identities;
    public array $items;
    public string $state;
}

/** Request payload for MachineIdentity#load. */
class MachineIdentityLoadMatch
{
    public string $machine_id;
}

/** Request payload for MachineIdentity#update. */
class MachineIdentityUpdateData
{
    public string $machine_id;
    public ?array $identities = null;
}

/** MachineLog entity data model. */
class MachineLog
{
    public string $console;
    public ?bool $consoleReset = null;
    public ?bool $consoleTruncated = null;
    public ?string $consoleUnavailable = null;
    public int $cursor;
    public string $machineId;
    public array $operations;
    public string $state;
}

/** Request payload for MachineLog#load. */
class MachineLogLoadMatch
{
    public string $machine_id;
    public ?int $after = null;
    public ?int $tail = null;
}

/** MachineMetric entity data model. */
class MachineMetric
{
    public int $cpuCount;
    public float $cpuUsedPct;
    public ?float $diskReadBytesPerSec = null;
    public int $diskTotal;
    public ?int $diskUsed = null;
    public ?float $diskWriteBytesPerSec = null;
    public ?int $gpuCount = null;
    public ?int $gpuMemTotal = null;
    public ?int $gpuMemUsed = null;
    public ?float $gpuUsedPct = null;
    public int $memTotal;
    public int $memUsed;
    public ?float $netInBytesPerSec = null;
    public ?float $netOutBytesPerSec = null;
    public string $timestamp;
}

/** Request payload for MachineMetric#list. */
class MachineMetricListMatch
{
    public string $machine_id;
    public ?string $since = null;
}

/** MachineSecret entity data model. */
class MachineSecret
{
    public array $directSecrets;
    public array $envSecrets;
    public ?array $guest = null;
    public array $items;
    public ?array $proxy = null;
    public mixed $secrets;
    public ?array $usage = null;
    public int $version;
}

/** Request payload for MachineSecret#load. */
class MachineSecretLoadMatch
{
    public string $machine_id;
}

/** Request payload for MachineSecret#create. */
class MachineSecretCreateData
{
    public string $machine_id;
    public array $directSecrets;
    public array $envSecrets;
    public ?array $guest = null;
    public array $items;
    public ?array $proxy = null;
    public mixed $secrets;
    public ?array $usage = null;
    public int $version;
}

/** Request payload for MachineSecret#update. */
class MachineSecretUpdateData
{
    public string $machine_id;
    public ?array $directSecrets = null;
    public ?array $envSecrets = null;
    public mixed $secrets = null;
}

/** MachineVault entity data model. */
class MachineVault
{
    public mixed $applied = null;
    public ?string $at = null;
    public ?bool $enabled = null;
    public ?array $env = null;
    public ?string $error = null;
    public ?array $files = null;
    public ?array $items = null;
    public ?array $kept = null;
    public ?array $removed = null;
}

/** Request payload for MachineVault#load. */
class MachineVaultLoadMatch
{
    public string $machine_id;
}

/** Request payload for MachineVault#update. */
class MachineVaultUpdateData
{
    public string $machine_id;
    public mixed $applied = null;
    public ?string $at = null;
    public ?bool $enabled = null;
    public ?array $env = null;
    public ?string $error = null;
    public ?array $files = null;
    public ?array $items = null;
    public ?array $kept = null;
    public ?array $removed = null;
}

/** Me entity data model. */
class Me
{
    public ?bool $activated = null;
    public ?bool $admin = null;
    public ?string $adminUrl = null;
    public ?array $allowedSpecs = null;
    public ?bool $alwaysOnAllowed = null;
    public ?string $avatarUrl = null;
    public ?bool $billingEnabled = null;
    public ?string $csrfToken = null;
    public ?bool $directSecretRefs = null;
    public ?bool $disabled = null;
    public ?string $diskResize = null;
    public ?string $email = null;
    public ?bool $emailInvites = null;
    public ?bool $exportOnly = null;
    public ?int $fixedAutoSuspendSeconds = null;
    public ?array $idleChoicesSeconds = null;
    public ?bool $inviteRequired = null;
    public ?string $liveResize = null;
    public string $login;
    public ?bool $macQueue = null;
    public ?bool $machineMetrics = null;
    public ?bool $manualLifecycle = null;
    public ?bool $movePersonal = null;
    public ?string $name = null;
    public ?bool $networkPolicy = null;
    public ?bool $oauthPublishing = null;
    public mixed $org = null;
    public ?string $orgId = null;
    public ?bool $paidActivation = null;
    public ?array $plans = null;
    public ?bool $resizeRestart = null;
    public ?string $termsVersion = null;
    public int $userId;
    public ?array $waitlist = null;
    public ?bool $webhooksEnabled = null;
    public ?array $workspaces = null;
}

/** Request payload for Me#load. */
class MeLoadMatch
{
    public ?bool $activated = null;
    public ?bool $admin = null;
    public ?string $adminUrl = null;
    public ?array $allowedSpecs = null;
    public ?bool $alwaysOnAllowed = null;
    public ?string $avatarUrl = null;
    public ?bool $billingEnabled = null;
    public ?string $csrfToken = null;
    public ?bool $directSecretRefs = null;
    public ?bool $disabled = null;
    public ?string $diskResize = null;
    public ?string $email = null;
    public ?bool $emailInvites = null;
    public ?bool $exportOnly = null;
    public ?int $fixedAutoSuspendSeconds = null;
    public ?array $idleChoicesSeconds = null;
    public ?bool $inviteRequired = null;
    public ?string $liveResize = null;
    public ?string $login = null;
    public ?bool $macQueue = null;
    public ?bool $machineMetrics = null;
    public ?bool $manualLifecycle = null;
    public ?bool $movePersonal = null;
    public ?string $name = null;
    public ?bool $networkPolicy = null;
    public ?bool $oauthPublishing = null;
    public mixed $org = null;
    public ?string $orgId = null;
    public ?bool $paidActivation = null;
    public ?array $plans = null;
    public ?bool $resizeRestart = null;
    public ?string $termsVersion = null;
    public ?int $userId = null;
    public ?array $waitlist = null;
    public ?bool $webhooksEnabled = null;
    public ?array $workspaces = null;
}

/** Member entity data model. */
class Member
{
    public string $createdAt;
    public ?string $email = null;
    public ?string $id = null;
    public string $login;
    public string $role;
    public int $userId;
}

/** Request payload for Member#list. */
class MemberListMatch
{
    public string $org_id;
}

/** Request payload for Member#update. */
class MemberUpdateData
{
    public int $id;
    public string $org_id;
    public ?string $role = null;
}

/** Request payload for Member#remove. */
class MemberRemoveMatch
{
    public int $id;
    public string $org_id;
}

/** OomClaim entity data model. */
class OomClaim
{
    public int $anonRssBytes;
    public string $at;
    public ?string $bootId = null;
    public bool $cgroup;
    public int $pid;
    public string $process;
    public int $rssBytes;
    public ?int $uid = null;
}

/** Request payload for OomClaim#create. */
class OomClaimCreateData
{
    public string $machine_id;
    public string $bootId;
    public bool $cgroup;
}

/** Operation entity data model. */
class Operation
{
    public string $createdAt;
    public mixed $error;
    public ?bool $forkInherited = null;
    public ?string $forkMade = null;
    public string $id;
    public mixed $machine = null;
    public string $machineId;
    public ?string $phase = null;
    public ?string $scheduledAt = null;
    public string $state;
    public ?string $trigger = null;
    public mixed $twin = null;
    public string $type;
    public string $updatedAt;
}

/** Request payload for Operation#load. */
class OperationLoadMatch
{
    public string $id;
    public ?string $wait = null;
}

/** Org entity data model. */
class Org
{
    public ?array $allowedSpecs = null;
    public ?array $billing = null;
    public ?string $cardMissingAt = null;
    public string $createdAt;
    public ?string $disabledAt = null;
    public string $id;
    public string $kind;
    public ?array $limits = null;
    public string $name;
    public bool $personal;
    public ?string $purgeAt = null;
    public ?string $role = null;
    public string $tier;
    public ?array $usage = null;
}

/** Request payload for Org#load. */
class OrgLoadMatch
{
    public string $id;
    public ?string $period = null;
}

/** Request payload for Org#list. */
class OrgListMatch
{
    public ?array $allowedSpecs = null;
    public ?array $billing = null;
    public ?string $cardMissingAt = null;
    public ?string $createdAt = null;
    public ?string $disabledAt = null;
    public ?string $id = null;
    public ?string $kind = null;
    public ?array $limits = null;
    public ?string $name = null;
    public ?bool $personal = null;
    public ?string $purgeAt = null;
    public ?string $role = null;
    public ?string $tier = null;
    public ?array $usage = null;
}

/** Request payload for Org#update. */
class OrgUpdateData
{
    public string $id;
    public ?string $name = null;
}

/** Port entity data model. */
class Port
{
    public string $access;
    public ?string $address = null;
    public string $createdAt;
    public mixed $expiresAt = null;
    public string $id;
    public string $machineId;
    public string $name;
    public int $port;
    public ?string $protocol = null;
    public ?bool $rotateToken = null;
    public ?string $token = null;
    public ?string $tokenUrl = null;
    public string $url;
}

/** Request payload for Port#list. */
class PortListMatch
{
    public ?string $access = null;
    public ?string $address = null;
    public ?string $createdAt = null;
    public mixed $expiresAt = null;
    public ?string $id = null;
    public ?string $machineId = null;
    public ?string $name = null;
    public ?int $port = null;
    public ?string $protocol = null;
    public ?bool $rotateToken = null;
    public ?string $token = null;
    public ?string $tokenUrl = null;
    public ?string $url = null;
}

/** Request payload for Port#create. */
class PortCreateData
{
    public string $machine_id;
    public ?string $access = null;
    public ?string $name = null;
    public int $port;
    public ?string $protocol = null;
    public ?bool $rotateToken = null;
}

/** Request payload for Port#remove. */
class PortRemoveMatch
{
    public int $id;
    public string $machine_id;
}

/** Process entity data model. */
class Process
{
    public string $command;
    public float $cpuPercent;
    public int $elapsedSeconds;
    public float $memPercent;
    public int $pid;
    public int $ppid;
    public string $user;
}

/** Request payload for Process#list. */
class ProcessListMatch
{
    public string $machine_id;
    public ?bool $all = null;
}

/** Secret entity data model. */
class Secret
{
    public string $createdAt;
    public string $delivery;
    public array $hosts;
    public string $id;
    public string $name;
    public string $orgId;
    public int $size;
    public string $updatedAt;
    public ?string $value = null;
    public int $version;
}

/** Request payload for Secret#list. */
class SecretListMatch
{
    public string $org_id;
}

/** Request payload for Secret#update. */
class SecretUpdateData
{
    public string $id;
    public string $org_id;
    public ?string $delivery = null;
    public ?array $hosts = null;
    public ?string $value = null;
}

/** Request payload for Secret#remove. */
class SecretRemoveMatch
{
    public string $id;
    public string $org_id;
}

/** SecretImport entity data model. */
class SecretImport
{
    public ?string $delivery = null;
    public ?array $hosts = null;
    public array $items;
    public ?array $values = null;
}

/** Request payload for SecretImport#create. */
class SecretImportCreateData
{
    public string $org_id;
    public string $delivery;
    public ?array $hosts = null;
    public array $values;
}

/** Snapshot entity data model. */
class Snapshot
{
    public string $createdAt;
    public ?int $dataSizeBytes = null;
    public mixed $defaultSpec = null;
    public ?string $description = null;
    public ?string $error = null;
    public ?int $exclusiveBytes = null;
    public ?bool $forFork = null;
    public ?string $guestUser = null;
    public string $id;
    public string $name;
    public string $orgId;
    public ?string $publishedAt = null;
    public ?string $publisherLogin = null;
    public ?bool $rootOnly = null;
    public int $rootSizeBytes;
    public ?bool $sizeLocked = null;
    public string $sourceMachineId;
    public int $sourceSnapshotSeq;
    public string $status;
    public array $template;
    public ?string $visibility = null;
}

/** Request payload for Snapshot#load. */
class SnapshotLoadMatch
{
    public string $id;
}

/** Request payload for Snapshot#list. */
class SnapshotListMatch
{
    public ?string $createdAt = null;
    public ?int $dataSizeBytes = null;
    public mixed $defaultSpec = null;
    public ?string $description = null;
    public ?string $error = null;
    public ?int $exclusiveBytes = null;
    public ?bool $forFork = null;
    public ?string $guestUser = null;
    public ?string $id = null;
    public ?string $name = null;
    public ?string $orgId = null;
    public ?string $publishedAt = null;
    public ?string $publisherLogin = null;
    public ?bool $rootOnly = null;
    public ?int $rootSizeBytes = null;
    public ?bool $sizeLocked = null;
    public ?string $sourceMachineId = null;
    public ?int $sourceSnapshotSeq = null;
    public ?string $status = null;
    public ?array $template = null;
    public ?string $visibility = null;
}

/** Request payload for Snapshot#create. */
class SnapshotCreateData
{
    public string $machine_id;
    public ?string $description = null;
    public ?bool $forFork = null;
    public string $name;
    public ?bool $rootOnly = null;
}

/** Request payload for Snapshot#remove. */
class SnapshotRemoveMatch
{
    public string $id;
}

/** SshToken entity data model. */
class SshToken
{
    public ?bool $background = null;
    public ?bool $backgroundActive = null;
    public ?string $command = null;
    public ?string $createdAt = null;
    public ?string $expiresAt = null;
    public ?string $host = null;
    public ?string $hostKeyFingerprint = null;
    public string $id;
    public ?string $machineId = null;
    public ?string $moshCommand = null;
    public string $name;
    public ?bool $noExpiry = null;
    public ?int $port = null;
    public ?string $revokedAt = null;
    public ?string $token = null;
    public ?int $ttlSeconds = null;
}

/** Request payload for SshToken#list. */
class SshTokenListMatch
{
    public string $machine_id;
}

/** Request payload for SshToken#create. */
class SshTokenCreateData
{
    public string $machine_id;
    public ?bool $background = null;
    public ?string $name = null;
    public ?bool $noExpiry = null;
    public ?int $ttlSeconds = null;
}

/** Request payload for SshToken#remove. */
class SshTokenRemoveMatch
{
    public string $id;
    public string $machine_id;
}

/** Template entity data model. */
class Template
{
    public string $arch;
    public ?array $capabilities = null;
    public ?bool $creatable = null;
    public ?bool $default = null;
    public array $defaultSpec;
    public ?string $description = null;
    public string $digest;
    public ?bool $gpu = null;
    public ?string $gpuMode = null;
    public ?array $gpuTypes = null;
    public ?bool $hidden = null;
    public string $id;
    public ?string $kernel = null;
    public ?bool $latest = null;
    public mixed $minimumLease = null;
    public ?string $os = null;
    public ?bool $ownSize = null;
    public ?string $pool = null;
    public ?bool $preboot = null;
    public ?array $prebootSpecs = null;
    public ?bool $restricted = null;
    public ?array $runtime = null;
    public ?array $sizes = null;
    public ?bool $staged = null;
    public string $version;
}

/** Request payload for Template#list. */
class TemplateListMatch
{
    public ?string $org_id = null;
}

/** UploadUrl entity data model. */
class UploadUrl
{
    public string $expiresAt;
    public ?int $expiresInSeconds = null;
    public int $maxBytes;
    public string $method;
    public ?string $mode = null;
    public ?bool $parents = null;
    public string $path;
    public string $url;
}

/** Request payload for UploadUrl#create. */
class UploadUrlCreateData
{
    public string $machine_id;
    public ?int $expiresInSeconds = null;
    public ?string $mode = null;
    public ?bool $parents = null;
    public string $path;
}

/** Usage entity data model. */
class Usage
{
    public ?int $allocatedDiskGiB = null;
    public mixed $computedAt;
    public mixed $cost = null;
    public int $exclusiveBytes;
    public int $images;
    public array $limits;
    public int $logicalBytes;
    public int $machines;
    public mixed $org = null;
    public int $snapshots;
    public mixed $storage = null;
    public int $storedBytes;
}

/** Request payload for Usage#load. */
class UsageLoadMatch
{
    public ?string $org = null;
}

/** UsageMachine entity data model. */
class UsageMachine
{
    public float $computeUSD;
    public ?string $deletedAt = null;
    public int $diskGiBSeconds;
    public float $diskUSD;
    public int $egressBytes;
    public float $egressUSD;
    public bool $free;
    public ?int $gpuSeconds = null;
    public ?string $gpuType = null;
    public ?float $gpuUSD = null;
    public ?int $gpus = null;
    public string $id;
    public float $memGiBSeconds;
    public array $metadata;
    public mixed $name;
    public int $runningSeconds;
    public int $vcpuSeconds;
}

/** Request payload for UsageMachine#list. */
class UsageMachineListMatch
{
    public ?string $from = null;
    public ?int $limit = null;
    public ?array $metadata = null;
    public ?int $offset = null;
    public ?string $order = null;
    public ?string $org = null;
    public ?string $q = null;
    public ?string $sort = null;
    public ?string $to = null;
}

/** Webhook entity data model. */
class Webhook
{
    public string $createdAt;
    public string $description;
    public ?string $disabledReason = null;
    public bool $enabled;
    public array $events;
    public ?string $failingSince = null;
    public string $id;
    public string $orgId;
    public ?string $secret = null;
    public string $updatedAt;
    public string $url;
}

/** Request payload for Webhook#load. */
class WebhookLoadMatch
{
    public string $id;
    public string $org_id;
}

/** Request payload for Webhook#list. */
class WebhookListMatch
{
    public string $org_id;
}

/** Request payload for Webhook#create. */
class WebhookCreateData
{
    public string $org_id;
    public ?string $description = null;
    public ?bool $enabled = null;
    public array $events;
    public string $url;
}

/** Request payload for Webhook#update. */
class WebhookUpdateData
{
    public string $id;
    public string $org_id;
    public ?string $description = null;
    public ?bool $enabled = null;
    public ?array $events = null;
    public ?string $url = null;
}

/** Request payload for Webhook#remove. */
class WebhookRemoveMatch
{
    public string $id;
    public string $org_id;
}

