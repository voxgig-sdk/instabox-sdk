// The entities the codec and binary suites drive, and their binary handles; generated per model.

import Foundation

@testable import InstaboxSdk

enum CodecEntities {
  // An entity's binary handle, whatever the entity's class.
  struct AnyHandle {
    let bytes: (VMap?, VMap?) throws -> Data
    let put: (Any, VMap?, VMap?) throws -> InstaboxEntityBase
    let stream: (VMap?, VMap?) throws -> BinaryReadStream
    let pipe: (Any, VMap?, VMap?) throws -> InstaboxEntityBase
    let save: (String, VMap?, VMap?) throws -> InstaboxEntityBase
    let saveInto: (String, VMap?, VMap?) throws -> InstaboxEntityBase
    let info: () throws -> VMap?
    let token: () throws -> VMap?
  }

  // An upload session entity's send(), token() and resume().
  struct AnySession {
    let send: (Any, VMap?, VMap?) throws -> InstaboxEntityBase
    let token: () throws -> VMap
    let resume: (VMap) throws -> InstaboxEntityBase
  }

  static let entities: [String: (InstaboxSDK) -> InstaboxEntityBase] = [
    "activity_lease": { $0.ActivityLease() },
    "app": { $0.App() },
    "app_template": { $0.AppTemplate() },
    "delivery": { $0.Delivery() },
    "exec_history_entry": { $0.ExecHistoryEntry() },
    "export": { $0.Export() },
    "export_source": { $0.ExportSource() },
    "feedback_report": { $0.FeedbackReport() },
    "file": { $0.File() },
    "github_job": { $0.GithubJob() },
    "github_job_stat": { $0.GithubJobStat() },
    "gpu_queue": { $0.GpuQueue() },
    "identity": { $0.Identity() },
    "invite": { $0.Invite() },
    "invite_code": { $0.InviteCode() },
    "mac_queue": { $0.MacQueue() },
    "machine": { $0.Machine() },
    "machine_identity": { $0.MachineIdentity() },
    "machine_log": { $0.MachineLog() },
    "machine_metric": { $0.MachineMetric() },
    "machine_secret": { $0.MachineSecret() },
    "machine_vault": { $0.MachineVault() },
    "me": { $0.Me() },
    "member": { $0.Member() },
    "oom_claim": { $0.OomClaim() },
    "operation": { $0.Operation() },
    "org": { $0.Org() },
    "port": { $0.Port() },
    "process": { $0.Process() },
    "secret": { $0.Secret() },
    "secret_import": { $0.SecretImport() },
    "snapshot": { $0.Snapshot() },
    "ssh_token": { $0.SshToken() },
    "template": { $0.Template() },
    "upload_url": { $0.UploadUrl() },
    "usage": { $0.Usage() },
    "usage_machine": { $0.UsageMachine() },
    "webhook": { $0.Webhook() },
  ]

  static func handle(_ entity: InstaboxEntityBase, _ slot: String?) -> AnyHandle? {
    if let ent = entity as? ExportEntity {
      let handle = ent.binary(slot ?? "")
      return AnyHandle(
        bytes: { try handle.bytes($0, $1) },
        put: { try handle.put($0, $1, $2) as InstaboxEntityBase },
        stream: { try handle.stream($0, $1) },
        pipe: { try handle.pipe($0, $1, $2) as InstaboxEntityBase },
        save: { try handle.save($0, $1, $2) as InstaboxEntityBase },
        saveInto: { try handle.saveInto($0, $1, $2) as InstaboxEntityBase },
        info: { try handle.info() },
        token: { try handle.token() })
    }
    return nil
  }

  static func session(_ entity: InstaboxEntityBase) -> AnySession? {
    return nil
  }
}
