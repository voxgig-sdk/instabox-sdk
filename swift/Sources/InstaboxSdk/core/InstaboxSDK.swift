// Instabox SDK client.
//
// SDK TYPES ARE MODULE-QUALIFIED IN THIS FILE (`InstaboxSdk.VMap`, not
// `VMap`), and only in this file. MainEntity_swift emits one accessor PER
// ENTITY into this class body, named after the entity - `Utility()`,
// `Spec()`, `Value()` for an API with entities of those names - and inside
// a class body a METHOD of that name shadows the TYPE for every unqualified
// use: `utility = Utility()` then reads as a call to the accessor, and
// `-> Utility` as a return type that does not exist. The entity TYPE is
// already renamed on such a collision (swiftSafeTypeName), but the accessor
// keeps the entity's own name, which is the public API. Qualifying by
// module - the generated module is <Name>Sdk, so `InstaboxSdk.` lands as
// `<Name>Sdk.` - is the one spelling a method cannot shadow. The shared
// fixture's `utility` entity is what found this; every other swift file is
// outside this class and unaffected.

import Foundation

public final class InstaboxSDK {
  public var mode = "live"
  private var options: InstaboxSdk.VMap = InstaboxSdk.VMap()
  private let utility: InstaboxSdk.Utility
  public var features: [BaseFeature] = []
  private var rootctx: InstaboxSdk.Context!
  // The active binary feature, set by its initFeature.
  var binaryTransfers: InstaboxSdk.BinaryTransfers? = nil
  // A signing feature's signer, which the base transport asks to sign each
  // redirect hop it follows itself.
  public var signer: ((InstaboxSdk.Context, String, InstaboxSdk.VMap) throws -> InstaboxSdk.VMap)?

  public init(_ optionsIn: InstaboxSdk.VMap? = nil) {
    utility = InstaboxSdk.Utility()

    // The process-wide config (sdkgen rung L2): read-only on the request path,
    // so every client shares one rather than rebuilding it.
    let config = SdkConfig.sharedConfig()

    var ctxmap: [String: Any?] = [
      "client": self,
      "utility": utility,
      "config": config,
      "shared": InstaboxSdk.VMap(),
    ]
    if let o = optionsIn { ctxmap["options"] = o }

    rootctx = utility.makeContext(ctxmap, nil)

    options = utility.makeOptions(rootctx)

    if gpath(options, "feature", "test", "active") == .bool(true) {
      mode = "test"
    }

    rootctx.options = options

    // Add features in the resolved order (makeOptions puts an explicit list
    // order first, else defaults to test-first). Ordering matters: the `test`
    // feature installs the base mock transport and the features whose model
    // declares `transport: 'wrap'` wrap whatever is current, so `test`
    // must be added before them to sit at the base of the chain.
    let featureOpts = gp(options, "feature").asMap ?? InstaboxSdk.VMap()
    func active(_ fname: String) -> Bool {
      gp(featureOpts, fname).asMap?.entries["active"]?.asBool == true
    }
    let extend: [BaseFeature] = (gp(options, "extend").asList?.items ?? [])
      .compactMap { $0.asNative as? BaseFeature }
    var placed: [BaseFeature] = []
    if let featureOrder = gpath(options, "__derived__", "featureorder").asList {
      for fnameVal in featureOrder.items {
        let fname = fnameVal.asString ?? ""
        if fname == "" || !active(fname) {
          continue
        }
        let gen = SdkConfig.makeFeature(fname)
        // An active name with no generated class is legal when an
        // extend-supplied instance carries that name (station's adopt
        // path): the instance takes the slot the order gives its name.
        if gen.getName() != fname, let carried = extend.first(where: { $0.getName() == fname }) {
          placed.append(carried)
          utility.featureAdd(rootctx, carried)
        } else {
          utility.featureAdd(rootctx, gen)
        }
      }
    }

    // An extend feature is active by its option, else by its own flag.
    func extActive(_ feat: BaseFeature) -> Bool {
      gp(featureOpts, feat.getName()).asMap?.entries["active"]?.asBool ?? feat.getActive()
    }
    for feat in extend where !placed.contains(where: { $0 === feat }) && extActive(feat) {
      utility.featureAdd(rootctx, feat)
    }

    // A signer wraps the base transport wherever it sits in the order: it
    // inits after the last base feature and before every wrapping one.
    func role(_ f: BaseFeature) -> String {
      gpath(config, "feature", f.getName(), "transport").asString ?? ""
    }
    let rest = features.filter { "sign" != role($0) }
    let at = (rest.lastIndex { "base" == role($0) } ?? -1) + 1
    let signers = features.filter { "sign" == role($0) }
    for f in Array(rest[..<at]) + signers + Array(rest[at...]) {
      utility.featureInit(rootctx, f)
    }

    utility.featureHook(rootctx, "PostConstruct")
  }

