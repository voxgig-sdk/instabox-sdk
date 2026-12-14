# frozen_string_literal: true

# Typed models for the Instabox SDK.
#
# GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
# params (op.<name>.points[].g.params[]). Member types come from the
# canonical type sentinels via @voxgig/sdkgen canonToType (source of truth:
# @voxgig/apidef VALID_CANON). Ruby types are unenforced; these YARD
# annotations document the shapes. Do not edit by hand.

module Instabox
  # ActivityLease entity data model.
  #
  # @!attribute [rw] expiresAt
  #   @return [String]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machineId
  #   @return [String]
  #
  # @!attribute [rw] ttlSeconds
  #   @return [Integer, nil]
  ActivityLease = Struct.new(
    :expiresAt,
    :id,
    :machineId,
    :ttlSeconds,
    keyword_init: true
  )

  # Request payload for ActivityLease#update.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] ttlSeconds
  #   @return [Integer, nil]
  ActivityLeaseUpdateData = Struct.new(
    :id,
    :machine_id,
    :ttlSeconds,
    keyword_init: true
  )

  # Request payload for ActivityLease#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  ActivityLeaseRemoveMatch = Struct.new(
    :id,
    :machine_id,
    keyword_init: true
  )

  # App entity data model.
  class App
  end

  # Request payload for App#load.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  AppLoadMatch = Struct.new(
    :machine_id,
    keyword_init: true
  )

  # AppTemplate entity data model.
  #
  # @!attribute [rw] authorGithub
  #   @return [String, nil]
  #
  # @!attribute [rw] authors
  #   @return [Array, nil]
  #
  # @!attribute [rw] availableGpu
  #   @return [String, nil]
  #
  # @!attribute [rw] extras
  #   @return [Array, nil]
  #
  # @!attribute [rw] gpus
  #   @return [Array]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] installCount
  #   @return [Integer, nil]
  #
  # @!attribute [rw] installScope
  #   @return [String, nil]
  #
  # @!attribute [rw] kind
  #   @return [String, nil]
  #
  # @!attribute [rw] recipeUrl
  #   @return [String, nil]
  #
  # @!attribute [rw] title
  #   @return [String]
  AppTemplate = Struct.new(
    :authorGithub,
    :authors,
    :availableGpu,
    :extras,
    :gpus,
    :id,
    :installCount,
    :installScope,
    :kind,
    :recipeUrl,
    :title,
    keyword_init: true
  )

  # Request payload for AppTemplate#list.
  #
  # @!attribute [rw] available_for
  #   @return [String, nil]
  #
  # @!attribute [rw] org
  #   @return [String, nil]
  AppTemplateListMatch = Struct.new(
    :available_for,
    :org,
    keyword_init: true
  )

  # Delivery entity data model.
  #
  # @!attribute [rw] attemptLog
  #   @return [Array]
  #
  # @!attribute [rw] attempts
  #   @return [Integer]
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] eventId
  #   @return [String]
  #
  # @!attribute [rw] eventType
  #   @return [String]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] lastAttemptAt
  #   @return [String, nil]
  #
  # @!attribute [rw] lastError
  #   @return [String, nil]
  #
  # @!attribute [rw] lastStatus
  #   @return [Integer, nil]
  #
  # @!attribute [rw] nextAttemptAt
  #   @return [String, nil]
  #
  # @!attribute [rw] payload
  #   @return [Hash]
  #
  # @!attribute [rw] retryable
  #   @return [Boolean]
  #
  # @!attribute [rw] state
  #   @return [String]
  Delivery = Struct.new(
    :attemptLog,
    :attempts,
    :createdAt,
    :eventId,
    :eventType,
    :id,
    :lastAttemptAt,
    :lastError,
    :lastStatus,
    :nextAttemptAt,
    :payload,
    :retryable,
    :state,
    keyword_init: true
  )

  # Request payload for Delivery#list.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] webhook_id
  #   @return [String]
  #
  # @!attribute [rw] cursor
  #   @return [String, nil]
  #
  # @!attribute [rw] limit
  #   @return [Integer, nil]
  DeliveryListMatch = Struct.new(
    :org_id,
    :webhook_id,
    :cursor,
    :limit,
    keyword_init: true
  )

  # Request payload for Delivery#update.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] webhook_id
  #   @return [String]
  #
  # @!attribute [rw] attemptLog
  #   @return [Array, nil]
  #
  # @!attribute [rw] attempts
  #   @return [Integer, nil]
  #
  # @!attribute [rw] createdAt
  #   @return [String, nil]
  #
  # @!attribute [rw] eventId
  #   @return [String, nil]
  #
  # @!attribute [rw] eventType
  #   @return [String, nil]
  #
  # @!attribute [rw] lastAttemptAt
  #   @return [String, nil]
  #
  # @!attribute [rw] lastError
  #   @return [String, nil]
  #
  # @!attribute [rw] lastStatus
  #   @return [Integer, nil]
  #
  # @!attribute [rw] nextAttemptAt
  #   @return [String, nil]
  #
  # @!attribute [rw] payload
  #   @return [Hash, nil]
  #
  # @!attribute [rw] retryable
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] state
  #   @return [String, nil]
  DeliveryUpdateData = Struct.new(
    :id,
    :org_id,
    :webhook_id,
    :attemptLog,
    :attempts,
    :createdAt,
    :eventId,
    :eventType,
    :lastAttemptAt,
    :lastError,
    :lastStatus,
    :nextAttemptAt,
    :payload,
    :retryable,
    :state,
    keyword_init: true
  )

  # ExecHistoryEntry entity data model.
  #
  # @!attribute [rw] command
  #   @return [String]
  #
  # @!attribute [rw] cwd
  #   @return [String, nil]
  #
  # @!attribute [rw] durationMs
  #   @return [Integer]
  #
  # @!attribute [rw] endedAt
  #   @return [String]
  #
  # @!attribute [rw] exitCode
  #   @return [Integer]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machineId
  #   @return [String]
  #
  # @!attribute [rw] outputTruncated
  #   @return [Boolean]
  #
  # @!attribute [rw] signal
  #   @return [String, nil]
  #
  # @!attribute [rw] startedAt
  #   @return [String]
  #
  # @!attribute [rw] status
  #   @return [String]
  #
  # @!attribute [rw] stderr
  #   @return [String, nil]
  #
  # @!attribute [rw] stderrBytes
  #   @return [Integer]
  #
  # @!attribute [rw] stdout
  #   @return [String, nil]
  #
  # @!attribute [rw] stdoutBytes
  #   @return [Integer]
  #
  # @!attribute [rw] streamed
  #   @return [Boolean]
  #
  # @!attribute [rw] timedOut
  #   @return [Boolean]
  #
  # @!attribute [rw] truncated
  #   @return [Boolean]
  #
  # @!attribute [rw] userId
  #   @return [Integer]
  ExecHistoryEntry = Struct.new(
    :command,
    :cwd,
    :durationMs,
    :endedAt,
    :exitCode,
    :id,
    :machineId,
    :outputTruncated,
    :signal,
    :startedAt,
    :status,
    :stderr,
    :stderrBytes,
    :stdout,
    :stdoutBytes,
    :streamed,
    :timedOut,
    :truncated,
    :userId,
    keyword_init: true
  )

  # Request payload for ExecHistoryEntry#load.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  ExecHistoryEntryLoadMatch = Struct.new(
    :id,
    :machine_id,
    keyword_init: true
  )

  # Request payload for ExecHistoryEntry#list.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] cursor
  #   @return [String, nil]
  #
  # @!attribute [rw] limit
  #   @return [Integer, nil]
  ExecHistoryEntryListMatch = Struct.new(
    :machine_id,
    :cursor,
    :limit,
    keyword_init: true
  )

  # Export entity data model.
  #
  # @!attribute [rw] bytes
  #   @return [Integer]
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] error
  #   @return [String, nil]
  #
  # @!attribute [rw] expiresAt
  #   @return [String, nil]
  #
  # @!attribute [rw] fileName
  #   @return [String]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machineId
  #   @return [String, nil]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] orgId
  #   @return [String]
  #
  # @!attribute [rw] readyAt
  #   @return [String, nil]
  #
  # @!attribute [rw] requestedBy
  #   @return [Integer, nil]
  #
  # @!attribute [rw] savedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] sha256
  #   @return [String, nil]
  #
  # @!attribute [rw] snapshotId
  #   @return [String, nil]
  #
  # @!attribute [rw] status
  #   @return [String]
  Export = Struct.new(
    :bytes,
    :createdAt,
    :error,
    :expiresAt,
    :fileName,
    :id,
    :machineId,
    :name,
    :orgId,
    :readyAt,
    :requestedBy,
    :savedAt,
    :sha256,
    :snapshotId,
    :status,
    keyword_init: true
  )

  # Request payload for Export#load.
  #
  # @!attribute [rw] id
  #   @return [String]
  ExportLoadMatch = Struct.new(
    :id,
    keyword_init: true
  )

  # Request payload for Export#create.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] machineId
  #   @return [String, nil]
  #
  # @!attribute [rw] snapshotId
  #   @return [String, nil]
  ExportCreateData = Struct.new(
    :org_id,
    :machineId,
    :snapshotId,
    keyword_init: true
  )

  # ExportSource entity data model.
  #
  # @!attribute [rw] dataSizeBytes
  #   @return [Integer]
  #
  # @!attribute [rw] export
  #   @return [Hash, nil]
  #
  # @!attribute [rw] exportable
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] kind
  #   @return [String]
  #
  # @!attribute [rw] name
  #   @return [String]
  ExportSource = Struct.new(
    :dataSizeBytes,
    :export,
    :exportable,
    :id,
    :kind,
    :name,
    keyword_init: true
  )

  # Request payload for ExportSource#list.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  ExportSourceListMatch = Struct.new(
    :org_id,
    keyword_init: true
  )

  # FeedbackReport entity data model.
  #
  # @!attribute [rw] area
  #   @return [String, nil]
  #
  # @!attribute [rw] client_version
  #   @return [String, nil]
  #
  # @!attribute [rw] command
  #   @return [String, nil]
  #
  # @!attribute [rw] component
  #   @return [String, nil]
  #
  # @!attribute [rw] detail
  #   @return [String, nil]
  #
  # @!attribute [rw] doc_ref
  #   @return [String, nil]
  #
  # @!attribute [rw] error
  #   @return [String, nil]
  #
  # @!attribute [rw] expected
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] os
  #   @return [String, nil]
  #
  # @!attribute [rw] sandbox
  #   @return [String, nil]
  #
  # @!attribute [rw] severity
  #   @return [String, nil]
  #
  # @!attribute [rw] status
  #   @return [String]
  #
  # @!attribute [rw] ticket
  #   @return [Hash, nil]
  #
  # @!attribute [rw] title
  #   @return [String, nil]
  #
  # @!attribute [rw] type
  #   @return [String, nil]
  #
  # @!attribute [rw] workaround
  #   @return [String, nil]
  FeedbackReport = Struct.new(
    :area,
    :client_version,
    :command,
    :component,
    :detail,
    :doc_ref,
    :error,
    :expected,
    :id,
    :os,
    :sandbox,
    :severity,
    :status,
    :ticket,
    :title,
    :type,
    :workaround,
    keyword_init: true
  )

  # Request payload for FeedbackReport#create.
  #
  # @!attribute [rw] area
  #   @return [String, nil]
  #
  # @!attribute [rw] client_version
  #   @return [String, nil]
  #
  # @!attribute [rw] command
  #   @return [String, nil]
  #
  # @!attribute [rw] component
  #   @return [String]
  #
  # @!attribute [rw] detail
  #   @return [String]
  #
  # @!attribute [rw] doc_ref
  #   @return [String, nil]
  #
  # @!attribute [rw] error
  #   @return [String, nil]
  #
  # @!attribute [rw] expected
  #   @return [String, nil]
  #
  # @!attribute [rw] os
  #   @return [String, nil]
  #
  # @!attribute [rw] sandbox
  #   @return [String, nil]
  #
  # @!attribute [rw] severity
  #   @return [String, nil]
  #
  # @!attribute [rw] title
  #   @return [String]
  #
  # @!attribute [rw] type
  #   @return [String]
  #
  # @!attribute [rw] workaround
  #   @return [String, nil]
  FeedbackReportCreateData = Struct.new(
    :area,
    :client_version,
    :command,
    :component,
    :detail,
    :doc_ref,
    :error,
    :expected,
    :os,
    :sandbox,
    :severity,
    :title,
    :type,
    :workaround,
    keyword_init: true
  )

  # File entity data model.
  #
  # @!attribute [rw] binary
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] content
  #   @return [String, nil]
  #
  # @!attribute [rw] created
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] entries
  #   @return [Array, nil]
  #
  # @!attribute [rw] modTime
  #   @return [String, nil]
  #
  # @!attribute [rw] mode
  #   @return [String]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] path
  #   @return [String, nil]
  #
  # @!attribute [rw] sha256
  #   @return [String, nil]
  #
  # @!attribute [rw] size
  #   @return [Integer]
  #
  # @!attribute [rw] target
  #   @return [String, nil]
  #
  # @!attribute [rw] truncated
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] type
  #   @return [String, nil]
  FileType = Struct.new(
    :binary,
    :content,
    :created,
    :entries,
    :modTime,
    :mode,
    :name,
    :path,
    :sha256,
    :size,
    :target,
    :truncated,
    :type,
    keyword_init: true
  )

  # Request payload for File#load.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] path
  #   @return [String, nil]
  FileLoadMatch = Struct.new(
    :machine_id,
    :path,
    keyword_init: true
  )

  # Request payload for File#list.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] path
  #   @return [String, nil]
  FileListMatch = Struct.new(
    :machine_id,
    :path,
    keyword_init: true
  )

  # Request payload for File#update.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] mode
  #   @return [String, nil]
  #
  # @!attribute [rw] parent
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] path
  #   @return [String]
  #
  # @!attribute [rw] token
  #   @return [String, nil]
  #
  # @!attribute [rw] binary
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] content
  #   @return [String, nil]
  #
  # @!attribute [rw] created
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] entries
  #   @return [Array, nil]
  #
  # @!attribute [rw] modTime
  #   @return [String, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] sha256
  #   @return [String, nil]
  #
  # @!attribute [rw] size
  #   @return [Integer, nil]
  #
  # @!attribute [rw] target
  #   @return [String, nil]
  #
  # @!attribute [rw] truncated
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] type
  #   @return [String, nil]
  FileUpdateData = Struct.new(
    :machine_id,
    :mode,
    :parent,
    :path,
    :token,
    :binary,
    :content,
    :created,
    :entries,
    :modTime,
    :name,
    :sha256,
    :size,
    :target,
    :truncated,
    :type,
    keyword_init: true
  )

  # GithubJob entity data model.
  #
  # @!attribute [rw] actor
  #   @return [String, nil]
  #
  # @!attribute [rw] branch
  #   @return [String, nil]
  #
  # @!attribute [rw] commit
  #   @return [String, nil]
  #
  # @!attribute [rw] completedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] completionSource
  #   @return [String, nil]
  #
  # @!attribute [rw] conclusion
  #   @return [String, nil]
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] id
  #   @return [Integer]
  #
  # @!attribute [rw] job
  #   @return [String, nil]
  #
  # @!attribute [rw] labels
  #   @return [Array]
  #
  # @!attribute [rw] machineId
  #   @return [String, nil]
  #
  # @!attribute [rw] ranOn
  #   @return [String, nil]
  #
  # @!attribute [rw] readyAt
  #   @return [String, nil]
  #
  # @!attribute [rw] reason
  #   @return [String, nil]
  #
  # @!attribute [rw] repo
  #   @return [String]
  #
  # @!attribute [rw] size
  #   @return [String, nil]
  #
  # @!attribute [rw] snapshot
  #   @return [String, nil]
  #
  # @!attribute [rw] startedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] state
  #   @return [String]
  #
  # @!attribute [rw] wait
  #   @return [String, nil]
  #
  # @!attribute [rw] workflow
  #   @return [String, nil]
  GithubJob = Struct.new(
    :actor,
    :branch,
    :commit,
    :completedAt,
    :completionSource,
    :conclusion,
    :createdAt,
    :id,
    :job,
    :labels,
    :machineId,
    :ranOn,
    :readyAt,
    :reason,
    :repo,
    :size,
    :snapshot,
    :startedAt,
    :state,
    :wait,
    :workflow,
    keyword_init: true
  )

  # Request payload for GithubJob#load.
  #
  # @!attribute [rw] id
  #   @return [Integer]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  GithubJobLoadMatch = Struct.new(
    :id,
    :org_id,
    keyword_init: true
  )

  # Request payload for GithubJob#list.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] from
  #   @return [String, nil]
  #
  # @!attribute [rw] limit
  #   @return [Integer, nil]
  #
  # @!attribute [rw] offset
  #   @return [Integer, nil]
  #
  # @!attribute [rw] state
  #   @return [String, nil]
  #
  # @!attribute [rw] to
  #   @return [String, nil]
  GithubJobListMatch = Struct.new(
    :org_id,
    :from,
    :limit,
    :offset,
    :state,
    :to,
    keyword_init: true
  )

  # GithubJobStat entity data model.
  #
  # @!attribute [rw] buckets
  #   @return [Array, nil]
  #
  # @!attribute [rw] bySize
  #   @return [Array]
  #
  # @!attribute [rw] days
  #   @return [Integer]
  #
  # @!attribute [rw] jobs
  #   @return [Integer]
  #
  # @!attribute [rw] passed
  #   @return [Integer]
  #
  # @!attribute [rw] perDay
  #   @return [Array]
  #
  # @!attribute [rw] ran
  #   @return [Integer]
  #
  # @!attribute [rw] run
  #   @return [Hash, nil]
  #
  # @!attribute [rw] step
  #   @return [Integer, nil]
  #
  # @!attribute [rw] wait
  #   @return [Hash, nil]
  GithubJobStat = Struct.new(
    :buckets,
    :bySize,
    :days,
    :jobs,
    :passed,
    :perDay,
    :ran,
    :run,
    :step,
    :wait,
    keyword_init: true
  )

  # Request payload for GithubJobStat#load.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] from
  #   @return [String, nil]
  #
  # @!attribute [rw] step
  #   @return [Integer, nil]
  #
  # @!attribute [rw] to
  #   @return [String, nil]
  #
  # @!attribute [rw] tz
  #   @return [String, nil]
  GithubJobStatLoadMatch = Struct.new(
    :org_id,
    :from,
    :step,
    :to,
    :tz,
    keyword_init: true
  )

  # GpuQueue entity data model.
  #
  # @!attribute [rw] cancelling
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] enqueuedAt
  #   @return [String]
  #
  # @!attribute [rw] expiresAt
  #   @return [String]
  #
  # @!attribute [rw] gpuType
  #   @return [String]
  #
  # @!attribute [rw] gpus
  #   @return [Integer]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] kind
  #   @return [String]
  #
  # @!attribute [rw] machineId
  #   @return [String]
  #
  # @!attribute [rw] machineName
  #   @return [String, nil]
  #
  # @!attribute [rw] orgId
  #   @return [String]
  #
  # @!attribute [rw] position
  #   @return [Integer, nil]
  #
  # @!attribute [rw] reason
  #   @return [String, nil]
  #
  # @!attribute [rw] resolvedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] state
  #   @return [String]
  GpuQueue = Struct.new(
    :cancelling,
    :enqueuedAt,
    :expiresAt,
    :gpuType,
    :gpus,
    :id,
    :kind,
    :machineId,
    :machineName,
    :orgId,
    :position,
    :reason,
    :resolvedAt,
    :state,
    keyword_init: true
  )

  # Request payload for GpuQueue#list.
  #
  # @!attribute [rw] cursor
  #   @return [String, nil]
  #
  # @!attribute [rw] limit
  #   @return [Integer, nil]
  #
  # @!attribute [rw] org_id
  #   @return [String, nil]
  #
  # @!attribute [rw] state
  #   @return [String, nil]
  GpuQueueListMatch = Struct.new(
    :cursor,
    :limit,
    :org_id,
    :state,
    keyword_init: true
  )

  # Request payload for GpuQueue#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  GpuQueueRemoveMatch = Struct.new(
    :id,
    keyword_init: true
  )

  # Identity entity data model.
  #
  # @!attribute [rw] audience
  #   @return [String]
  #
  # @!attribute [rw] claimMetadata
  #   @return [Array]
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] header
  #   @return [String]
  #
  # @!attribute [rw] hosts
  #   @return [Array]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] orgId
  #   @return [String]
  #
  # @!attribute [rw] updatedAt
  #   @return [String]
  #
  # @!attribute [rw] version
  #   @return [Integer]
  Identity = Struct.new(
    :audience,
    :claimMetadata,
    :createdAt,
    :header,
    :hosts,
    :id,
    :name,
    :orgId,
    :updatedAt,
    :version,
    keyword_init: true
  )

  # Request payload for Identity#list.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  IdentityListMatch = Struct.new(
    :org_id,
    keyword_init: true
  )

  # Request payload for Identity#update.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] audience
  #   @return [String, nil]
  #
  # @!attribute [rw] claimMetadata
  #   @return [Array, nil]
  #
  # @!attribute [rw] header
  #   @return [String, nil]
  #
  # @!attribute [rw] hosts
  #   @return [Array, nil]
  IdentityUpdateData = Struct.new(
    :id,
    :org_id,
    :audience,
    :claimMetadata,
    :header,
    :hosts,
    keyword_init: true
  )

  # Request payload for Identity#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  IdentityRemoveMatch = Struct.new(
    :id,
    :org_id,
    keyword_init: true
  )

  # Invite entity data model.
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] createdBy
  #   @return [Integer]
  #
  # @!attribute [rw] email
  #   @return [String, nil]
  #
  # @!attribute [rw] expiresAt
  #   @return [String]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] orgId
  #   @return [String]
  #
  # @!attribute [rw] redeemedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] redeemedBy
  #   @return [Integer, nil]
  #
  # @!attribute [rw] revokedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] role
  #   @return [String]
  Invite = Struct.new(
    :createdAt,
    :createdBy,
    :email,
    :expiresAt,
    :id,
    :orgId,
    :redeemedAt,
    :redeemedBy,
    :revokedAt,
    :role,
    keyword_init: true
  )

  # Request payload for Invite#list.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  InviteListMatch = Struct.new(
    :org_id,
    keyword_init: true
  )

  # Request payload for Invite#create.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] email
  #   @return [String]
  #
  # @!attribute [rw] role
  #   @return [String, nil]
  InviteCreateData = Struct.new(
    :org_id,
    :email,
    :role,
    keyword_init: true
  )

  # Request payload for Invite#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  InviteRemoveMatch = Struct.new(
    :id,
    :org_id,
    keyword_init: true
  )

  # InviteCode entity data model.
  #
  # @!attribute [rw] code
  #   @return [String]
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] maxUses
  #   @return [Integer]
  #
  # @!attribute [rw] redeemers
  #   @return [Array]
  #
  # @!attribute [rw] state
  #   @return [String]
  #
  # @!attribute [rw] useCount
  #   @return [Integer]
  InviteCode = Struct.new(
    :code,
    :createdAt,
    :maxUses,
    :redeemers,
    :state,
    :useCount,
    keyword_init: true
  )

  # Request payload for InviteCode#load.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  InviteCodeLoadMatch = Struct.new(
    :org_id,
    keyword_init: true
  )

  # Request payload for InviteCode#update.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] code
  #   @return [String, nil]
  #
  # @!attribute [rw] createdAt
  #   @return [String, nil]
  #
  # @!attribute [rw] maxUses
  #   @return [Integer, nil]
  #
  # @!attribute [rw] redeemers
  #   @return [Array, nil]
  #
  # @!attribute [rw] state
  #   @return [String, nil]
  #
  # @!attribute [rw] useCount
  #   @return [Integer, nil]
  InviteCodeUpdateData = Struct.new(
    :org_id,
    :code,
    :createdAt,
    :maxUses,
    :redeemers,
    :state,
    :useCount,
    keyword_init: true
  )

  # MacQueue entity data model.
  #
  # @!attribute [rw] id
  #   @return [String, nil]
  MacQueue = Struct.new(
    :id,
    keyword_init: true
  )

  # Request payload for MacQueue#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  MacQueueRemoveMatch = Struct.new(
    :id,
    keyword_init: true
  )

  # Machine entity data model.
  #
  # @!attribute [rw] abuseLock
  #   @return [Hash, nil]
  #
  # @!attribute [rw] acceptMinimumLease
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] appServices
  #   @return [Array, nil]
  #
  # @!attribute [rw] appTemplateId
  #   @return [String, nil]
  #
  # @!attribute [rw] apply
  #   @return [String, nil]
  #
  # @!attribute [rw] archiveAt
  #   @return [Object, nil]
  #
  # @!attribute [rw] archiveSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] autoSuspendAfterSeconds
  #   @return [Object]
  #
  # @!attribute [rw] autoSuspendedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] cancelScheduled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] ciJob
  #   @return [Hash, nil]
  #
  # @!attribute [rw] cooldownReason
  #   @return [String, nil]
  #
  # @!attribute [rw] cooldownUntil
  #   @return [Object]
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] createdByApp
  #   @return [Hash, nil]
  #
  # @!attribute [rw] deleteAfterSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] deleteAt
  #   @return [Object, nil]
  #
  # @!attribute [rw] desiredState
  #   @return [String]
  #
  # @!attribute [rw] directSecrets
  #   @return [Array, nil]
  #
  # @!attribute [rw] earlyAllowanceEnded
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] env
  #   @return [Hash, nil]
  #
  # @!attribute [rw] envNames
  #   @return [Array, nil]
  #
  # @!attribute [rw] envSecrets
  #   @return [Array, nil]
  #
  # @!attribute [rw] error
  #   @return [Object, nil]
  #
  # @!attribute [rw] failFast
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] forkInherited
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] forkMade
  #   @return [String, nil]
  #
  # @!attribute [rw] free
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] gpu
  #   @return [String, nil]
  #
  # @!attribute [rw] gpuRuntimeExpiredMinutes
  #   @return [Integer, nil]
  #
  # @!attribute [rw] guestUser
  #   @return [String]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] identities
  #   @return [Array, nil]
  #
  # @!attribute [rw] image
  #   @return [Object, nil]
  #
  # @!attribute [rw] imageId
  #   @return [String, nil]
  #
  # @!attribute [rw] lastError
  #   @return [Hash, nil]
  #
  # @!attribute [rw] lastOom
  #   @return [Hash, nil]
  #
  # @!attribute [rw] lease
  #   @return [Object, nil]
  #
  # @!attribute [rw] machine
  #   @return [Object, nil]
  #
  # @!attribute [rw] machineId
  #   @return [String, nil]
  #
  # @!attribute [rw] maxRunMinutes
  #   @return [Integer]
  #
  # @!attribute [rw] memMiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] metadata
  #   @return [Hash]
  #
  # @!attribute [rw] model
  #   @return [String, nil]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] networkPolicy
  #   @return [Hash, nil]
  #
  # @!attribute [rw] oomKills
  #   @return [Integer, nil]
  #
  # @!attribute [rw] operationId
  #   @return [Object]
  #
  # @!attribute [rw] orgId
  #   @return [String]
  #
  # @!attribute [rw] persistentDiskGiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] phase
  #   @return [String, nil]
  #
  # @!attribute [rw] pool
  #   @return [String, nil]
  #
  # @!attribute [rw] queue
  #   @return [Hash, nil]
  #
  # @!attribute [rw] readyAt
  #   @return [String, nil]
  #
  # @!attribute [rw] revision
  #   @return [Integer]
  #
  # @!attribute [rw] rootDiskGiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] runStartedAt
  #   @return [Object]
  #
  # @!attribute [rw] runtime
  #   @return [Hash]
  #
  # @!attribute [rw] scheduledAt
  #   @return [String, nil]
  #
  # @!attribute [rw] secrets
  #   @return [Object, nil]
  #
  # @!attribute [rw] snapshot
  #   @return [Hash, nil]
  #
  # @!attribute [rw] snapshotId
  #   @return [String, nil]
  #
  # @!attribute [rw] spec
  #   @return [Hash]
  #
  # @!attribute [rw] state
  #   @return [String]
  #
  # @!attribute [rw] storage
  #   @return [Hash]
  #
  # @!attribute [rw] suspendable
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] template
  #   @return [Hash]
  #
  # @!attribute [rw] templateId
  #   @return [String, nil]
  #
  # @!attribute [rw] templateVersion
  #   @return [String, nil]
  #
  # @!attribute [rw] trigger
  #   @return [String, nil]
  #
  # @!attribute [rw] twin
  #   @return [Object, nil]
  #
  # @!attribute [rw] type
  #   @return [String, nil]
  #
  # @!attribute [rw] updatedAt
  #   @return [String]
  #
  # @!attribute [rw] vault
  #   @return [Boolean]
  #
  # @!attribute [rw] vcpus
  #   @return [Integer, nil]
  Machine = Struct.new(
    :abuseLock,
    :acceptMinimumLease,
    :appServices,
    :appTemplateId,
    :apply,
    :archiveAt,
    :archiveSeconds,
    :autoSuspendAfterSeconds,
    :autoSuspendedAt,
    :cancelScheduled,
    :ciJob,
    :cooldownReason,
    :cooldownUntil,
    :createdAt,
    :createdByApp,
    :deleteAfterSeconds,
    :deleteAt,
    :desiredState,
    :directSecrets,
    :earlyAllowanceEnded,
    :env,
    :envNames,
    :envSecrets,
    :error,
    :failFast,
    :forkInherited,
    :forkMade,
    :free,
    :gpu,
    :gpuRuntimeExpiredMinutes,
    :guestUser,
    :id,
    :identities,
    :image,
    :imageId,
    :lastError,
    :lastOom,
    :lease,
    :machine,
    :machineId,
    :maxRunMinutes,
    :memMiB,
    :metadata,
    :model,
    :name,
    :networkPolicy,
    :oomKills,
    :operationId,
    :orgId,
    :persistentDiskGiB,
    :phase,
    :pool,
    :queue,
    :readyAt,
    :revision,
    :rootDiskGiB,
    :runStartedAt,
    :runtime,
    :scheduledAt,
    :secrets,
    :snapshot,
    :snapshotId,
    :spec,
    :state,
    :storage,
    :suspendable,
    :template,
    :templateId,
    :templateVersion,
    :trigger,
    :twin,
    :type,
    :updatedAt,
    :vault,
    :vcpus,
    keyword_init: true
  )

  # Request payload for Machine#load.
  #
  # @!attribute [rw] id
  #   @return [String]
  MachineLoadMatch = Struct.new(
    :id,
    keyword_init: true
  )

  # Request payload for Machine#list.
  #
  # @!attribute [rw] cursor
  #   @return [String, nil]
  #
  # @!attribute [rw] limit
  #   @return [Integer, nil]
  #
  # @!attribute [rw] metadata
  #   @return [Array, nil]
  MachineListMatch = Struct.new(
    :cursor,
    :limit,
    :metadata,
    keyword_init: true
  )

  # Request payload for Machine#create.
  #
  # @!attribute [rw] acceptMinimumLease
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] appServices
  #   @return [Array, nil]
  #
  # @!attribute [rw] appTemplateId
  #   @return [String, nil]
  #
  # @!attribute [rw] archiveSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] autoSuspendAfterSeconds
  #   @return [Object, nil]
  #
  # @!attribute [rw] deleteAfterSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] desiredState
  #   @return [String, nil]
  #
  # @!attribute [rw] directSecrets
  #   @return [Array, nil]
  #
  # @!attribute [rw] env
  #   @return [Hash, nil]
  #
  # @!attribute [rw] envSecrets
  #   @return [Array, nil]
  #
  # @!attribute [rw] failFast
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] gpu
  #   @return [String, nil]
  #
  # @!attribute [rw] identities
  #   @return [Array, nil]
  #
  # @!attribute [rw] imageId
  #   @return [String, nil]
  #
  # @!attribute [rw] maxRunMinutes
  #   @return [Integer, nil]
  #
  # @!attribute [rw] memMiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] metadata
  #   @return [Hash, nil]
  #
  # @!attribute [rw] model
  #   @return [String, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] networkPolicy
  #   @return [Hash, nil]
  #
  # @!attribute [rw] persistentDiskGiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] pool
  #   @return [String, nil]
  #
  # @!attribute [rw] queue
  #   @return [Hash, nil]
  #
  # @!attribute [rw] rootDiskGiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] secrets
  #   @return [Object, nil]
  #
  # @!attribute [rw] snapshotId
  #   @return [String, nil]
  #
  # @!attribute [rw] templateId
  #   @return [String, nil]
  #
  # @!attribute [rw] templateVersion
  #   @return [String, nil]
  #
  # @!attribute [rw] vault
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] vcpus
  #   @return [Integer, nil]
  MachineCreateData = Struct.new(
    :acceptMinimumLease,
    :appServices,
    :appTemplateId,
    :archiveSeconds,
    :autoSuspendAfterSeconds,
    :deleteAfterSeconds,
    :desiredState,
    :directSecrets,
    :env,
    :envSecrets,
    :failFast,
    :gpu,
    :identities,
    :imageId,
    :maxRunMinutes,
    :memMiB,
    :metadata,
    :model,
    :name,
    :networkPolicy,
    :persistentDiskGiB,
    :pool,
    :queue,
    :rootDiskGiB,
    :secrets,
    :snapshotId,
    :templateId,
    :templateVersion,
    :vault,
    :vcpus,
    keyword_init: true
  )

  # Request payload for Machine#update.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] apply
  #   @return [String, nil]
  #
  # @!attribute [rw] autoSuspendAfterSeconds
  #   @return [Object, nil]
  #
  # @!attribute [rw] cancelScheduled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] maxRunMinutes
  #   @return [Integer, nil]
  #
  # @!attribute [rw] memMiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] metadata
  #   @return [Hash, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] networkPolicy
  #   @return [Hash, nil]
  #
  # @!attribute [rw] persistentDiskGiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] rootDiskGiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] vault
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] vcpus
  #   @return [Integer, nil]
  MachineUpdateData = Struct.new(
    :id,
    :apply,
    :autoSuspendAfterSeconds,
    :cancelScheduled,
    :maxRunMinutes,
    :memMiB,
    :metadata,
    :name,
    :networkPolicy,
    :persistentDiskGiB,
    :rootDiskGiB,
    :vault,
    :vcpus,
    keyword_init: true
  )

  # Request payload for Machine#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] now
  #   @return [Boolean, nil]
  MachineRemoveMatch = Struct.new(
    :id,
    :now,
    keyword_init: true
  )

  # MachineIdentity entity data model.
  #
  # @!attribute [rw] identities
  #   @return [Array]
  #
  # @!attribute [rw] items
  #   @return [Array]
  #
  # @!attribute [rw] state
  #   @return [String]
  MachineIdentity = Struct.new(
    :identities,
    :items,
    :state,
    keyword_init: true
  )

  # Request payload for MachineIdentity#load.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  MachineIdentityLoadMatch = Struct.new(
    :machine_id,
    keyword_init: true
  )

  # Request payload for MachineIdentity#update.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] identities
  #   @return [Array, nil]
  MachineIdentityUpdateData = Struct.new(
    :machine_id,
    :identities,
    keyword_init: true
  )

  # MachineLog entity data model.
  #
  # @!attribute [rw] console
  #   @return [String]
  #
  # @!attribute [rw] consoleReset
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] consoleTruncated
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] consoleUnavailable
  #   @return [String, nil]
  #
  # @!attribute [rw] cursor
  #   @return [Integer]
  #
  # @!attribute [rw] machineId
  #   @return [String]
  #
  # @!attribute [rw] operations
  #   @return [Array]
  #
  # @!attribute [rw] state
  #   @return [String]
  MachineLog = Struct.new(
    :console,
    :consoleReset,
    :consoleTruncated,
    :consoleUnavailable,
    :cursor,
    :machineId,
    :operations,
    :state,
    keyword_init: true
  )

  # Request payload for MachineLog#load.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] after
  #   @return [Integer, nil]
  #
  # @!attribute [rw] tail
  #   @return [Integer, nil]
  MachineLogLoadMatch = Struct.new(
    :machine_id,
    :after,
    :tail,
    keyword_init: true
  )

  # MachineMetric entity data model.
  #
  # @!attribute [rw] cpuCount
  #   @return [Integer]
  #
  # @!attribute [rw] cpuUsedPct
  #   @return [Float]
  #
  # @!attribute [rw] diskReadBytesPerSec
  #   @return [Float, nil]
  #
  # @!attribute [rw] diskTotal
  #   @return [Integer]
  #
  # @!attribute [rw] diskUsed
  #   @return [Integer, nil]
  #
  # @!attribute [rw] diskWriteBytesPerSec
  #   @return [Float, nil]
  #
  # @!attribute [rw] gpuCount
  #   @return [Integer, nil]
  #
  # @!attribute [rw] gpuMemTotal
  #   @return [Integer, nil]
  #
  # @!attribute [rw] gpuMemUsed
  #   @return [Integer, nil]
  #
  # @!attribute [rw] gpuUsedPct
  #   @return [Float, nil]
  #
  # @!attribute [rw] memTotal
  #   @return [Integer]
  #
  # @!attribute [rw] memUsed
  #   @return [Integer]
  #
  # @!attribute [rw] netInBytesPerSec
  #   @return [Float, nil]
  #
  # @!attribute [rw] netOutBytesPerSec
  #   @return [Float, nil]
  #
  # @!attribute [rw] timestamp
  #   @return [String]
  MachineMetric = Struct.new(
    :cpuCount,
    :cpuUsedPct,
    :diskReadBytesPerSec,
    :diskTotal,
    :diskUsed,
    :diskWriteBytesPerSec,
    :gpuCount,
    :gpuMemTotal,
    :gpuMemUsed,
    :gpuUsedPct,
    :memTotal,
    :memUsed,
    :netInBytesPerSec,
    :netOutBytesPerSec,
    :timestamp,
    keyword_init: true
  )

  # Request payload for MachineMetric#list.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] since
  #   @return [String, nil]
  MachineMetricListMatch = Struct.new(
    :machine_id,
    :since,
    keyword_init: true
  )

  # MachineSecret entity data model.
  #
  # @!attribute [rw] directSecrets
  #   @return [Array]
  #
  # @!attribute [rw] envSecrets
  #   @return [Array]
  #
  # @!attribute [rw] guest
  #   @return [Hash, nil]
  #
  # @!attribute [rw] items
  #   @return [Array]
  #
  # @!attribute [rw] proxy
  #   @return [Hash, nil]
  #
  # @!attribute [rw] secrets
  #   @return [Object]
  #
  # @!attribute [rw] usage
  #   @return [Array, nil]
  #
  # @!attribute [rw] version
  #   @return [Integer]
  MachineSecret = Struct.new(
    :directSecrets,
    :envSecrets,
    :guest,
    :items,
    :proxy,
    :secrets,
    :usage,
    :version,
    keyword_init: true
  )

  # Request payload for MachineSecret#load.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  MachineSecretLoadMatch = Struct.new(
    :machine_id,
    keyword_init: true
  )

  # Request payload for MachineSecret#create.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] directSecrets
  #   @return [Array]
  #
  # @!attribute [rw] envSecrets
  #   @return [Array]
  #
  # @!attribute [rw] guest
  #   @return [Hash, nil]
  #
  # @!attribute [rw] items
  #   @return [Array]
  #
  # @!attribute [rw] proxy
  #   @return [Hash, nil]
  #
  # @!attribute [rw] secrets
  #   @return [Object]
  #
  # @!attribute [rw] usage
  #   @return [Array, nil]
  #
  # @!attribute [rw] version
  #   @return [Integer]
  MachineSecretCreateData = Struct.new(
    :machine_id,
    :directSecrets,
    :envSecrets,
    :guest,
    :items,
    :proxy,
    :secrets,
    :usage,
    :version,
    keyword_init: true
  )

  # Request payload for MachineSecret#update.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] directSecrets
  #   @return [Array, nil]
  #
  # @!attribute [rw] envSecrets
  #   @return [Array, nil]
  #
  # @!attribute [rw] secrets
  #   @return [Object, nil]
  MachineSecretUpdateData = Struct.new(
    :machine_id,
    :directSecrets,
    :envSecrets,
    :secrets,
    keyword_init: true
  )

  # MachineVault entity data model.
  #
  # @!attribute [rw] applied
  #   @return [Object, nil]
  #
  # @!attribute [rw] at
  #   @return [String, nil]
  #
  # @!attribute [rw] enabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] env
  #   @return [Array, nil]
  #
  # @!attribute [rw] error
  #   @return [String, nil]
  #
  # @!attribute [rw] files
  #   @return [Array, nil]
  #
  # @!attribute [rw] items
  #   @return [Array, nil]
  #
  # @!attribute [rw] kept
  #   @return [Array, nil]
  #
  # @!attribute [rw] removed
  #   @return [Array, nil]
  MachineVault = Struct.new(
    :applied,
    :at,
    :enabled,
    :env,
    :error,
    :files,
    :items,
    :kept,
    :removed,
    keyword_init: true
  )

  # Request payload for MachineVault#load.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  MachineVaultLoadMatch = Struct.new(
    :machine_id,
    keyword_init: true
  )

  # Request payload for MachineVault#update.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] applied
  #   @return [Object, nil]
  #
  # @!attribute [rw] at
  #   @return [String, nil]
  #
  # @!attribute [rw] enabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] env
  #   @return [Array, nil]
  #
  # @!attribute [rw] error
  #   @return [String, nil]
  #
  # @!attribute [rw] files
  #   @return [Array, nil]
  #
  # @!attribute [rw] items
  #   @return [Array, nil]
  #
  # @!attribute [rw] kept
  #   @return [Array, nil]
  #
  # @!attribute [rw] removed
  #   @return [Array, nil]
  MachineVaultUpdateData = Struct.new(
    :machine_id,
    :applied,
    :at,
    :enabled,
    :env,
    :error,
    :files,
    :items,
    :kept,
    :removed,
    keyword_init: true
  )

  # Me entity data model.
  #
  # @!attribute [rw] activated
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] admin
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] adminUrl
  #   @return [String, nil]
  #
  # @!attribute [rw] allowedSpecs
  #   @return [Array, nil]
  #
  # @!attribute [rw] alwaysOnAllowed
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] avatarUrl
  #   @return [String, nil]
  #
  # @!attribute [rw] billingEnabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] csrfToken
  #   @return [String, nil]
  #
  # @!attribute [rw] directSecretRefs
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] disabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] diskResize
  #   @return [String, nil]
  #
  # @!attribute [rw] email
  #   @return [String, nil]
  #
  # @!attribute [rw] emailInvites
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] exportOnly
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] fixedAutoSuspendSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] idleChoicesSeconds
  #   @return [Array, nil]
  #
  # @!attribute [rw] inviteRequired
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] liveResize
  #   @return [String, nil]
  #
  # @!attribute [rw] login
  #   @return [String]
  #
  # @!attribute [rw] macQueue
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] machineMetrics
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] manualLifecycle
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] movePersonal
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] networkPolicy
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] oauthPublishing
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] org
  #   @return [Object, nil]
  #
  # @!attribute [rw] orgId
  #   @return [String, nil]
  #
  # @!attribute [rw] paidActivation
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] plans
  #   @return [Array, nil]
  #
  # @!attribute [rw] resizeRestart
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] termsVersion
  #   @return [String, nil]
  #
  # @!attribute [rw] userId
  #   @return [Integer]
  #
  # @!attribute [rw] waitlist
  #   @return [Hash, nil]
  #
  # @!attribute [rw] webhooksEnabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] workspaces
  #   @return [Array, nil]
  Me = Struct.new(
    :activated,
    :admin,
    :adminUrl,
    :allowedSpecs,
    :alwaysOnAllowed,
    :avatarUrl,
    :billingEnabled,
    :csrfToken,
    :directSecretRefs,
    :disabled,
    :diskResize,
    :email,
    :emailInvites,
    :exportOnly,
    :fixedAutoSuspendSeconds,
    :idleChoicesSeconds,
    :inviteRequired,
    :liveResize,
    :login,
    :macQueue,
    :machineMetrics,
    :manualLifecycle,
    :movePersonal,
    :name,
    :networkPolicy,
    :oauthPublishing,
    :org,
    :orgId,
    :paidActivation,
    :plans,
    :resizeRestart,
    :termsVersion,
    :userId,
    :waitlist,
    :webhooksEnabled,
    :workspaces,
    keyword_init: true
  )

  # Request payload for Me#load.
  #
  # @!attribute [rw] activated
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] admin
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] adminUrl
  #   @return [String, nil]
  #
  # @!attribute [rw] allowedSpecs
  #   @return [Array, nil]
  #
  # @!attribute [rw] alwaysOnAllowed
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] avatarUrl
  #   @return [String, nil]
  #
  # @!attribute [rw] billingEnabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] csrfToken
  #   @return [String, nil]
  #
  # @!attribute [rw] directSecretRefs
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] disabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] diskResize
  #   @return [String, nil]
  #
  # @!attribute [rw] email
  #   @return [String, nil]
  #
  # @!attribute [rw] emailInvites
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] exportOnly
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] fixedAutoSuspendSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] idleChoicesSeconds
  #   @return [Array, nil]
  #
  # @!attribute [rw] inviteRequired
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] liveResize
  #   @return [String, nil]
  #
  # @!attribute [rw] login
  #   @return [String, nil]
  #
  # @!attribute [rw] macQueue
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] machineMetrics
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] manualLifecycle
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] movePersonal
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] networkPolicy
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] oauthPublishing
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] org
  #   @return [Object, nil]
  #
  # @!attribute [rw] orgId
  #   @return [String, nil]
  #
  # @!attribute [rw] paidActivation
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] plans
  #   @return [Array, nil]
  #
  # @!attribute [rw] resizeRestart
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] termsVersion
  #   @return [String, nil]
  #
  # @!attribute [rw] userId
  #   @return [Integer, nil]
  #
  # @!attribute [rw] waitlist
  #   @return [Hash, nil]
  #
  # @!attribute [rw] webhooksEnabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] workspaces
  #   @return [Array, nil]
  MeLoadMatch = Struct.new(
    :activated,
    :admin,
    :adminUrl,
    :allowedSpecs,
    :alwaysOnAllowed,
    :avatarUrl,
    :billingEnabled,
    :csrfToken,
    :directSecretRefs,
    :disabled,
    :diskResize,
    :email,
    :emailInvites,
    :exportOnly,
    :fixedAutoSuspendSeconds,
    :idleChoicesSeconds,
    :inviteRequired,
    :liveResize,
    :login,
    :macQueue,
    :machineMetrics,
    :manualLifecycle,
    :movePersonal,
    :name,
    :networkPolicy,
    :oauthPublishing,
    :org,
    :orgId,
    :paidActivation,
    :plans,
    :resizeRestart,
    :termsVersion,
    :userId,
    :waitlist,
    :webhooksEnabled,
    :workspaces,
    keyword_init: true
  )

  # Member entity data model.
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] email
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String, nil]
  #
  # @!attribute [rw] login
  #   @return [String]
  #
  # @!attribute [rw] role
  #   @return [String]
  #
  # @!attribute [rw] userId
  #   @return [Integer]
  Member = Struct.new(
    :createdAt,
    :email,
    :id,
    :login,
    :role,
    :userId,
    keyword_init: true
  )

  # Request payload for Member#list.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  MemberListMatch = Struct.new(
    :org_id,
    keyword_init: true
  )

  # Request payload for Member#update.
  #
  # @!attribute [rw] id
  #   @return [Integer]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] role
  #   @return [String, nil]
  MemberUpdateData = Struct.new(
    :id,
    :org_id,
    :role,
    keyword_init: true
  )

  # Request payload for Member#remove.
  #
  # @!attribute [rw] id
  #   @return [Integer]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  MemberRemoveMatch = Struct.new(
    :id,
    :org_id,
    keyword_init: true
  )

  # OomClaim entity data model.
  #
  # @!attribute [rw] anonRssBytes
  #   @return [Integer]
  #
  # @!attribute [rw] at
  #   @return [String]
  #
  # @!attribute [rw] bootId
  #   @return [String, nil]
  #
  # @!attribute [rw] cgroup
  #   @return [Boolean]
  #
  # @!attribute [rw] pid
  #   @return [Integer]
  #
  # @!attribute [rw] process
  #   @return [String]
  #
  # @!attribute [rw] rssBytes
  #   @return [Integer]
  #
  # @!attribute [rw] uid
  #   @return [Integer, nil]
  OomClaim = Struct.new(
    :anonRssBytes,
    :at,
    :bootId,
    :cgroup,
    :pid,
    :process,
    :rssBytes,
    :uid,
    keyword_init: true
  )

  # Request payload for OomClaim#create.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] bootId
  #   @return [String]
  #
  # @!attribute [rw] cgroup
  #   @return [Boolean]
  OomClaimCreateData = Struct.new(
    :machine_id,
    :bootId,
    :cgroup,
    keyword_init: true
  )

  # Operation entity data model.
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] error
  #   @return [Object]
  #
  # @!attribute [rw] forkInherited
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] forkMade
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machine
  #   @return [Object, nil]
  #
  # @!attribute [rw] machineId
  #   @return [String]
  #
  # @!attribute [rw] phase
  #   @return [String, nil]
  #
  # @!attribute [rw] scheduledAt
  #   @return [String, nil]
  #
  # @!attribute [rw] state
  #   @return [String]
  #
  # @!attribute [rw] trigger
  #   @return [String, nil]
  #
  # @!attribute [rw] twin
  #   @return [Object, nil]
  #
  # @!attribute [rw] type
  #   @return [String]
  #
  # @!attribute [rw] updatedAt
  #   @return [String]
  Operation = Struct.new(
    :createdAt,
    :error,
    :forkInherited,
    :forkMade,
    :id,
    :machine,
    :machineId,
    :phase,
    :scheduledAt,
    :state,
    :trigger,
    :twin,
    :type,
    :updatedAt,
    keyword_init: true
  )

  # Request payload for Operation#load.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] wait
  #   @return [String, nil]
  OperationLoadMatch = Struct.new(
    :id,
    :wait,
    keyword_init: true
  )

  # Org entity data model.
  #
  # @!attribute [rw] allowedSpecs
  #   @return [Array, nil]
  #
  # @!attribute [rw] billing
  #   @return [Hash, nil]
  #
  # @!attribute [rw] cardMissingAt
  #   @return [String, nil]
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] disabledAt
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] kind
  #   @return [String]
  #
  # @!attribute [rw] limits
  #   @return [Hash, nil]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] personal
  #   @return [Boolean]
  #
  # @!attribute [rw] purgeAt
  #   @return [String, nil]
  #
  # @!attribute [rw] role
  #   @return [String, nil]
  #
  # @!attribute [rw] tier
  #   @return [String]
  #
  # @!attribute [rw] usage
  #   @return [Hash, nil]
  Org = Struct.new(
    :allowedSpecs,
    :billing,
    :cardMissingAt,
    :createdAt,
    :disabledAt,
    :id,
    :kind,
    :limits,
    :name,
    :personal,
    :purgeAt,
    :role,
    :tier,
    :usage,
    keyword_init: true
  )

  # Request payload for Org#load.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] period
  #   @return [String, nil]
  OrgLoadMatch = Struct.new(
    :id,
    :period,
    keyword_init: true
  )

  # Request payload for Org#list.
  #
  # @!attribute [rw] allowedSpecs
  #   @return [Array, nil]
  #
  # @!attribute [rw] billing
  #   @return [Hash, nil]
  #
  # @!attribute [rw] cardMissingAt
  #   @return [String, nil]
  #
  # @!attribute [rw] createdAt
  #   @return [String, nil]
  #
  # @!attribute [rw] disabledAt
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String, nil]
  #
  # @!attribute [rw] kind
  #   @return [String, nil]
  #
  # @!attribute [rw] limits
  #   @return [Hash, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] personal
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] purgeAt
  #   @return [String, nil]
  #
  # @!attribute [rw] role
  #   @return [String, nil]
  #
  # @!attribute [rw] tier
  #   @return [String, nil]
  #
  # @!attribute [rw] usage
  #   @return [Hash, nil]
  OrgListMatch = Struct.new(
    :allowedSpecs,
    :billing,
    :cardMissingAt,
    :createdAt,
    :disabledAt,
    :id,
    :kind,
    :limits,
    :name,
    :personal,
    :purgeAt,
    :role,
    :tier,
    :usage,
    keyword_init: true
  )

  # Request payload for Org#update.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  OrgUpdateData = Struct.new(
    :id,
    :name,
    keyword_init: true
  )

  # Port entity data model.
  #
  # @!attribute [rw] access
  #   @return [String]
  #
  # @!attribute [rw] address
  #   @return [String, nil]
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] expiresAt
  #   @return [NilClass, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machineId
  #   @return [String]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] port
  #   @return [Integer]
  #
  # @!attribute [rw] protocol
  #   @return [String, nil]
  #
  # @!attribute [rw] rotateToken
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] token
  #   @return [String, nil]
  #
  # @!attribute [rw] tokenUrl
  #   @return [String, nil]
  #
  # @!attribute [rw] url
  #   @return [String]
  Port = Struct.new(
    :access,
    :address,
    :createdAt,
    :expiresAt,
    :id,
    :machineId,
    :name,
    :port,
    :protocol,
    :rotateToken,
    :token,
    :tokenUrl,
    :url,
    keyword_init: true
  )

  # Request payload for Port#list.
  #
  # @!attribute [rw] access
  #   @return [String, nil]
  #
  # @!attribute [rw] address
  #   @return [String, nil]
  #
  # @!attribute [rw] createdAt
  #   @return [String, nil]
  #
  # @!attribute [rw] expiresAt
  #   @return [NilClass, nil]
  #
  # @!attribute [rw] id
  #   @return [String, nil]
  #
  # @!attribute [rw] machineId
  #   @return [String, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] port
  #   @return [Integer, nil]
  #
  # @!attribute [rw] protocol
  #   @return [String, nil]
  #
  # @!attribute [rw] rotateToken
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] token
  #   @return [String, nil]
  #
  # @!attribute [rw] tokenUrl
  #   @return [String, nil]
  #
  # @!attribute [rw] url
  #   @return [String, nil]
  PortListMatch = Struct.new(
    :access,
    :address,
    :createdAt,
    :expiresAt,
    :id,
    :machineId,
    :name,
    :port,
    :protocol,
    :rotateToken,
    :token,
    :tokenUrl,
    :url,
    keyword_init: true
  )

  # Request payload for Port#create.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] access
  #   @return [String, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] port
  #   @return [Integer]
  #
  # @!attribute [rw] protocol
  #   @return [String, nil]
  #
  # @!attribute [rw] rotateToken
  #   @return [Boolean, nil]
  PortCreateData = Struct.new(
    :machine_id,
    :access,
    :name,
    :port,
    :protocol,
    :rotateToken,
    keyword_init: true
  )

  # Request payload for Port#remove.
  #
  # @!attribute [rw] id
  #   @return [Integer]
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  PortRemoveMatch = Struct.new(
    :id,
    :machine_id,
    keyword_init: true
  )

  # Process entity data model.
  #
  # @!attribute [rw] command
  #   @return [String]
  #
  # @!attribute [rw] cpuPercent
  #   @return [Float]
  #
  # @!attribute [rw] elapsedSeconds
  #   @return [Integer]
  #
  # @!attribute [rw] memPercent
  #   @return [Float]
  #
  # @!attribute [rw] pid
  #   @return [Integer]
  #
  # @!attribute [rw] ppid
  #   @return [Integer]
  #
  # @!attribute [rw] user
  #   @return [String]
  ProcessType = Struct.new(
    :command,
    :cpuPercent,
    :elapsedSeconds,
    :memPercent,
    :pid,
    :ppid,
    :user,
    keyword_init: true
  )

  # Request payload for Process#list.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] all
  #   @return [Boolean, nil]
  ProcessListMatch = Struct.new(
    :machine_id,
    :all,
    keyword_init: true
  )

  # Secret entity data model.
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] delivery
  #   @return [String]
  #
  # @!attribute [rw] hosts
  #   @return [Array]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] orgId
  #   @return [String]
  #
  # @!attribute [rw] size
  #   @return [Integer]
  #
  # @!attribute [rw] updatedAt
  #   @return [String]
  #
  # @!attribute [rw] value
  #   @return [String, nil]
  #
  # @!attribute [rw] version
  #   @return [Integer]
  Secret = Struct.new(
    :createdAt,
    :delivery,
    :hosts,
    :id,
    :name,
    :orgId,
    :size,
    :updatedAt,
    :value,
    :version,
    keyword_init: true
  )

  # Request payload for Secret#list.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  SecretListMatch = Struct.new(
    :org_id,
    keyword_init: true
  )

  # Request payload for Secret#update.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] delivery
  #   @return [String, nil]
  #
  # @!attribute [rw] hosts
  #   @return [Array, nil]
  #
  # @!attribute [rw] value
  #   @return [String, nil]
  SecretUpdateData = Struct.new(
    :id,
    :org_id,
    :delivery,
    :hosts,
    :value,
    keyword_init: true
  )

  # Request payload for Secret#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  SecretRemoveMatch = Struct.new(
    :id,
    :org_id,
    keyword_init: true
  )

  # SecretImport entity data model.
  #
  # @!attribute [rw] delivery
  #   @return [String, nil]
  #
  # @!attribute [rw] hosts
  #   @return [Array, nil]
  #
  # @!attribute [rw] items
  #   @return [Array]
  #
  # @!attribute [rw] values
  #   @return [Hash, nil]
  SecretImport = Struct.new(
    :delivery,
    :hosts,
    :items,
    :values,
    keyword_init: true
  )

  # Request payload for SecretImport#create.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] delivery
  #   @return [String]
  #
  # @!attribute [rw] hosts
  #   @return [Array, nil]
  #
  # @!attribute [rw] values
  #   @return [Hash]
  SecretImportCreateData = Struct.new(
    :org_id,
    :delivery,
    :hosts,
    :values,
    keyword_init: true
  )

  # Snapshot entity data model.
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] dataSizeBytes
  #   @return [Integer, nil]
  #
  # @!attribute [rw] defaultSpec
  #   @return [Object, nil]
  #
  # @!attribute [rw] description
  #   @return [String, nil]
  #
  # @!attribute [rw] error
  #   @return [String, nil]
  #
  # @!attribute [rw] exclusiveBytes
  #   @return [Integer, nil]
  #
  # @!attribute [rw] forFork
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] guestUser
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] orgId
  #   @return [String]
  #
  # @!attribute [rw] publishedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] publisherLogin
  #   @return [String, nil]
  #
  # @!attribute [rw] rootOnly
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] rootSizeBytes
  #   @return [Integer]
  #
  # @!attribute [rw] sizeLocked
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] sourceMachineId
  #   @return [String]
  #
  # @!attribute [rw] sourceSnapshotSeq
  #   @return [Integer]
  #
  # @!attribute [rw] status
  #   @return [String]
  #
  # @!attribute [rw] template
  #   @return [Hash]
  #
  # @!attribute [rw] visibility
  #   @return [String, nil]
  Snapshot = Struct.new(
    :createdAt,
    :dataSizeBytes,
    :defaultSpec,
    :description,
    :error,
    :exclusiveBytes,
    :forFork,
    :guestUser,
    :id,
    :name,
    :orgId,
    :publishedAt,
    :publisherLogin,
    :rootOnly,
    :rootSizeBytes,
    :sizeLocked,
    :sourceMachineId,
    :sourceSnapshotSeq,
    :status,
    :template,
    :visibility,
    keyword_init: true
  )

  # Request payload for Snapshot#load.
  #
  # @!attribute [rw] id
  #   @return [String]
  SnapshotLoadMatch = Struct.new(
    :id,
    keyword_init: true
  )

  # Request payload for Snapshot#list.
  #
  # @!attribute [rw] createdAt
  #   @return [String, nil]
  #
  # @!attribute [rw] dataSizeBytes
  #   @return [Integer, nil]
  #
  # @!attribute [rw] defaultSpec
  #   @return [Object, nil]
  #
  # @!attribute [rw] description
  #   @return [String, nil]
  #
  # @!attribute [rw] error
  #   @return [String, nil]
  #
  # @!attribute [rw] exclusiveBytes
  #   @return [Integer, nil]
  #
  # @!attribute [rw] forFork
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] guestUser
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] orgId
  #   @return [String, nil]
  #
  # @!attribute [rw] publishedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] publisherLogin
  #   @return [String, nil]
  #
  # @!attribute [rw] rootOnly
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] rootSizeBytes
  #   @return [Integer, nil]
  #
  # @!attribute [rw] sizeLocked
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] sourceMachineId
  #   @return [String, nil]
  #
  # @!attribute [rw] sourceSnapshotSeq
  #   @return [Integer, nil]
  #
  # @!attribute [rw] status
  #   @return [String, nil]
  #
  # @!attribute [rw] template
  #   @return [Hash, nil]
  #
  # @!attribute [rw] visibility
  #   @return [String, nil]
  SnapshotListMatch = Struct.new(
    :createdAt,
    :dataSizeBytes,
    :defaultSpec,
    :description,
    :error,
    :exclusiveBytes,
    :forFork,
    :guestUser,
    :id,
    :name,
    :orgId,
    :publishedAt,
    :publisherLogin,
    :rootOnly,
    :rootSizeBytes,
    :sizeLocked,
    :sourceMachineId,
    :sourceSnapshotSeq,
    :status,
    :template,
    :visibility,
    keyword_init: true
  )

  # Request payload for Snapshot#create.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] description
  #   @return [String, nil]
  #
  # @!attribute [rw] forFork
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] rootOnly
  #   @return [Boolean, nil]
  SnapshotCreateData = Struct.new(
    :machine_id,
    :description,
    :forFork,
    :name,
    :rootOnly,
    keyword_init: true
  )

  # Request payload for Snapshot#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  SnapshotRemoveMatch = Struct.new(
    :id,
    keyword_init: true
  )

  # SshToken entity data model.
  #
  # @!attribute [rw] background
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] backgroundActive
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] command
  #   @return [String, nil]
  #
  # @!attribute [rw] createdAt
  #   @return [String, nil]
  #
  # @!attribute [rw] expiresAt
  #   @return [String, nil]
  #
  # @!attribute [rw] host
  #   @return [String, nil]
  #
  # @!attribute [rw] hostKeyFingerprint
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machineId
  #   @return [String, nil]
  #
  # @!attribute [rw] moshCommand
  #   @return [String, nil]
  #
  # @!attribute [rw] name
  #   @return [String]
  #
  # @!attribute [rw] noExpiry
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] port
  #   @return [Integer, nil]
  #
  # @!attribute [rw] revokedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] token
  #   @return [String, nil]
  #
  # @!attribute [rw] ttlSeconds
  #   @return [Integer, nil]
  SshToken = Struct.new(
    :background,
    :backgroundActive,
    :command,
    :createdAt,
    :expiresAt,
    :host,
    :hostKeyFingerprint,
    :id,
    :machineId,
    :moshCommand,
    :name,
    :noExpiry,
    :port,
    :revokedAt,
    :token,
    :ttlSeconds,
    keyword_init: true
  )

  # Request payload for SshToken#list.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  SshTokenListMatch = Struct.new(
    :machine_id,
    keyword_init: true
  )

  # Request payload for SshToken#create.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] background
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] name
  #   @return [String, nil]
  #
  # @!attribute [rw] noExpiry
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] ttlSeconds
  #   @return [Integer, nil]
  SshTokenCreateData = Struct.new(
    :machine_id,
    :background,
    :name,
    :noExpiry,
    :ttlSeconds,
    keyword_init: true
  )

  # Request payload for SshToken#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  SshTokenRemoveMatch = Struct.new(
    :id,
    :machine_id,
    keyword_init: true
  )

  # Template entity data model.
  #
  # @!attribute [rw] arch
  #   @return [String]
  #
  # @!attribute [rw] capabilities
  #   @return [Array, nil]
  #
  # @!attribute [rw] creatable
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] default
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] defaultSpec
  #   @return [Hash]
  #
  # @!attribute [rw] description
  #   @return [String, nil]
  #
  # @!attribute [rw] digest
  #   @return [String]
  #
  # @!attribute [rw] gpu
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] gpuMode
  #   @return [String, nil]
  #
  # @!attribute [rw] gpuTypes
  #   @return [Array, nil]
  #
  # @!attribute [rw] hidden
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] kernel
  #   @return [String, nil]
  #
  # @!attribute [rw] latest
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] minimumLease
  #   @return [Object, nil]
  #
  # @!attribute [rw] os
  #   @return [String, nil]
  #
  # @!attribute [rw] ownSize
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] pool
  #   @return [String, nil]
  #
  # @!attribute [rw] preboot
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] prebootSpecs
  #   @return [Array, nil]
  #
  # @!attribute [rw] restricted
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] runtime
  #   @return [Hash, nil]
  #
  # @!attribute [rw] sizes
  #   @return [Array, nil]
  #
  # @!attribute [rw] staged
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] version
  #   @return [String]
  Template = Struct.new(
    :arch,
    :capabilities,
    :creatable,
    :default,
    :defaultSpec,
    :description,
    :digest,
    :gpu,
    :gpuMode,
    :gpuTypes,
    :hidden,
    :id,
    :kernel,
    :latest,
    :minimumLease,
    :os,
    :ownSize,
    :pool,
    :preboot,
    :prebootSpecs,
    :restricted,
    :runtime,
    :sizes,
    :staged,
    :version,
    keyword_init: true
  )

  # Request payload for Template#list.
  #
  # @!attribute [rw] org_id
  #   @return [String, nil]
  TemplateListMatch = Struct.new(
    :org_id,
    keyword_init: true
  )

  # UploadUrl entity data model.
  #
  # @!attribute [rw] expiresAt
  #   @return [String]
  #
  # @!attribute [rw] expiresInSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] maxBytes
  #   @return [Integer]
  #
  # @!attribute [rw] method
  #   @return [String]
  #
  # @!attribute [rw] mode
  #   @return [String, nil]
  #
  # @!attribute [rw] parents
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] path
  #   @return [String]
  #
  # @!attribute [rw] url
  #   @return [String]
  UploadUrl = Struct.new(
    :expiresAt,
    :expiresInSeconds,
    :maxBytes,
    :method,
    :mode,
    :parents,
    :path,
    :url,
    keyword_init: true
  )

  # Request payload for UploadUrl#create.
  #
  # @!attribute [rw] machine_id
  #   @return [String]
  #
  # @!attribute [rw] expiresInSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] mode
  #   @return [String, nil]
  #
  # @!attribute [rw] parents
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] path
  #   @return [String]
  UploadUrlCreateData = Struct.new(
    :machine_id,
    :expiresInSeconds,
    :mode,
    :parents,
    :path,
    keyword_init: true
  )

  # Usage entity data model.
  #
  # @!attribute [rw] allocatedDiskGiB
  #   @return [Integer, nil]
  #
  # @!attribute [rw] computedAt
  #   @return [Object]
  #
  # @!attribute [rw] cost
  #   @return [Object, nil]
  #
  # @!attribute [rw] exclusiveBytes
  #   @return [Integer]
  #
  # @!attribute [rw] images
  #   @return [Integer]
  #
  # @!attribute [rw] limits
  #   @return [Hash]
  #
  # @!attribute [rw] logicalBytes
  #   @return [Integer]
  #
  # @!attribute [rw] machines
  #   @return [Integer]
  #
  # @!attribute [rw] org
  #   @return [Object, nil]
  #
  # @!attribute [rw] snapshots
  #   @return [Integer]
  #
  # @!attribute [rw] storage
  #   @return [Object, nil]
  #
  # @!attribute [rw] storedBytes
  #   @return [Integer]
  Usage = Struct.new(
    :allocatedDiskGiB,
    :computedAt,
    :cost,
    :exclusiveBytes,
    :images,
    :limits,
    :logicalBytes,
    :machines,
    :org,
    :snapshots,
    :storage,
    :storedBytes,
    keyword_init: true
  )

  # Request payload for Usage#load.
  #
  # @!attribute [rw] org
  #   @return [String, nil]
  UsageLoadMatch = Struct.new(
    :org,
    keyword_init: true
  )

  # UsageMachine entity data model.
  #
  # @!attribute [rw] computeUSD
  #   @return [Float]
  #
  # @!attribute [rw] deletedAt
  #   @return [String, nil]
  #
  # @!attribute [rw] diskGiBSeconds
  #   @return [Integer]
  #
  # @!attribute [rw] diskUSD
  #   @return [Float]
  #
  # @!attribute [rw] egressBytes
  #   @return [Integer]
  #
  # @!attribute [rw] egressUSD
  #   @return [Float]
  #
  # @!attribute [rw] free
  #   @return [Boolean]
  #
  # @!attribute [rw] gpuSeconds
  #   @return [Integer, nil]
  #
  # @!attribute [rw] gpuType
  #   @return [String, nil]
  #
  # @!attribute [rw] gpuUSD
  #   @return [Float, nil]
  #
  # @!attribute [rw] gpus
  #   @return [Integer, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] memGiBSeconds
  #   @return [Float]
  #
  # @!attribute [rw] metadata
  #   @return [Hash]
  #
  # @!attribute [rw] name
  #   @return [Object]
  #
  # @!attribute [rw] runningSeconds
  #   @return [Integer]
  #
  # @!attribute [rw] vcpuSeconds
  #   @return [Integer]
  UsageMachine = Struct.new(
    :computeUSD,
    :deletedAt,
    :diskGiBSeconds,
    :diskUSD,
    :egressBytes,
    :egressUSD,
    :free,
    :gpuSeconds,
    :gpuType,
    :gpuUSD,
    :gpus,
    :id,
    :memGiBSeconds,
    :metadata,
    :name,
    :runningSeconds,
    :vcpuSeconds,
    keyword_init: true
  )

  # Request payload for UsageMachine#list.
  #
  # @!attribute [rw] from
  #   @return [String, nil]
  #
  # @!attribute [rw] limit
  #   @return [Integer, nil]
  #
  # @!attribute [rw] metadata
  #   @return [Array, nil]
  #
  # @!attribute [rw] offset
  #   @return [Integer, nil]
  #
  # @!attribute [rw] order
  #   @return [String, nil]
  #
  # @!attribute [rw] org
  #   @return [String, nil]
  #
  # @!attribute [rw] q
  #   @return [String, nil]
  #
  # @!attribute [rw] sort
  #   @return [String, nil]
  #
  # @!attribute [rw] to
  #   @return [String, nil]
  UsageMachineListMatch = Struct.new(
    :from,
    :limit,
    :metadata,
    :offset,
    :order,
    :org,
    :q,
    :sort,
    :to,
    keyword_init: true
  )

  # Webhook entity data model.
  #
  # @!attribute [rw] createdAt
  #   @return [String]
  #
  # @!attribute [rw] description
  #   @return [String]
  #
  # @!attribute [rw] disabledReason
  #   @return [String, nil]
  #
  # @!attribute [rw] enabled
  #   @return [Boolean]
  #
  # @!attribute [rw] events
  #   @return [Array]
  #
  # @!attribute [rw] failingSince
  #   @return [String, nil]
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] orgId
  #   @return [String]
  #
  # @!attribute [rw] secret
  #   @return [String, nil]
  #
  # @!attribute [rw] updatedAt
  #   @return [String]
  #
  # @!attribute [rw] url
  #   @return [String]
  Webhook = Struct.new(
    :createdAt,
    :description,
    :disabledReason,
    :enabled,
    :events,
    :failingSince,
    :id,
    :orgId,
    :secret,
    :updatedAt,
    :url,
    keyword_init: true
  )

  # Request payload for Webhook#load.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  WebhookLoadMatch = Struct.new(
    :id,
    :org_id,
    keyword_init: true
  )

  # Request payload for Webhook#list.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  WebhookListMatch = Struct.new(
    :org_id,
    keyword_init: true
  )

  # Request payload for Webhook#create.
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] description
  #   @return [String, nil]
  #
  # @!attribute [rw] enabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] events
  #   @return [Array]
  #
  # @!attribute [rw] url
  #   @return [String]
  WebhookCreateData = Struct.new(
    :org_id,
    :description,
    :enabled,
    :events,
    :url,
    keyword_init: true
  )

  # Request payload for Webhook#update.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  #
  # @!attribute [rw] description
  #   @return [String, nil]
  #
  # @!attribute [rw] enabled
  #   @return [Boolean, nil]
  #
  # @!attribute [rw] events
  #   @return [Array, nil]
  #
  # @!attribute [rw] url
  #   @return [String, nil]
  WebhookUpdateData = Struct.new(
    :id,
    :org_id,
    :description,
    :enabled,
    :events,
    :url,
    keyword_init: true
  )

  # Request payload for Webhook#remove.
  #
  # @!attribute [rw] id
  #   @return [String]
  #
  # @!attribute [rw] org_id
  #   @return [String]
  WebhookRemoveMatch = Struct.new(
    :id,
    :org_id,
    keyword_init: true
  )

end
