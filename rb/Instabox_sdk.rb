# Instabox SDK

require_relative 'utility/struct/voxgig_struct'
require_relative 'core/utility_type'
require_relative 'core/spec'
require_relative 'core/helpers'

# Load utility registration
require_relative 'utility/register'
require_relative 'utility/binary'

# Load config and features
require_relative 'config'
require_relative 'feature/base_feature'
require_relative 'features'

# Load typed models (Struct value objects).
require_relative 'Instabox_types'


class InstaboxSDK
  attr_accessor :mode, :features, :options

  def initialize(options = {})
    @mode = "live"
    @features = []
    @options = nil

    utility = InstaboxUtility.new
    @_utility = utility

    config = InstaboxConfig.shared_config

    @_rootctx = utility.make_context.call({
      "client" => self,
      "utility" => utility,
      "config" => config,
      "options" => options || {},
      "shared" => {},
    }, nil)

    @options = utility.make_options.call(@_rootctx)

    if InstaboxStruct.getpath(@options, "feature.test.active") == true
      @mode = "test"
    end

    @_rootctx.options = @options

    # Add features in the resolved order (make_options puts an explicit array
    # order first, else defaults to test-first). Ordering matters: the `test`
    # feature installs the base mock transport and the features whose model
    # declares `transport: 'wrap'` wrap whatever is current, so `test`
    # must be added before them to sit at the base of the chain.
    feature_opts = InstaboxHelpers.to_map(InstaboxStruct.getprop(@options, "feature"))
    active = lambda do |fname|
      fopts = feature_opts && InstaboxHelpers.to_map(feature_opts[fname])
      !fopts.nil? && fopts["active"] == true
    end
    extend_val = InstaboxStruct.getprop(@options, "extend")
    extend_list = (extend_val.is_a?(Array) ? extend_val : []).select { |f| f.respond_to?(:get_name) }
    placed = []
    if feature_opts
      featureorder = InstaboxStruct.getpath(@options, "__derived__.featureorder")
      if featureorder.is_a?(Array)
        featureorder.each do |fname|
          next unless active.call(fname)
          gen = InstaboxFeatures.make_feature(fname)
          # An active name with no generated class is legal when an
          # extend-supplied instance carries that name (station's adopt
          # path): the instance takes the slot the order gives its name.
          carried = gen.get_name == fname ? nil : extend_list.find { |f| f.get_name == fname }
          if carried
            placed << carried
            utility.feature_add.call(@_rootctx, carried)
          else
            utility.feature_add.call(@_rootctx, gen)
          end
        end
      end
    end

    # An extend feature is active by its option, else by its own flag.
    ext_active = lambda do |f|
      fopts = feature_opts && InstaboxHelpers.to_map(feature_opts[f.get_name])
      next fopts["active"] == true if fopts && !fopts["active"].nil?
      f.respond_to?(:get_active) && f.get_active == true
    end
    extend_list.each do |f|
      next if placed.any? { |p| p.equal?(f) } || !ext_active.call(f)
      utility.feature_add.call(@_rootctx, f)
    end

    # A signer wraps the base transport wherever it sits in the order: it
    # inits after the last base feature and before every wrapping one.
    role = ->(f) {
      name = f.respond_to?(:get_name) ? f.get_name : nil
      name.nil? ? nil : InstaboxStruct.getpath(config, ["feature", name, "transport"])
    }
    rest = @features.reject { |f| role.(f) == "sign" }
    last = rest.rindex { |f| role.(f) == "base" }
    at = last.nil? ? 0 : last + 1
    signers = @features.select { |f| role.(f) == "sign" }
    (rest[0...at] + signers + rest[at..]).each do |f|
      utility.feature_init.call(@_rootctx, f)
    end

    utility.feature_hook.call(@_rootctx, "PostConstruct")
  end

  def options_map
    out = InstaboxStruct.clone(@options)
    out.is_a?(Hash) ? out : {}
  end

  def get_utility
    InstaboxUtility.copy(@_utility)
  end

  def get_root_ctx
    @_rootctx
  end

  # The active binary feature, set by its init; nil without it.
  attr_accessor :_binary

  # Builds the file sources a binary field or a raw body takes.
  def binary
    @binary ||= InstaboxBinaryMaker.new(self)
  end

  # The options and the root context both hold the credential, so the
  # client's printed form is its name alone; `options_map` is the
  # documented way to read them back.
  def to_s
    "Instabox " + InstaboxStruct.jsonify({ "name" => "Instabox" })
  end

  def inspect
    to_s
  end

  def prepare(fetchargs = {})
    utility = @_utility
    fetchargs ||= {}

    ctrl = InstaboxHelpers.to_map(InstaboxStruct.getprop(fetchargs, "ctrl")) || {}

    ctx = utility.make_context.call({
      "opname" => "prepare",
      "ctrl" => ctrl,
    }, @_rootctx)

    opts = @options
    path = InstaboxStruct.getprop(fetchargs, "path") || ""
    path = "" unless path.is_a?(String)
    method_val = InstaboxStruct.getprop(fetchargs, "method") || "GET"
    method_val = "GET" unless method_val.is_a?(String) && "" != method_val
    method_val = method_val.upcase
    allow_method = InstaboxStruct.getpath(opts, "allow.method")
    unless InstaboxUtilities.allowed(allow_method, method_val)
      raise ctx.make_error("spec_method_allow",
        "Method \"#{method_val}\" not allowed by SDK option allow.method value: \"#{allow_method}\"")
    end
    params = InstaboxUtilities.direct_params(ctx, path,
      InstaboxHelpers.to_map(InstaboxStruct.getprop(fetchargs, "params")))
    query = InstaboxHelpers.to_map(InstaboxStruct.getprop(fetchargs, "query")) || {}
    headers = utility.prepare_headers.call(ctx)

    base = InstaboxStruct.getprop(opts, "base") || ""
    base = "" unless base.is_a?(String)
    prefix = InstaboxStruct.getprop(opts, "prefix") || ""
    prefix = "" unless prefix.is_a?(String)
    suffix = InstaboxStruct.getprop(opts, "suffix") || ""
    suffix = "" unless suffix.is_a?(String)

    ctx.spec = InstaboxSpec.new({
      "base" => base, "prefix" => prefix, "suffix" => suffix,
      "path" => path, "method" => method_val,
      "params" => params, "query" => query, "headers" => headers,
      "body" => InstaboxStruct.getprop(fetchargs, "body"),
      "step" => "start",
    })

    # Merge user-provided headers.
    uh = InstaboxStruct.getprop(fetchargs, "headers")
    if uh.is_a?(Hash)
      uh.each { |k, v| ctx.spec.headers[k] = v }
    end

    # A raw request has no point to declare its response type, so it asks
    # for the JSON it reads: an API that negotiates on Accept otherwise
    # answers in its own default format. A caller's own accept wins.
    unless ctx.spec.headers.keys.any? { |k| k.to_s.downcase == "accept" }
      ctx.spec.headers["accept"] = "application/json"
    end

    _, err = utility.prepare_auth.call(ctx)
    raise err if err

    # make_fetch_def returns a (fetchdef, err) tuple; destructure it and
    # return just the fetchdef Hash (raising on error) so callers — including
    # direct(), which indexes fetchdef["url"] — receive a Hash, mirroring the
    # ts/py prepare().
    fetchdef, fd_err = utility.make_fetch_def.call(ctx)
    raise fd_err if fd_err

    fetchdef
  end

  # Raw endpoint access is operator-controllable, like every entity op.
  # Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
  # either one reaches the same endpoint.
  def direct(fetchargs = {})
    return op_denied("direct") unless op_allowed?("direct")

    raw_request(fetchargs)
  end

  # Is this raw-access op permitted by the SDK's allow.op option?
  def op_allowed?(op)
    InstaboxUtilities.allowed(InstaboxStruct.getpath(@options, "allow.op"), op)
  end

  def op_denied(op)
    allow_op = InstaboxStruct.getpath(@options, "allow.op")
    {
      "ok" => false,
      "err" => InstaboxError.new(
        "InstaboxSDK: #{op}: operation not allowed by" \
        " SDK option allow.op value: \"#{allow_op}\"",
        code: "#{op}_allow"),
    }
  end

  # Ungated request path shared by direct and graphql, each of which checks
  # its own allow.op token first. Separate, rather than a flag on fetchargs:
  # a caller-supplied marker would let anyone opt straight back out of the
  # gate by passing it.
  def raw_request(fetchargs = {})
    utility = @_utility

    # direct() is the raw-HTTP escape hatch: it always returns a result hash
    # ({ "ok" => ..., ... }) and never raises. prepare() raises on error, so
    # trap that and surface it in the hash.
    begin
      fetchdef = prepare(fetchargs)
    rescue InstaboxError => err
      return { "ok" => false, "err" => err }
    end

    fetchargs ||= {}
    ctrl = InstaboxHelpers.to_map(InstaboxStruct.getprop(fetchargs, "ctrl")) || {}

    ctx = utility.make_context.call({
      "opname" => "direct",
      "ctrl" => ctrl,
    }, @_rootctx)

    url = fetchdef["url"] || ""
    fetched, fetch_err = utility.fetcher.call(ctx, url, fetchdef)

    return { "ok" => false, "err" => utility.clean.call(ctx, fetch_err) } if fetch_err

    if fetched.nil?
      return {
        "ok" => false,
        "err" => ctx.make_error("direct_no_response", "response: undefined"),
      }
    end

    if fetched.is_a?(Hash)
      status = InstaboxHelpers.to_int(InstaboxStruct.getprop(fetched, "status"))
      headers = InstaboxStruct.getprop(fetched, "headers") || {}

      # No-body responses (204, 304) and explicit zero content-length must
      # skip JSON parsing — calling json() on an empty body errors.
      content_length = headers.is_a?(Hash) ? headers["content-length"] : nil
      no_body = status == 204 || status == 304 || content_length.to_s == "0"

      json_data = nil
      body_err = nil
      unless no_body
        jf = InstaboxStruct.getprop(fetched, "json")
        if jf.is_a?(Proc)
          begin
            json_data = jf.call
          rescue StandardError
            # Non-JSON body — leave data nil, keep status/headers.
            json_data = nil
          end
        end
        if true == InstaboxStruct.getprop(fetched, "unreadable")
          failed = status >= 200 && status < 300 ? nil : ctx.make_error("request_status",
            "request: #{status}: #{InstaboxStruct.getprop(fetched, 'statusText')}")
          body_err = InstaboxUtilities::UnreadableBody.call(ctx, status, headers,
            InstaboxStruct.getprop(fetched, "body"), fetchdef["headers"], failed)
        end
      end

      out = {
        "ok" => body_err.nil? && status >= 200 && status < 300,
        "status" => status,
        "headers" => headers,
        "data" => json_data,
      }
      # Bytes are not text: decoding them would invent characters.
      text = no_body ? "" : InstaboxStruct.getprop(fetched, "body")
      if text.is_a?(String) &&
          !InstaboxUtilities.binary_response?(nil, InstaboxUtilities.header_value(headers, "content-type"))
        out["text"] = text
      end
      out["err"] = utility.clean.call(ctx, body_err) unless body_err.nil?
      return out
    end

    return {
      "ok" => false,
      "err" => ctx.make_error("direct_invalid", "invalid response type"),
    }
  end

  # Raw GraphQL access: the pressure valve that makes the generated surface's
  # deliberate omissions (per-call selection sets, typed filter builders,
  # batching, subscriptions) livable — the whole schema stays reachable.
  #
  # Thin wrapper over the same prepare/fetch path direct uses, with the one
  # thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP 200
  # as a top-level `errors` array, so status alone would report a failed
  # query as ok.
  #
  # NOTE: like direct, this bypasses the feature pipeline: no feature
  # hook runs on this path.
  def graphql(query, variables = nil, ctrl = nil)
    return op_denied("graphql") unless op_allowed?("graphql")

    res = raw_request({
      "method" => "POST",
      "headers" => { "content-type" => "application/json" },
      "body" => { "query" => query, "variables" => variables || {} },
      "ctrl" => ctrl || {},
    })

    # Errors are read BEFORE any status check: a GraphQL parse or validation
    # failure comes back as HTTP 400 carrying the standard { errors: [...] }
    # body, and the raw path represents a non-2xx as ok:false with no err —
    # so returning early on status would discard the server's own
    # diagnostics, which are the only useful part of that response.
    errors = InstaboxStruct.getpath(res, "data.errors")

    if errors.is_a?(Array) && !errors.empty?
      first = errors[0].is_a?(Hash) ? errors[0] : {}
      msg = first["message"]
      msg = "graphql error" if msg.nil? || msg.to_s.empty?
      res["ok"] = false
      res["err"] = InstaboxError.new(
        "InstaboxSDK: graphql: #{msg}", code: "graphql_error")
      res["graphql"] = errors
    end

    res
  end


  # Canonical facade: client.ActivityLease.list / client.ActivityLease.load({ "id" => ... })
  def ActivityLease(data = nil)
    require_relative 'entity/activity_lease_entity'
    Instabox::ActivityLeaseEntity.new(self, data)
  end


  # Canonical facade: client.App.list / client.App.load({ "id" => ... })
  def App(data = nil)
    require_relative 'entity/app_entity'
    Instabox::AppEntity.new(self, data)
  end


  # Canonical facade: client.AppTemplate.list / client.AppTemplate.load({ "id" => ... })
  def AppTemplate(data = nil)
    require_relative 'entity/app_template_entity'
    Instabox::AppTemplateEntity.new(self, data)
  end


  # Canonical facade: client.Delivery.list / client.Delivery.load({ "id" => ... })
  def Delivery(data = nil)
    require_relative 'entity/delivery_entity'
    Instabox::DeliveryEntity.new(self, data)
  end


  # Canonical facade: client.ExecHistoryEntry.list / client.ExecHistoryEntry.load({ "id" => ... })
  def ExecHistoryEntry(data = nil)
    require_relative 'entity/exec_history_entry_entity'
    Instabox::ExecHistoryEntryEntity.new(self, data)
  end


  # Canonical facade: client.Export.list / client.Export.load({ "id" => ... })
  def Export(data = nil)
    require_relative 'entity/export_entity'
    Instabox::ExportEntity.new(self, data)
  end


  # Canonical facade: client.ExportSource.list / client.ExportSource.load({ "id" => ... })
  def ExportSource(data = nil)
    require_relative 'entity/export_source_entity'
    Instabox::ExportSourceEntity.new(self, data)
  end


  # Canonical facade: client.FeedbackReport.list / client.FeedbackReport.load({ "id" => ... })
  def FeedbackReport(data = nil)
    require_relative 'entity/feedback_report_entity'
    Instabox::FeedbackReportEntity.new(self, data)
  end


  # Canonical facade: client.File.list / client.File.load({ "id" => ... })
  def File(data = nil)
    require_relative 'entity/file_entity'
    Instabox::FileEntity.new(self, data)
  end


  # Canonical facade: client.GithubJob.list / client.GithubJob.load({ "id" => ... })
  def GithubJob(data = nil)
    require_relative 'entity/github_job_entity'
    Instabox::GithubJobEntity.new(self, data)
  end


  # Canonical facade: client.GithubJobStat.list / client.GithubJobStat.load({ "id" => ... })
  def GithubJobStat(data = nil)
    require_relative 'entity/github_job_stat_entity'
    Instabox::GithubJobStatEntity.new(self, data)
  end


  # Canonical facade: client.GpuQueue.list / client.GpuQueue.load({ "id" => ... })
  def GpuQueue(data = nil)
    require_relative 'entity/gpu_queue_entity'
    Instabox::GpuQueueEntity.new(self, data)
  end


  # Canonical facade: client.Identity.list / client.Identity.load({ "id" => ... })
  def Identity(data = nil)
    require_relative 'entity/identity_entity'
    Instabox::IdentityEntity.new(self, data)
  end


  # Canonical facade: client.Invite.list / client.Invite.load({ "id" => ... })
  def Invite(data = nil)
    require_relative 'entity/invite_entity'
    Instabox::InviteEntity.new(self, data)
  end


  # Canonical facade: client.InviteCode.list / client.InviteCode.load({ "id" => ... })
  def InviteCode(data = nil)
    require_relative 'entity/invite_code_entity'
    Instabox::InviteCodeEntity.new(self, data)
  end


  # Canonical facade: client.MacQueue.list / client.MacQueue.load({ "id" => ... })
  def MacQueue(data = nil)
    require_relative 'entity/mac_queue_entity'
    Instabox::MacQueueEntity.new(self, data)
  end


  # Canonical facade: client.Machine.list / client.Machine.load({ "id" => ... })
  def Machine(data = nil)
    require_relative 'entity/machine_entity'
    Instabox::MachineEntity.new(self, data)
  end


  # Canonical facade: client.MachineIdentity.list / client.MachineIdentity.load({ "id" => ... })
  def MachineIdentity(data = nil)
    require_relative 'entity/machine_identity_entity'
    Instabox::MachineIdentityEntity.new(self, data)
  end


  # Canonical facade: client.MachineLog.list / client.MachineLog.load({ "id" => ... })
  def MachineLog(data = nil)
    require_relative 'entity/machine_log_entity'
    Instabox::MachineLogEntity.new(self, data)
  end


  # Canonical facade: client.MachineMetric.list / client.MachineMetric.load({ "id" => ... })
  def MachineMetric(data = nil)
    require_relative 'entity/machine_metric_entity'
    Instabox::MachineMetricEntity.new(self, data)
  end


  # Canonical facade: client.MachineSecret.list / client.MachineSecret.load({ "id" => ... })
  def MachineSecret(data = nil)
    require_relative 'entity/machine_secret_entity'
    Instabox::MachineSecretEntity.new(self, data)
  end


  # Canonical facade: client.MachineVault.list / client.MachineVault.load({ "id" => ... })
  def MachineVault(data = nil)
    require_relative 'entity/machine_vault_entity'
    Instabox::MachineVaultEntity.new(self, data)
  end


  # Canonical facade: client.Me.list / client.Me.load({ "id" => ... })
  def Me(data = nil)
    require_relative 'entity/me_entity'
    Instabox::MeEntity.new(self, data)
  end


  # Canonical facade: client.Member.list / client.Member.load({ "id" => ... })
  def Member(data = nil)
    require_relative 'entity/member_entity'
    Instabox::MemberEntity.new(self, data)
  end


  # Canonical facade: client.OomClaim.list / client.OomClaim.load({ "id" => ... })
  def OomClaim(data = nil)
    require_relative 'entity/oom_claim_entity'
    Instabox::OomClaimEntity.new(self, data)
  end


  # Canonical facade: client.Operation.list / client.Operation.load({ "id" => ... })
  def Operation(data = nil)
    require_relative 'entity/operation_entity'
    Instabox::OperationEntity.new(self, data)
  end


  # Canonical facade: client.Org.list / client.Org.load({ "id" => ... })
  def Org(data = nil)
    require_relative 'entity/org_entity'
    Instabox::OrgEntity.new(self, data)
  end


  # Canonical facade: client.Port.list / client.Port.load({ "id" => ... })
  def Port(data = nil)
    require_relative 'entity/port_entity'
    Instabox::PortEntity.new(self, data)
  end


  # Canonical facade: client.Process.list / client.Process.load({ "id" => ... })
  def Process(data = nil)
    require_relative 'entity/process_entity'
    Instabox::ProcessEntity.new(self, data)
  end


  # Canonical facade: client.Secret.list / client.Secret.load({ "id" => ... })
  def Secret(data = nil)
    require_relative 'entity/secret_entity'
    Instabox::SecretEntity.new(self, data)
  end


  # Canonical facade: client.SecretImport.list / client.SecretImport.load({ "id" => ... })
  def SecretImport(data = nil)
    require_relative 'entity/secret_import_entity'
    Instabox::SecretImportEntity.new(self, data)
  end


  # Canonical facade: client.Snapshot.list / client.Snapshot.load({ "id" => ... })
  def Snapshot(data = nil)
    require_relative 'entity/snapshot_entity'
    Instabox::SnapshotEntity.new(self, data)
  end


  # Canonical facade: client.SshToken.list / client.SshToken.load({ "id" => ... })
  def SshToken(data = nil)
    require_relative 'entity/ssh_token_entity'
    Instabox::SshTokenEntity.new(self, data)
  end


  # Canonical facade: client.Template.list / client.Template.load({ "id" => ... })
  def Template(data = nil)
    require_relative 'entity/template_entity'
    Instabox::TemplateEntity.new(self, data)
  end


  # Canonical facade: client.UploadUrl.list / client.UploadUrl.load({ "id" => ... })
  def UploadUrl(data = nil)
    require_relative 'entity/upload_url_entity'
    Instabox::UploadUrlEntity.new(self, data)
  end


  # Canonical facade: client.Usage.list / client.Usage.load({ "id" => ... })
  def Usage(data = nil)
    require_relative 'entity/usage_entity'
    Instabox::UsageEntity.new(self, data)
  end


  # Canonical facade: client.UsageMachine.list / client.UsageMachine.load({ "id" => ... })
  def UsageMachine(data = nil)
    require_relative 'entity/usage_machine_entity'
    Instabox::UsageMachineEntity.new(self, data)
  end


  # Canonical facade: client.Webhook.list / client.Webhook.load({ "id" => ... })
  def Webhook(data = nil)
    require_relative 'entity/webhook_entity'
    Instabox::WebhookEntity.new(self, data)
  end



  def self.test(testopts = nil, sdkopts = nil)
    sdkopts = sdkopts || {}
    sdkopts = InstaboxStruct.clone(sdkopts)
    sdkopts = {} unless sdkopts.is_a?(Hash)

    testopts = testopts || {}
    testopts = InstaboxStruct.clone(testopts)
    testopts = {} unless testopts.is_a?(Hash)
    testopts["active"] = true

    InstaboxStruct.setpath(sdkopts, "feature.test", testopts)

    sdk = InstaboxSDK.new(sdkopts)
    sdk.mode = "test"
    sdk
  end
end