  public func optionsMap() -> InstaboxSdk.VMap {
    return clone(.map(options)).asMap ?? InstaboxSdk.VMap()
  }

  public func getUtility() -> InstaboxSdk.Utility {
    return InstaboxSdk.Utility.copy(utility)
  }

  public func getRootCtx() -> InstaboxSdk.Context {
    return rootctx
  }

  public func prepare(_ fetchargsIn: InstaboxSdk.VMap?) throws -> InstaboxSdk.VMap {
    let utility = self.utility

    let fetchargs = fetchargsIn ?? InstaboxSdk.VMap()

    let ctrl = gp(fetchargs, "ctrl").asMap ?? InstaboxSdk.VMap()

    let ctx = utility.makeContext(["opname": "prepare", "ctrl": ctrl], rootctx)

    let options = self.options

    let path = gp(fetchargs, "path").asString ?? ""
    var method = gp(fetchargs, "method").asString ?? ""
    if method == "" { method = "GET" }
    method = method.uppercased()

    if !allowed(gpath(options, "allow", "method"), method) {
      throw ctx.makeError("spec_method_allow",
        "Method \"\(method)\" not allowed by SDK option allow.method value: \""
          + (gpath(options, "allow", "method").asString ?? "") + "\"")
    }

    let pathParams = directParams(ctx, path, gp(fetchargs, "params").asMap)
    let query = gp(fetchargs, "query").asMap ?? InstaboxSdk.VMap()

    let headers = utility.prepareHeaders(ctx)

    let basev = gp(options, "base").asString ?? ""
    let prefix = gp(options, "prefix").asString ?? ""
    let suffix = gp(options, "suffix").asString ?? ""

    let specmap = InstaboxSdk.VMap()
    specmap.entries["base"] = .string(basev)
    specmap.entries["prefix"] = .string(prefix)
    specmap.entries["suffix"] = .string(suffix)
    specmap.entries["path"] = .string(path)
    specmap.entries["method"] = .string(method)
    specmap.entries["params"] = .map(pathParams)
    specmap.entries["query"] = .map(query)
    specmap.entries["headers"] = .map(headers)
    specmap.entries["body"] = gp(fetchargs, "body")
    specmap.entries["step"] = .string("start")
    ctx.spec = InstaboxSdk.Spec(specmap)

    // Merge user-provided headers.
    if let uhm = gp(fetchargs, "headers").asMap {
      for (k, v) in uhm.entries {
        ctx.spec!.headers.entries[k] = v
      }
    }

    // A raw request has no point to declare its response type, so it asks
    // for the JSON it reads: an API that negotiates on Accept otherwise
    // answers in its own default format. A caller's own accept wins.
    if !ctx.spec!.headers.entries.keys.contains(where: { $0.lowercased() == "accept" }) {
      ctx.spec!.headers.entries["accept"] = .string("application/json")
    }

    _ = try utility.prepareAuth(ctx)

    return try utility.makeFetchDef(ctx)
  }

  // Raw endpoint access is operator-controllable, like every entity op.
  // Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
  // either one reaches the same endpoint.
  public func direct(_ fetchargsIn: InstaboxSdk.VMap?) -> InstaboxSdk.VMap {
    if !opAllowed("direct") {
      return opDenied("direct")
    }

    return rawRequest(fetchargsIn)
  }

  // Is this raw-access op permitted by the SDK's allow.op option?
  private func opAllowed(_ op: String) -> Bool {
    return allowed(gpath(options, "allow", "op"), op)
  }

  private func opDenied(_ op: String) -> InstaboxSdk.VMap {
    let allow = gpath(options, "allow", "op").asString ?? ""
    let r = InstaboxSdk.VMap()
    r.entries["ok"] = .bool(false)
    r.entries["err"] = .nat(InstaboxError(
      op + "_allow",
      "InstaboxSDK: \(op): operation not allowed by SDK option "
        + "allow.op value: \"\(allow)\"", nil))
    return r
  }

