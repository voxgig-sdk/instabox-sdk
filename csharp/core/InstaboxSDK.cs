// Instabox SDK client.

using Voxgig.Struct;

using InstaboxSdk.Feature;

namespace InstaboxSdk;

public class InstaboxSDK
{
    // NOTE: type references in EXPRESSION position are `global::`-qualified
    // throughout this class. Entity accessors are PascalCase methods declared
    // on it (see MainEntity_csharp), so an entity named `utility` declares
    // `Utility(...)` here and C# then resolves the simple name `Utility` in an
    // expression to the METHOD, not the type: "'X.Utility(...)' is a method,
    // which is not valid in the given context". Qualifying makes the class
    // immune to that whatever the API names its entities. Type POSITIONS
    // (field and return types) are unaffected and stay unqualified.

    public string Mode = "live";
    private Dictionary<string, object?> _options;
    private readonly Utility _utility;
    public List<BaseFeature> Features = new();
    // Signs a redirect hop the transport follows; set by a signing feature.
    public Func<Context, string, Dictionary<string, object?>, Dictionary<string, object?>>? Signer;
    private readonly Context _rootctx;

    // The active binary feature, set by its Init; named so no entity accessor can be.
    internal IBinaryTransfers? _binary;

    public InstaboxSDK(Dictionary<string, object?>? options = null)
    {
        _utility = new Utility();

        // The process-wide config (sdkgen rung L2): read-only on the request
        // path, so every client shares one rather than rebuilding it.
        var config = global::InstaboxSdk.SdkConfig.SharedConfig();

        _rootctx = _utility.MakeContext(new Dictionary<string, object?>
        {
            ["client"] = this,
            ["utility"] = _utility,
            ["config"] = config,
            ["options"] = options,
            ["shared"] = new Dictionary<string, object?>(),
        }, null);

        _options = _utility.MakeOptions(_rootctx);

        if (Equals(global::Voxgig.Struct.StructUtils.GetPath(_options,
            global::Voxgig.Struct.StructUtils.Jt("feature", "test", "active")), true))
        {
            Mode = "test";
        }

        _rootctx.Options = _options;

        // Add features in the resolved order (MakeOptions puts an explicit
        // list order first, else defaults to test-first). Ordering matters:
        // the `test` feature installs the base mock transport and the features
        // whose model declares `transport: 'wrap'` wrap whatever is
        // current, so `test` must be added before them to sit at the base of
        // the chain.
        var featureOpts = global::InstaboxSdk.Helpers.ToMapAny(global::Voxgig.Struct.StructUtils.GetProp(_options, "feature"))
            ?? new Dictionary<string, object?>();
        var featureOrder = global::Voxgig.Struct.StructUtils.GetPath(_options,
            global::Voxgig.Struct.StructUtils.Jt("__derived__", "featureorder")) as List<object?>
            ?? new List<object?>();
        bool Active(string fname)
        {
            var fopts = global::InstaboxSdk.Helpers.ToMapAny(global::Voxgig.Struct.StructUtils.GetProp(featureOpts, fname));
            return fopts != null && fopts.TryGetValue("active", out var active) && active is bool ab && ab;
        }
        var extend = (global::Voxgig.Struct.StructUtils.GetProp(_options, "extend") as List<object?>)
            ?.OfType<BaseFeature>().ToList() ?? new List<BaseFeature>();
        var placed = new List<BaseFeature>();
        foreach (var fnameObj in featureOrder)
        {
            var fname = fnameObj as string ?? "";
            if (!Active(fname))
            {
                continue;
            }
            var gen = global::InstaboxSdk.SdkConfig.MakeFeature(fname);
            // An active name with no generated class is legal when an
            // extend-supplied instance carries that name (station's adopt
            // path): the instance takes the slot the order gives its name.
            var carried = gen.GetName() == fname ? null : extend.FirstOrDefault(f => f.GetName() == fname);
            if (carried != null)
            {
                placed.Add(carried);
                _utility.FeatureAdd(_rootctx, carried);
                continue;
            }
            _utility.FeatureAdd(_rootctx, gen);
        }

        // An extend feature is active by its option, else by its own flag.
        bool ExtActive(BaseFeature feat)
        {
            var fopts = global::InstaboxSdk.Helpers.ToMapAny(global::Voxgig.Struct.StructUtils.GetProp(featureOpts, feat.GetName()));
            return fopts != null && fopts.TryGetValue("active", out var fa) && fa is bool fab ? fab : feat.GetActive();
        }
        foreach (var feat in extend)
        {
            if (!placed.Any(p => ReferenceEquals(p, feat)) && ExtActive(feat))
            {
                _utility.FeatureAdd(_rootctx, feat);
            }
        }

        // A signer wraps the base transport wherever it sits in the order: it
        // inits after the last base feature and before every wrapping one.
        var cfgfeature = global::InstaboxSdk.Helpers.ToMapAny(global::Voxgig.Struct.StructUtils.GetProp(config, "feature"));
        object? Role(BaseFeature feat) => global::Voxgig.Struct.StructUtils.GetProp(
            global::Voxgig.Struct.StructUtils.GetProp(cfgfeature, feat.GetName()), "transport");
        var rest = Features.Where(f => !"sign".Equals(Role(f))).ToList();
        var at = rest.FindLastIndex(f => "base".Equals(Role(f))) + 1;
        var signers = Features.Where(f => "sign".Equals(Role(f))).ToList();
        foreach (var f in rest.Take(at).Concat(signers).Concat(rest.Skip(at)).ToList())
        {
            _utility.FeatureInit(_rootctx, f);
        }

        _utility.FeatureHook(_rootctx, "PostConstruct");
    }

