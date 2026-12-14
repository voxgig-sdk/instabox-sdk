// Export entity client for the Instabox SDK.

import Foundation

public final class ExportEntity: InstaboxEntityBase {
  public init(_ client: InstaboxSDK, _ entopts: VMap? = nil) {
    super.init(client, entopts, "export")
  }

  public override func make() -> Entity {
    return ExportEntity(client, cloneOpts())
  }

  public enum BinarySlot {
    public static let download = "download"
  }
  
  private static let binarySlots: [String: BinaryHandle<ExportEntity>.Slot] = [
    "download": (action: "download", read: "load", write: nil),
  ]
  
  // An entity's bytes never enter its data: they are reached by slot.
  public func binary(_ slot: String) -> BinaryHandle<ExportEntity> {
    return BinaryHandle<ExportEntity>(self, entctx, ExportEntity.binarySlots, slot)
  }


  public override func load(_ reqmatch: VMap?, _ ctrl: VMap?) throws -> Value {
    var ctxmap: [String: Any?] = ["opname": "load", "match": match, "data": data.asMap ?? VMap()]
    if let ctrl = ctrl { ctxmap["ctrl"] = ctrl }
    if let reqmatch = reqmatch { ctxmap["reqmatch"] = reqmatch }
    let ctx = utility.makeContext(ctxmap, entctx)
  
    return try runOp(ctx) {
      if let result = ctx.result {
        if let rm = result.resmatch { self.match = rm }
        if !isNil(result.resdata) {
          self.data = .map(clone(result.resdata).asMap ?? VMap())
        }
      }
    }
  }

  // (list not defined by this API - base class throws unsupportedOp)

  public override func create(_ reqdata: VMap?, _ ctrl: VMap?) throws -> Value {
    var ctxmap: [String: Any?] = ["opname": "create", "match": match, "data": data.asMap ?? VMap()]
    if let ctrl = ctrl { ctxmap["ctrl"] = ctrl }
    if let reqdata = reqdata { ctxmap["reqdata"] = reqdata }
    let ctx = utility.makeContext(ctxmap, entctx)
  
    return try runOp(ctx) {
      if let result = ctx.result {
        if !isNil(result.resdata) {
          self.data = .map(clone(result.resdata).asMap ?? VMap())
        }
      }
    }
  }

  // (update not defined by this API - base class throws unsupportedOp)

  // (patch not defined by this API - base class throws unsupportedOp)

  // (remove not defined by this API - base class throws unsupportedOp)
}