  // Ungated request path shared by direct and graphql, each of which checks
  // its own allow.op token first. Private, rather than a flag on fetchargs:
  // a caller-supplied marker would let anyone opt straight back out of the
  // gate by passing it.
  private func rawRequest(_ fetchargsIn: InstaboxSdk.VMap?) -> InstaboxSdk.VMap {
    let utility = self.utility

    // The error is returned rather than passed through makeError, so it is
    // cleaned here.
    let fetchdef: InstaboxSdk.VMap
    do {
      fetchdef = try prepare(fetchargsIn)
    } catch {
      let r = InstaboxSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = utility.clean(rootctx, .nat(error))
      return r
    }

    let fetchargs = fetchargsIn ?? InstaboxSdk.VMap()
    let ctrl = gp(fetchargs, "ctrl").asMap ?? InstaboxSdk.VMap()

    let ctx = utility.makeContext(["opname": "direct", "ctrl": ctrl], rootctx)

    let url = gp(fetchdef, "url").asString ?? ""

    let fetched: InstaboxSdk.Value
    do {
      fetched = try utility.fetcher(ctx, url, fetchdef)
    } catch {
      let r = InstaboxSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = utility.clean(ctx, .nat(error))
      return r
    }

    if isNil(fetched) {
      let r = InstaboxSdk.VMap()
      r.entries["ok"] = .bool(false)
      r.entries["err"] = .nat(ctx.makeError("direct_no_response", "response: undefined"))
      return r
    }

    if let fm = fetched.asMap {
      let status = toInt(gp(fm, "status"))
      let headers = gp(fm, "headers")

      // No-body responses (204, 304) and explicit zero content-length must
      // skip JSON parsing.
      var contentLength = ""
      if let hm = headers.asMap, let cl = hm.entries["content-length"], !isNil(cl) {
        contentLength = stringify(cl)
      }
      let noBody = status == 204 || status == 304 || contentLength == "0"

      var jsonData: InstaboxSdk.Value = .noval
      if !noBody, let jf = gp(fm, "json").asNative as? InstaboxSdk.NativeCall0 {
        jsonData = jf()
      }

      var bodyErr: Swift.Error? = nil
      if !noBody, gp(fm, "unreadable") == .bool(true) {
        var failed: Swift.Error? = nil
        if status < 200 || status >= 300 {
          failed = ctx.makeError(
            "request_status", "request: \(status): \(gp(fm, "statusText").asString ?? "")")
        }
        bodyErr = InstaboxSdk.Response.unreadableBody(
          ctx, status, headers, gp(fm, "body"), gp(fetchdef, "headers"), failed)
      }

      let r = InstaboxSdk.VMap()
      r.entries["ok"] = .bool(bodyErr == nil && status >= 200 && status < 300)
      r.entries["status"] = .int(Int64(status))
      r.entries["headers"] = headers
      r.entries["data"] = jsonData
      // Bytes are not text: decoding them would invent characters.
      let textv: String? = noBody ? "" : gp(fm, "body").asString
      if let text = textv,
        !InstaboxSdk.Response.isBinary(nil, InstaboxSdk.Response.headerValue(headers, "content-type"))
      {
        r.entries["text"] = .string(text)
      }
      if let bodyErr = bodyErr {
        r.entries["err"] = utility.clean(ctx, .nat(bodyErr))
      }
      return r
    }

    let r = InstaboxSdk.VMap()
    r.entries["ok"] = .bool(false)
    r.entries["err"] = .nat(ctx.makeError("direct_invalid", "invalid response type"))
    return r
  }