    public Dictionary<string, object?> OptionsMap()
    {
        return global::Voxgig.Struct.StructUtils.Clone(_options) as Dictionary<string, object?>
            ?? new Dictionary<string, object?>();
    }

    public Utility GetUtility()
    {
        return global::InstaboxSdk.Utility.Copy(_utility);
    }

    public Context GetRootCtx()
    {
        return _rootctx;
    }

    public Dictionary<string, object?> Prepare(Dictionary<string, object?>? fetchargs)
    {
        var utility = _utility;

        fetchargs ??= new Dictionary<string, object?>();

        var ctrl = global::InstaboxSdk.Helpers.ToMapAny(global::Voxgig.Struct.StructUtils.GetProp(fetchargs, "ctrl"))
            ?? new Dictionary<string, object?>();

        var ctx = utility.MakeContext(new Dictionary<string, object?>
        {
            ["opname"] = "prepare",
            ["ctrl"] = ctrl,
        }, _rootctx);

        var options = _options;

        var path = global::Voxgig.Struct.StructUtils.GetProp(fetchargs, "path") as string ?? "";
        var method = global::Voxgig.Struct.StructUtils.GetProp(fetchargs, "method") as string ?? "";
        if (method == "")
        {
            method = "GET";
        }
        method = method.ToUpperInvariant();

        var allowMethod = global::Voxgig.Struct.StructUtils.GetPath(options, global::Voxgig.Struct.StructUtils.Jt("allow", "method"));
        if (!global::InstaboxSdk.Helpers.Allowed(allowMethod, method))
        {
            throw ctx.MakeError("spec_method_allow",
                "Method \"" + method + "\" not allowed by SDK option allow.method value: \"" +
                (allowMethod as string ?? "") + "\"");
        }

        var pathParams = global::InstaboxSdk.Util.SdkUtility.DirectParams(ctx, path,
            global::InstaboxSdk.Helpers.ToMapAny(global::Voxgig.Struct.StructUtils.GetProp(fetchargs, "params")));
        var query = global::InstaboxSdk.Helpers.ToMapAny(global::Voxgig.Struct.StructUtils.GetProp(fetchargs, "query"))
            ?? new Dictionary<string, object?>();

        var headers = utility.PrepareHeaders(ctx);

        var basev = global::Voxgig.Struct.StructUtils.GetProp(options, "base") as string ?? "";
        var prefix = global::Voxgig.Struct.StructUtils.GetProp(options, "prefix") as string ?? "";
        var suffix = global::Voxgig.Struct.StructUtils.GetProp(options, "suffix") as string ?? "";

        ctx.Spec = new Spec(new Dictionary<string, object?>
        {
            ["base"] = basev,
            ["prefix"] = prefix,
            ["suffix"] = suffix,
            ["path"] = path,
            ["method"] = method,
            ["params"] = pathParams,
            ["query"] = query,
            ["headers"] = headers,
            ["body"] = global::Voxgig.Struct.StructUtils.GetProp(fetchargs, "body"),
            ["step"] = "start",
        });

        // Merge user-provided headers.
        if (global::Voxgig.Struct.StructUtils.GetProp(fetchargs, "headers") is Dictionary<string, object?> uhm)
        {
            foreach (var kv in uhm)
            {
                ctx.Spec.Headers[kv.Key] = kv.Value;
            }
        }

        // A raw request has no point to declare its response type, so it asks
        // for the JSON it reads: an API that negotiates on Accept otherwise
        // answers in its own default format. A caller's own accept wins.
        var hasAccept = false;
        foreach (var key in ctx.Spec.Headers.Keys)
        {
            if (string.Equals(key, "accept", StringComparison.OrdinalIgnoreCase))
            {
                hasAccept = true;
                break;
            }
        }
        if (!hasAccept)
        {
            ctx.Spec.Headers["accept"] = "application/json";
        }

        utility.PrepareAuth(ctx);

        return utility.MakeFetchDef(ctx);
    }

    // Raw endpoint access is operator-controllable, like every entity op.
    // Blocking it means denying BOTH the 'direct' and 'graphql' tokens,
    // since either one reaches the same endpoint.
    public Dictionary<string, object?> Direct(Dictionary<string, object?>? fetchargs)
    {
        if (!OpAllowed("direct"))
        {
            return OpDenied("direct");
        }

        return RawRequest(fetchargs);
    }

    // Is this raw-access op permitted by the SDK's allow.op option?
    private bool OpAllowed(string op)
    {
        return global::InstaboxSdk.Helpers.Allowed(
            global::Voxgig.Struct.StructUtils.GetPath(_options, global::Voxgig.Struct.StructUtils.Jt("allow", "op")), op);
    }

    private Dictionary<string, object?> OpDenied(string op)
    {
        var allow = global::Voxgig.Struct.StructUtils.GetPath(_options, global::Voxgig.Struct.StructUtils.Jt("allow", "op"))
            as string ?? "";
        return new Dictionary<string, object?>
        {
            ["ok"] = false,
            ["err"] = new Exception("InstaboxSDK: " + op +
                ": operation not allowed by SDK option allow.op value: \"" +
                allow + "\""),
        };
    }

    // Ungated request path shared by Direct and Graphql, each of which
    // checks its own allow.op token first. Private, rather than a flag on
    // fetchargs: a caller-supplied marker would let anyone opt straight back
    // out of the gate by passing it.
    private Dictionary<string, object?> RawRequest(Dictionary<string, object?>? fetchargs)
    {
        var utility = _utility;

        Dictionary<string, object?> fetchdef;
        try
        {
            fetchdef = Prepare(fetchargs);
        }
        catch (Exception err)
        {
            return new Dictionary<string, object?>
            {
                ["ok"] = false,
                ["err"] = CleanErr(_rootctx, err),
            };
        }

        fetchargs ??= new Dictionary<string, object?>();

        var ctrl = global::InstaboxSdk.Helpers.ToMapAny(global::Voxgig.Struct.StructUtils.GetProp(fetchargs, "ctrl"))
            ?? new Dictionary<string, object?>();

        var ctx = utility.MakeContext(new Dictionary<string, object?>
        {
            ["opname"] = "direct",
            ["ctrl"] = ctrl,
        }, _rootctx);

        var url = fetchdef.TryGetValue("url", out var u) ? u as string ?? "" : "";

        object? fetched;
        try
        {
            fetched = utility.Fetcher(ctx, url, fetchdef);
        }
        catch (Exception fetchErr)
        {
            return new Dictionary<string, object?>
            {
                ["ok"] = false,
                ["err"] = CleanErr(ctx, fetchErr),
            };
        }

        if (fetched == null)
        {
            return new Dictionary<string, object?>
            {
                ["ok"] = false,
                ["err"] = ctx.MakeError("direct_no_response", "response: undefined"),
            };
        }

        if (fetched is Dictionary<string, object?> fm)
        {
            var status = global::InstaboxSdk.Helpers.ToInt(global::Voxgig.Struct.StructUtils.GetProp(fm, "status"));
            var headers = global::Voxgig.Struct.StructUtils.GetProp(fm, "headers");

            // No-body responses (204, 304) and explicit zero content-length
            // must skip JSON parsing - calling json() on an empty body errors.
            var contentLength = "";
            if (headers is Dictionary<string, object?> hm &&
                hm.TryGetValue("content-length", out var cl) && cl != null)
            {
                contentLength = global::Voxgig.Struct.StructUtils.Stringify(cl);
            }
            var noBody = status == 204 || status == 304 || contentLength == "0";

            object? jsonData = null;
            if (!noBody && global::Voxgig.Struct.StructUtils.GetProp(fm, "json") is Func<object?> jf)
            {
                // jf() returns null on parse error in our fetcher.
                jsonData = jf();
            }

            Exception? bodyErr = null;
            if (!noBody && global::Voxgig.Struct.StructUtils.GetProp(fm, "unreadable") is true)
            {
                var failed = status >= 200 && status < 300 ? null : ctx.MakeError("request_status",
                    "request: " + status + ": " + global::Voxgig.Struct.StructUtils.GetProp(fm, "statusText"));
                bodyErr = global::InstaboxSdk.Response.UnreadableBody(ctx, status, headers,
                    global::Voxgig.Struct.StructUtils.GetProp(fm, "body"),
                    fetchdef.TryGetValue("headers", out var sent) ? sent : null, failed);
            }

            var direct = new Dictionary<string, object?>
            {
                ["ok"] = bodyErr == null && status >= 200 && status < 300,
                ["status"] = status,
                ["headers"] = headers,
                ["data"] = jsonData,
            };
            // Bytes are not text: decoding them would invent characters.
            var text = noBody ? "" : global::Voxgig.Struct.StructUtils.GetProp(fm, "body");
            if (text is string && !global::InstaboxSdk.Response.IsBinary(null,
                global::InstaboxSdk.Response.HeaderValue(headers, "content-type")))
            {
                direct["text"] = text;
            }
            if (bodyErr != null)
            {
                direct["err"] = CleanErr(ctx, bodyErr);
            }
            return direct;
        }

        return new Dictionary<string, object?>
        {
            ["ok"] = false,
            ["err"] = ctx.MakeError("direct_invalid", "invalid response type"),
        };
    }