  // Raw GraphQL access: the pressure valve that makes the generated surface's
  // deliberate omissions (per-call selection sets, typed filter builders,
  // batching, subscriptions) livable — the whole schema stays reachable.
  //
  // Thin wrapper over the same prepare/fetch path direct uses, with the one
  // thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP 200
  // as a top-level `errors` array, so status alone would report a failed
  // query as ok.
  //
  // NOTE: like direct, this bypasses the feature pipeline: no feature
  // hook runs on this path.
  public func graphql(
    _ query: String, _ variables: InstaboxSdk.VMap? = nil, _ ctrl: InstaboxSdk.VMap? = nil
  ) -> InstaboxSdk.VMap {
    if !opAllowed("graphql") {
      return opDenied("graphql")
    }

    let headers = InstaboxSdk.VMap()
    headers.entries["content-type"] = .string("application/json")

    let body = InstaboxSdk.VMap()
    body.entries["query"] = .string(query)
    body.entries["variables"] = .map(variables ?? InstaboxSdk.VMap())

    let fetchargs = InstaboxSdk.VMap()
    fetchargs.entries["method"] = .string("POST")
    fetchargs.entries["headers"] = .map(headers)
    fetchargs.entries["body"] = .map(body)
    fetchargs.entries["ctrl"] = .map(ctrl ?? InstaboxSdk.VMap())

    let res = rawRequest(fetchargs)

    // Errors are read BEFORE any status check: a GraphQL parse or validation
    // failure comes back as HTTP 400 carrying the standard { errors: [...] }
    // body, and the raw path represents a non-2xx as ok:false with no err —
    // so returning early on status would discard the server's own
    // diagnostics, which are the only useful part of that response.
    guard let errors = gp(gp(.map(res), "data"), "errors").asList,
          !errors.items.isEmpty else {
      return res
    }

    var msg = gp(errors.items[0], "message").asString ?? ""
    if msg.isEmpty { msg = "graphql error" }

    res.entries["ok"] = .bool(false)
    res.entries["err"] = .nat(InstaboxError(
      "graphql_error", "InstaboxSDK: graphql: " + msg, nil))
    res.entries["graphql"] = .list(errors)

    return res
  }


  // ActivityLease returns a ActivityLease entity bound to this client.
  // Idiomatic usage: try client.ActivityLease().list(nil) or
  // try client.ActivityLease().load(vm(("id", .string("..."))), nil).
  public func ActivityLease(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return ActivityLeaseEntity(self, entopts)
  }

  // App returns a App entity bound to this client.
  // Idiomatic usage: try client.App().list(nil) or
  // try client.App().load(vm(("id", .string("..."))), nil).
  public func App(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return AppEntity(self, entopts)
  }

  // AppTemplate returns a AppTemplate entity bound to this client.
  // Idiomatic usage: try client.AppTemplate().list(nil) or
  // try client.AppTemplate().load(vm(("id", .string("..."))), nil).
  public func AppTemplate(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return AppTemplateEntity(self, entopts)
  }

  // Delivery returns a Delivery entity bound to this client.
  // Idiomatic usage: try client.Delivery().list(nil) or
  // try client.Delivery().load(vm(("id", .string("..."))), nil).
  public func Delivery(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return DeliveryEntity(self, entopts)
  }

  // ExecHistoryEntry returns a ExecHistoryEntry entity bound to this client.
  // Idiomatic usage: try client.ExecHistoryEntry().list(nil) or
  // try client.ExecHistoryEntry().load(vm(("id", .string("..."))), nil).
  public func ExecHistoryEntry(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return ExecHistoryEntryEntity(self, entopts)
  }

  // Export returns a Export entity bound to this client.
  // Idiomatic usage: try client.Export().list(nil) or
  // try client.Export().load(vm(("id", .string("..."))), nil).
  public func Export(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return ExportEntity(self, entopts)
  }

  // ExportSource returns a ExportSource entity bound to this client.
  // Idiomatic usage: try client.ExportSource().list(nil) or
  // try client.ExportSource().load(vm(("id", .string("..."))), nil).
  public func ExportSource(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return ExportSourceEntity(self, entopts)
  }

  // FeedbackReport returns a FeedbackReport entity bound to this client.
  // Idiomatic usage: try client.FeedbackReport().list(nil) or
  // try client.FeedbackReport().load(vm(("id", .string("..."))), nil).
  public func FeedbackReport(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return FeedbackReportEntity(self, entopts)
  }

  // File returns a File entity bound to this client.
  // Idiomatic usage: try client.File().list(nil) or
  // try client.File().load(vm(("id", .string("..."))), nil).
  public func File(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return FileEntity(self, entopts)
  }

  // GithubJob returns a GithubJob entity bound to this client.
  // Idiomatic usage: try client.GithubJob().list(nil) or
  // try client.GithubJob().load(vm(("id", .string("..."))), nil).
  public func GithubJob(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return GithubJobEntity(self, entopts)
  }