    // A raw request returns its error rather than passing it through MakeError.
    private Exception CleanErr(Context ctx, Exception err)
    {
        return _utility.Clean(ctx, err) as Exception ?? err;
    }

    // Raw GraphQL access: the pressure valve that makes the generated
    // surface's deliberate omissions (per-call selection sets, typed filter
    // builders, batching, subscriptions) livable — the whole schema stays
    // reachable.
    //
    // Thin wrapper over the same prepare/fetch path Direct uses, with the
    // one thing raw Direct cannot do for GraphQL: a GraphQL failure rides
    // HTTP 200 as a top-level `errors` array, so status alone would report a
    // failed query as ok.
    //
    // NOTE: like Direct, this bypasses the feature pipeline: no feature
    // hook runs on this path.
    public Dictionary<string, object?> Graphql(string query,
        Dictionary<string, object?>? variables = null,
        Dictionary<string, object?>? ctrl = null)
    {
        if (!OpAllowed("graphql"))
        {
            return OpDenied("graphql");
        }

        var res = RawRequest(new Dictionary<string, object?>
        {
            ["method"] = "POST",
            ["headers"] = new Dictionary<string, object?>
            {
                ["content-type"] = "application/json",
            },
            ["body"] = new Dictionary<string, object?>
            {
                ["query"] = query,
                ["variables"] = variables ?? new Dictionary<string, object?>(),
            },
            ["ctrl"] = ctrl ?? new Dictionary<string, object?>(),
        });

        // Errors are read BEFORE any status check: a GraphQL parse or
        // validation failure comes back as HTTP 400 carrying the standard
        // { errors: [...] } body, and the raw path represents a non-2xx as
        // ok:false with no err — so returning early on status would discard
        // the server's own diagnostics, which are the only useful part of
        // that response.
        var errors = global::Voxgig.Struct.StructUtils.GetPath(res, global::Voxgig.Struct.StructUtils.Jt("data", "errors"))
            as List<object?>;

        if (null != errors && 0 < errors.Count)
        {
            var msg = global::Voxgig.Struct.StructUtils.GetProp(errors[0], "message") as string;
            if (string.IsNullOrEmpty(msg))
            {
                msg = "graphql error";
            }
            res["ok"] = false;
            res["err"] = new Exception("InstaboxSDK: graphql: " + msg);
            res["graphql"] = errors;
        }

        return res;
    }