  // GithubJobStat returns a GithubJobStat entity bound to this client.
  // Idiomatic usage: try client.GithubJobStat().list(nil) or
  // try client.GithubJobStat().load(vm(("id", .string("..."))), nil).
  public func GithubJobStat(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return GithubJobStatEntity(self, entopts)
  }

  // GpuQueue returns a GpuQueue entity bound to this client.
  // Idiomatic usage: try client.GpuQueue().list(nil) or
  // try client.GpuQueue().load(vm(("id", .string("..."))), nil).
  public func GpuQueue(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return GpuQueueEntity(self, entopts)
  }

  // Identity returns a Identity entity bound to this client.
  // Idiomatic usage: try client.Identity().list(nil) or
  // try client.Identity().load(vm(("id", .string("..."))), nil).
  public func Identity(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return IdentityEntity(self, entopts)
  }

  // Invite returns a Invite entity bound to this client.
  // Idiomatic usage: try client.Invite().list(nil) or
  // try client.Invite().load(vm(("id", .string("..."))), nil).
  public func Invite(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return InviteEntity(self, entopts)
  }

  // InviteCode returns a InviteCode entity bound to this client.
  // Idiomatic usage: try client.InviteCode().list(nil) or
  // try client.InviteCode().load(vm(("id", .string("..."))), nil).
  public func InviteCode(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return InviteCodeEntity(self, entopts)
  }

  // MacQueue returns a MacQueue entity bound to this client.
  // Idiomatic usage: try client.MacQueue().list(nil) or
  // try client.MacQueue().load(vm(("id", .string("..."))), nil).
  public func MacQueue(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MacQueueEntity(self, entopts)
  }

  // Machine returns a Machine entity bound to this client.
  // Idiomatic usage: try client.Machine().list(nil) or
  // try client.Machine().load(vm(("id", .string("..."))), nil).
  public func Machine(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MachineEntity(self, entopts)
  }

  // MachineIdentity returns a MachineIdentity entity bound to this client.
  // Idiomatic usage: try client.MachineIdentity().list(nil) or
  // try client.MachineIdentity().load(vm(("id", .string("..."))), nil).
  public func MachineIdentity(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MachineIdentityEntity(self, entopts)
  }

  // MachineLog returns a MachineLog entity bound to this client.
  // Idiomatic usage: try client.MachineLog().list(nil) or
  // try client.MachineLog().load(vm(("id", .string("..."))), nil).
  public func MachineLog(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MachineLogEntity(self, entopts)
  }

  // MachineMetric returns a MachineMetric entity bound to this client.
  // Idiomatic usage: try client.MachineMetric().list(nil) or
  // try client.MachineMetric().load(vm(("id", .string("..."))), nil).
  public func MachineMetric(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MachineMetricEntity(self, entopts)
  }

  // MachineSecret returns a MachineSecret entity bound to this client.
  // Idiomatic usage: try client.MachineSecret().list(nil) or
  // try client.MachineSecret().load(vm(("id", .string("..."))), nil).
  public func MachineSecret(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MachineSecretEntity(self, entopts)
  }

  // MachineVault returns a MachineVault entity bound to this client.
  // Idiomatic usage: try client.MachineVault().list(nil) or
  // try client.MachineVault().load(vm(("id", .string("..."))), nil).
  public func MachineVault(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MachineVaultEntity(self, entopts)
  }

  // Me returns a Me entity bound to this client.
  // Idiomatic usage: try client.Me().list(nil) or
  // try client.Me().load(vm(("id", .string("..."))), nil).
  public func Me(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MeEntity(self, entopts)
  }

  // Member returns a Member entity bound to this client.
  // Idiomatic usage: try client.Member().list(nil) or
  // try client.Member().load(vm(("id", .string("..."))), nil).
  public func Member(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return MemberEntity(self, entopts)
  }

  // OomClaim returns a OomClaim entity bound to this client.
  // Idiomatic usage: try client.OomClaim().list(nil) or
  // try client.OomClaim().load(vm(("id", .string("..."))), nil).
  public func OomClaim(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return OomClaimEntity(self, entopts)
  }

  // Operation returns a Operation entity bound to this client.
  // Idiomatic usage: try client.Operation().list(nil) or
  // try client.Operation().load(vm(("id", .string("..."))), nil).
  public func Operation(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return OperationEntity(self, entopts)
  }

  // Org returns a Org entity bound to this client.
  // Idiomatic usage: try client.Org().list(nil) or
  // try client.Org().load(vm(("id", .string("..."))), nil).
  public func Org(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return OrgEntity(self, entopts)
  }

  // Port returns a Port entity bound to this client.
  // Idiomatic usage: try client.Port().list(nil) or
  // try client.Port().load(vm(("id", .string("..."))), nil).
  public func Port(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return PortEntity(self, entopts)
  }

  // Process returns a Process entity bound to this client.
  // Idiomatic usage: try client.Process().list(nil) or
  // try client.Process().load(vm(("id", .string("..."))), nil).
  public func Process(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return ProcessEntity(self, entopts)
  }

  // Secret returns a Secret entity bound to this client.
  // Idiomatic usage: try client.Secret().list(nil) or
  // try client.Secret().load(vm(("id", .string("..."))), nil).
  public func Secret(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return SecretEntity(self, entopts)
  }

  // SecretImport returns a SecretImport entity bound to this client.
  // Idiomatic usage: try client.SecretImport().list(nil) or
  // try client.SecretImport().load(vm(("id", .string("..."))), nil).
  public func SecretImport(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return SecretImportEntity(self, entopts)
  }

  // Snapshot returns a Snapshot entity bound to this client.
  // Idiomatic usage: try client.Snapshot().list(nil) or
  // try client.Snapshot().load(vm(("id", .string("..."))), nil).
  public func Snapshot(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return SnapshotEntity(self, entopts)
  }

  // SshToken returns a SshToken entity bound to this client.
  // Idiomatic usage: try client.SshToken().list(nil) or
  // try client.SshToken().load(vm(("id", .string("..."))), nil).
  public func SshToken(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return SshTokenEntity(self, entopts)
  }

  // Template returns a Template entity bound to this client.
  // Idiomatic usage: try client.Template().list(nil) or
  // try client.Template().load(vm(("id", .string("..."))), nil).
  public func Template(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return TemplateEntity(self, entopts)
  }

  // UploadUrl returns a UploadUrl entity bound to this client.
  // Idiomatic usage: try client.UploadUrl().list(nil) or
  // try client.UploadUrl().load(vm(("id", .string("..."))), nil).
  public func UploadUrl(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return UploadUrlEntity(self, entopts)
  }

  // Usage returns a Usage entity bound to this client.
  // Idiomatic usage: try client.Usage().list(nil) or
  // try client.Usage().load(vm(("id", .string("..."))), nil).
  public func Usage(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return UsageEntity(self, entopts)
  }

  // UsageMachine returns a UsageMachine entity bound to this client.
  // Idiomatic usage: try client.UsageMachine().list(nil) or
  // try client.UsageMachine().load(vm(("id", .string("..."))), nil).
  public func UsageMachine(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return UsageMachineEntity(self, entopts)
  }

  // Webhook returns a Webhook entity bound to this client.
  // Idiomatic usage: try client.Webhook().list(nil) or
  // try client.Webhook().load(vm(("id", .string("..."))), nil).
  public func Webhook(_ entopts: VMap? = nil) -> InstaboxEntityBase {
    return WebhookEntity(self, entopts)
  }


  public static func testSDK(_ testoptsIn: InstaboxSdk.VMap?, _ sdkoptsIn: InstaboxSdk.VMap?) -> InstaboxSDK {
    let sdkopts = clone(.map(sdkoptsIn ?? InstaboxSdk.VMap())).asMap ?? InstaboxSdk.VMap()

    let testopts = clone(.map(testoptsIn ?? InstaboxSdk.VMap())).asMap ?? InstaboxSdk.VMap()
    testopts.entries["active"] = .bool(true)

    _ = try? setpath(.map(sdkopts), jtp("feature", "test"), .map(testopts))

    let sdk = InstaboxSDK(sdkopts)
    sdk.mode = "test"
    return sdk
  }
}

// The client holds the credential in its options. Its default prints name
// it and nothing more, and its mirror - which `dump` and a structured
// logger walk, private stored properties included - shows only the mode
// and the feature names.
extension InstaboxSDK: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
  public var description: Swift.String { "InstaboxSDK" }
  public var debugDescription: Swift.String { "InstaboxSDK(mode: " + mode + ")" }
  public var customMirror: Swift.Mirror {
    Swift.Mirror(self, children: ["mode": mode, "features": features.map { $0.getName() }])
  }
}