    // ActivityLease returns a ActivityLease entity bound to this client.
    // Idiomatic usage: client.ActivityLease().List(null) or
    // client.ActivityLease().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase ActivityLease(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.ActivityLeaseEntity(this, entopts);
    }

    // App returns a App entity bound to this client.
    // Idiomatic usage: client.App().List(null) or
    // client.App().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase App(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.AppEntity(this, entopts);
    }

    // AppTemplate returns a AppTemplate entity bound to this client.
    // Idiomatic usage: client.AppTemplate().List(null) or
    // client.AppTemplate().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase AppTemplate(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.AppTemplateEntity(this, entopts);
    }

    // Delivery returns a Delivery entity bound to this client.
    // Idiomatic usage: client.Delivery().List(null) or
    // client.Delivery().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Delivery(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.DeliveryEntity(this, entopts);
    }

    // ExecHistoryEntry returns a ExecHistoryEntry entity bound to this client.
    // Idiomatic usage: client.ExecHistoryEntry().List(null) or
    // client.ExecHistoryEntry().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase ExecHistoryEntry(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.ExecHistoryEntryEntity(this, entopts);
    }

    // Export returns a Export entity bound to this client.
    // Idiomatic usage: client.Export().List(null) or
    // client.Export().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Export(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.ExportEntity(this, entopts);
    }

    // ExportSource returns a ExportSource entity bound to this client.
    // Idiomatic usage: client.ExportSource().List(null) or
    // client.ExportSource().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase ExportSource(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.ExportSourceEntity(this, entopts);
    }

    // FeedbackReport returns a FeedbackReport entity bound to this client.
    // Idiomatic usage: client.FeedbackReport().List(null) or
    // client.FeedbackReport().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase FeedbackReport(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.FeedbackReportEntity(this, entopts);
    }

    // File returns a File entity bound to this client.
    // Idiomatic usage: client.File().List(null) or
    // client.File().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase File(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.FileEntity(this, entopts);
    }

    // GithubJob returns a GithubJob entity bound to this client.
    // Idiomatic usage: client.GithubJob().List(null) or
    // client.GithubJob().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase GithubJob(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.GithubJobEntity(this, entopts);
    }

    // GithubJobStat returns a GithubJobStat entity bound to this client.
    // Idiomatic usage: client.GithubJobStat().List(null) or
    // client.GithubJobStat().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase GithubJobStat(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.GithubJobStatEntity(this, entopts);
    }

    // GpuQueue returns a GpuQueue entity bound to this client.
    // Idiomatic usage: client.GpuQueue().List(null) or
    // client.GpuQueue().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase GpuQueue(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.GpuQueueEntity(this, entopts);
    }

    // Identity returns a Identity entity bound to this client.
    // Idiomatic usage: client.Identity().List(null) or
    // client.Identity().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Identity(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.IdentityEntity(this, entopts);
    }

    // Invite returns a Invite entity bound to this client.
    // Idiomatic usage: client.Invite().List(null) or
    // client.Invite().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Invite(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.InviteEntity(this, entopts);
    }

    // InviteCode returns a InviteCode entity bound to this client.
    // Idiomatic usage: client.InviteCode().List(null) or
    // client.InviteCode().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase InviteCode(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.InviteCodeEntity(this, entopts);
    }

    // MacQueue returns a MacQueue entity bound to this client.
    // Idiomatic usage: client.MacQueue().List(null) or
    // client.MacQueue().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase MacQueue(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MacQueueEntity(this, entopts);
    }

    // Machine returns a Machine entity bound to this client.
    // Idiomatic usage: client.Machine().List(null) or
    // client.Machine().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Machine(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MachineEntity(this, entopts);
    }

    // MachineIdentity returns a MachineIdentity entity bound to this client.
    // Idiomatic usage: client.MachineIdentity().List(null) or
    // client.MachineIdentity().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase MachineIdentity(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MachineIdentityEntity(this, entopts);
    }

    // MachineLog returns a MachineLog entity bound to this client.
    // Idiomatic usage: client.MachineLog().List(null) or
    // client.MachineLog().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase MachineLog(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MachineLogEntity(this, entopts);
    }

    // MachineMetric returns a MachineMetric entity bound to this client.
    // Idiomatic usage: client.MachineMetric().List(null) or
    // client.MachineMetric().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase MachineMetric(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MachineMetricEntity(this, entopts);
    }

    // MachineSecret returns a MachineSecret entity bound to this client.
    // Idiomatic usage: client.MachineSecret().List(null) or
    // client.MachineSecret().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase MachineSecret(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MachineSecretEntity(this, entopts);
    }

    // MachineVault returns a MachineVault entity bound to this client.
    // Idiomatic usage: client.MachineVault().List(null) or
    // client.MachineVault().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase MachineVault(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MachineVaultEntity(this, entopts);
    }

    // Me returns a Me entity bound to this client.
    // Idiomatic usage: client.Me().List(null) or
    // client.Me().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Me(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MeEntity(this, entopts);
    }

    // Member returns a Member entity bound to this client.
    // Idiomatic usage: client.Member().List(null) or
    // client.Member().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Member(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.MemberEntity(this, entopts);
    }

    // OomClaim returns a OomClaim entity bound to this client.
    // Idiomatic usage: client.OomClaim().List(null) or
    // client.OomClaim().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase OomClaim(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.OomClaimEntity(this, entopts);
    }

    // Operation returns a Operation entity bound to this client.
    // Idiomatic usage: client.Operation().List(null) or
    // client.Operation().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Operation(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.OperationEntity(this, entopts);
    }

    // Org returns a Org entity bound to this client.
    // Idiomatic usage: client.Org().List(null) or
    // client.Org().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Org(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.OrgEntity(this, entopts);
    }

    // Port returns a Port entity bound to this client.
    // Idiomatic usage: client.Port().List(null) or
    // client.Port().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Port(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.PortEntity(this, entopts);
    }

    // Process returns a Process entity bound to this client.
    // Idiomatic usage: client.Process().List(null) or
    // client.Process().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Process(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.ProcessEntity(this, entopts);
    }

    // Secret returns a Secret entity bound to this client.
    // Idiomatic usage: client.Secret().List(null) or
    // client.Secret().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Secret(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.SecretEntity(this, entopts);
    }

    // SecretImport returns a SecretImport entity bound to this client.
    // Idiomatic usage: client.SecretImport().List(null) or
    // client.SecretImport().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase SecretImport(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.SecretImportEntity(this, entopts);
    }

    // Snapshot returns a Snapshot entity bound to this client.
    // Idiomatic usage: client.Snapshot().List(null) or
    // client.Snapshot().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Snapshot(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.SnapshotEntity(this, entopts);
    }

    // SshToken returns a SshToken entity bound to this client.
    // Idiomatic usage: client.SshToken().List(null) or
    // client.SshToken().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase SshToken(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.SshTokenEntity(this, entopts);
    }

    // Template returns a Template entity bound to this client.
    // Idiomatic usage: client.Template().List(null) or
    // client.Template().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Template(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.TemplateEntity(this, entopts);
    }

    // UploadUrl returns a UploadUrl entity bound to this client.
    // Idiomatic usage: client.UploadUrl().List(null) or
    // client.UploadUrl().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase UploadUrl(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.UploadUrlEntity(this, entopts);
    }

    // Usage returns a Usage entity bound to this client.
    // Idiomatic usage: client.Usage().List(null) or
    // client.Usage().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Usage(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.UsageEntity(this, entopts);
    }

    // UsageMachine returns a UsageMachine entity bound to this client.
    // Idiomatic usage: client.UsageMachine().List(null) or
    // client.UsageMachine().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase UsageMachine(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.UsageMachineEntity(this, entopts);
    }

    // Webhook returns a Webhook entity bound to this client.
    // Idiomatic usage: client.Webhook().List(null) or
    // client.Webhook().Load(new() { ["id"] = ... }).
    public InstaboxEntityBase Webhook(Dictionary<string, object?>? entopts = null)
    {
        return new global::InstaboxSdk.Entity.WebhookEntity(this, entopts);
    }


    public static InstaboxSDK TestSDK(Dictionary<string, object?>? testopts,
        Dictionary<string, object?>? sdkopts)
    {
        sdkopts = global::Voxgig.Struct.StructUtils.Clone(sdkopts ?? new Dictionary<string, object?>())
            as Dictionary<string, object?> ?? new Dictionary<string, object?>();

        testopts = global::Voxgig.Struct.StructUtils.Clone(testopts ?? new Dictionary<string, object?>())
            as Dictionary<string, object?> ?? new Dictionary<string, object?>();
        testopts["active"] = true;

        global::Voxgig.Struct.StructUtils.SetPath(sdkopts, global::Voxgig.Struct.StructUtils.Jt("feature", "test"), testopts);

        var sdk = new InstaboxSDK(sdkopts)
        {
            Mode = "test",
        };

        return sdk;
    }
}
