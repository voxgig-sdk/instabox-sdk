"use strict";
// Instabox TypeScript SDK
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
Object.defineProperty(exports, "__esModule", { value: true });
exports.SDK = exports.binary = exports.InstaboxSDK = exports.InstaboxEntityBase = exports.BinarySource = exports.BaseFeature = exports.sekreto = exports.config = exports.stdutil = void 0;
const ActivityLeaseEntity_1 = require("./entity/ActivityLeaseEntity");
const AppEntity_1 = require("./entity/AppEntity");
const AppTemplateEntity_1 = require("./entity/AppTemplateEntity");
const DeliveryEntity_1 = require("./entity/DeliveryEntity");
const ExecHistoryEntryEntity_1 = require("./entity/ExecHistoryEntryEntity");
const ExportEntity_1 = require("./entity/ExportEntity");
const ExportSourceEntity_1 = require("./entity/ExportSourceEntity");
const FeedbackReportEntity_1 = require("./entity/FeedbackReportEntity");
const FileEntity_1 = require("./entity/FileEntity");
const GithubJobEntity_1 = require("./entity/GithubJobEntity");
const GithubJobStatEntity_1 = require("./entity/GithubJobStatEntity");
const GpuQueueEntity_1 = require("./entity/GpuQueueEntity");
const IdentityEntity_1 = require("./entity/IdentityEntity");
const InviteEntity_1 = require("./entity/InviteEntity");
const InviteCodeEntity_1 = require("./entity/InviteCodeEntity");
const MacQueueEntity_1 = require("./entity/MacQueueEntity");
const MachineEntity_1 = require("./entity/MachineEntity");
const MachineIdentityEntity_1 = require("./entity/MachineIdentityEntity");
const MachineLogEntity_1 = require("./entity/MachineLogEntity");
const MachineMetricEntity_1 = require("./entity/MachineMetricEntity");
const MachineSecretEntity_1 = require("./entity/MachineSecretEntity");
const MachineVaultEntity_1 = require("./entity/MachineVaultEntity");
const MeEntity_1 = require("./entity/MeEntity");
const MemberEntity_1 = require("./entity/MemberEntity");
const OomClaimEntity_1 = require("./entity/OomClaimEntity");
const OperationEntity_1 = require("./entity/OperationEntity");
const OrgEntity_1 = require("./entity/OrgEntity");
const PortEntity_1 = require("./entity/PortEntity");
const ProcessEntity_1 = require("./entity/ProcessEntity");
const SecretEntity_1 = require("./entity/SecretEntity");
const SecretImportEntity_1 = require("./entity/SecretImportEntity");
const SnapshotEntity_1 = require("./entity/SnapshotEntity");
const SshTokenEntity_1 = require("./entity/SshTokenEntity");
const TemplateEntity_1 = require("./entity/TemplateEntity");
const UploadUrlEntity_1 = require("./entity/UploadUrlEntity");
const UsageEntity_1 = require("./entity/UsageEntity");
const UsageMachineEntity_1 = require("./entity/UsageMachineEntity");
const WebhookEntity_1 = require("./entity/WebhookEntity");
const node_util_1 = require("node:util");
const Config_1 = require("./Config");
Object.defineProperty(exports, "config", { enumerable: true, get: function () { return Config_1.config; } });
const InstaboxEntityBase_1 = require("./InstaboxEntityBase");
Object.defineProperty(exports, "InstaboxEntityBase", { enumerable: true, get: function () { return InstaboxEntityBase_1.InstaboxEntityBase; } });
const Utility_1 = require("./utility/Utility");
const ResultBodyUtility_1 = require("./utility/ResultBodyUtility");
const MediaUtility_1 = require("./utility/MediaUtility");
const MakeRequestUtility_1 = require("./utility/MakeRequestUtility");
const OptionUtility_1 = require("./utility/OptionUtility");
const ParamUtility_1 = require("./utility/ParamUtility");
const BinaryUtility_1 = require("./utility/BinaryUtility");
Object.defineProperty(exports, "BinarySource", { enumerable: true, get: function () { return BinaryUtility_1.BinarySource; } });
Object.defineProperty(exports, "binary", { enumerable: true, get: function () { return BinaryUtility_1.binary; } });
const BaseFeature_1 = require("./feature/base/BaseFeature");
Object.defineProperty(exports, "BaseFeature", { enumerable: true, get: function () { return BaseFeature_1.BaseFeature; } });
const sekreto = __importStar(require("./feature/secrets/sekreto"));
exports.sekreto = sekreto;
const stdutil = new Utility_1.Utility();
exports.stdutil = stdutil;
class InstaboxSDK {
    _mode = 'live';
    _options;
    _utility = new Utility_1.Utility();
    _features;
    _rootctx;
    _secrets;
    // Builds the file sources a binary field or a raw body takes.
    binary = (0, BinaryUtility_1.makeBinary)(this);
    constructor(options) {
        this._rootctx = this._utility.makeContext({
            client: this,
            utility: this._utility,
            config: Config_1.config,
            options,
            shared: new WeakMap()
        });
        this._options = this._utility.makeOptions(this._rootctx);
        for (const key of ['_options', '_rootctx', '_features']) {
            Object.defineProperty(this, key, {
                value: this[key], enumerable: false, writable: true, configurable: true
            });
        }
        const rootctx = this._rootctx;
        if (true === (0, OptionUtility_1.featureOption)(rootctx, 'test', 'active')) {
            this._mode = 'test';
        }
        this._rootctx.options = this._options;
        this._features = [];
        const featureAdd = this._utility.featureAdd;
        const featureInit = this._utility.featureInit;
        // Add features in the resolved order (makeOptions puts an explicit
        // array order first, else defaults to test-first). Ordering matters:
        // the `test` feature installs the base mock transport and the features
        // whose model declares `transport: 'wrap'` wrap whatever is current,
        // so `test` must be added before them to sit at the base of the chain.
        const extend = (0, OptionUtility_1.option)(rootctx, OptionUtility_1.OPTION.extend) || [];
        const featureorder = (0, OptionUtility_1.option)(rootctx, OptionUtility_1.DERIVED.featureorder) || [];
        const placed = new Set();
        for (const fname of featureorder) {
            if ((0, OptionUtility_1.featureOption)(rootctx, fname, 'active')) {
                // An active name with no generated class is legal when an
                // extend-supplied instance carries that name (station's adopt
                // path): the instance takes the slot the order gives its name.
                const carried = this._rootctx.config.hasFeature(fname) ? undefined :
                    extend.find((f) => fname === f.name);
                if (null != carried) {
                    placed.add(carried);
                    featureAdd(this._rootctx, carried);
                    continue;
                }
                featureAdd(this._rootctx, this._rootctx.config.makeFeature(fname));
            }
        }
        // An extend feature is active by its option, else by its own flag.
        for (let f of extend) {
            const fa = (0, OptionUtility_1.featureOption)(rootctx, f.name, 'active');
            if (!placed.has(f) && (true === fa || (null == fa && true === f.active))) {
                featureAdd(this._rootctx, f);
            }
        }
        // A signer wraps the base transport wherever it sits in the order: it
        // inits after the last base feature and before every wrapping one.
        const role = (f) => this._rootctx.config.feature[f.name]?.transport;
        const rest = this._features.filter((f) => 'sign' !== role(f));
        const at = rest.map(role).lastIndexOf('base') + 1;
        const signers = this._features.filter((f) => 'sign' === role(f));
        for (let f of [...rest.slice(0, at), ...signers, ...rest.slice(at)]) {
            featureInit(this._rootctx, f);
        }
        const featureHook = this._utility.featureHook;
        featureHook(this._rootctx, 'PostConstruct');
    }
    options() {
        return this._utility.struct.clone(this._options);
    }
    utility() {
        return this._utility.struct.clone(this._utility);
    }
    secrets() {
        return this._secrets && this._secrets.sekreto();
    }
    async prepare(fetchargs) {
        const utility = this._utility;
        const struct = utility.struct;
        const clone = struct.clone;
        const { makeContext, makeFetchDef, prepareHeaders, prepareAuth, } = utility;
        fetchargs = fetchargs || {};
        let ctx = makeContext({
            opname: 'prepare',
            ctrl: fetchargs.ctrl || {},
        }, this._rootctx);
        const method = String(fetchargs.method || 'GET').toUpperCase();
        if (!(0, OptionUtility_1.allows)((0, OptionUtility_1.option)(ctx, OptionUtility_1.DERIVED.allowmethod), method)) {
            return ctx.error('spec_method_allow', 'Method "' + method +
                '" not allowed by SDK option ' + OptionUtility_1.OPTION['allow.method'].path + ' value: "' +
                (0, OptionUtility_1.option)(ctx, OptionUtility_1.OPTION['allow.method']) + '"');
        }
        const spec = {
            base: (0, OptionUtility_1.option)(ctx, OptionUtility_1.OPTION.base),
            prefix: (0, OptionUtility_1.option)(ctx, OptionUtility_1.OPTION['path.prefix']),
            suffix: (0, OptionUtility_1.option)(ctx, OptionUtility_1.OPTION['path.suffix']),
            path: fetchargs.path || '',
            method,
            params: (0, ParamUtility_1.directParams)(ctx, fetchargs.path, fetchargs.params),
            query: fetchargs.query || {},
            headers: prepareHeaders(ctx),
            body: fetchargs.body,
            step: 'start',
        };
        ctx.spec = spec;
        if (fetchargs.headers) {
            const uheaders = fetchargs.headers;
            for (let key in uheaders) {
                spec.headers[key] = uheaders[key];
            }
        }
        // A raw request has no point to declare its response type, so it asks
        // for the JSON it reads: an API that negotiates on Accept otherwise
        // answers in its own default format. A caller's own accept wins.
        if (!Object.keys(spec.headers).some((key) => 'accept' === key.toLowerCase())) {
            spec.headers.accept = 'application/json';
        }
        if (null != this._secrets) {
            try {
                await this._secrets.resolve();
            }
            catch (err) {
                return err instanceof Error ? err : new Error(String(err));
            }
        }
        const authResult = prepareAuth(ctx);
        if (authResult instanceof Error) {
            return authResult;
        }
        return makeFetchDef(ctx);
    }
    // Raw endpoint access is operator-controllable, like every entity op.
    // Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
    // either one reaches the same endpoint.
    async direct(fetchargs) {
        if (!(0, OptionUtility_1.allows)((0, OptionUtility_1.option)(this._rootctx, OptionUtility_1.DERIVED.allowop), 'direct')) {
            return {
                ok: false,
                err: new Error('InstaboxSDK: direct: operation not allowed by' +
                    ' SDK option ' + OptionUtility_1.OPTION['allow.op'].path + ' value: "' +
                    (0, OptionUtility_1.option)(this._rootctx, OptionUtility_1.OPTION['allow.op']) + '"'),
            };
        }
        return this._rawRequest(fetchargs);
    }
    // Ungated request path shared by direct() and graphql(), each of which
    // checks its own allow.op token first. Private, rather than a flag on
    // fetchargs: a caller-supplied marker would let anyone opt straight back
    // out of the gate by passing it.
    async _rawRequest(fetchargs) {
        const utility = this._utility;
        const fetcher = utility.fetcher;
        const makeContext = utility.makeContext;
        const fetchdef = await this.prepare(fetchargs);
        if (fetchdef instanceof Error) {
            return { ok: false, err: utility.clean(this._rootctx, fetchdef) };
        }
        let ctx = makeContext({
            opname: 'direct',
            ctrl: (fetchargs || {}).ctrl || {},
        }, this._rootctx);
        try {
            if (true === fetchdef.signal?.aborted) {
                throw fetchdef.signal.reason;
            }
            const fetched = await fetcher(ctx, fetchdef.url, fetchdef);
            if (null == fetched) {
                return { ok: false, err: ctx.error('direct_no_response', 'response: undefined') };
            }
            else if (fetched instanceof Error) {
                return { ok: false, err: utility.clean(ctx, (0, MakeRequestUtility_1.abortError)(ctx, fetched)) };
            }
            const status = fetched.status;
            // No body responses (204 No Content, 304 Not Modified) and explicit
            // zero content-length must skip JSON parsing — fetched.json() would
            // throw `Unexpected end of JSON input` on an empty body.
            const headers = fetched.headers;
            const empty = (0, ResultBodyUtility_1.noBody)(status, headers);
            let json = undefined;
            let text = empty ? '' : undefined;
            let err = undefined;
            if (!empty) {
                try {
                    const raw = fetched;
                    if ('function' === typeof raw.text) {
                        text = await raw.text();
                        json = '' === text.trim() ? undefined : JSON.parse(text);
                    }
                    else {
                        json = 'function' === typeof fetched.json ? await fetched.json() : fetched.json;
                    }
                }
                catch (parseErr) {
                    if ('SyntaxError' !== parseErr?.name) {
                        throw parseErr;
                    }
                    text = text ?? parseErr.text;
                    err = (0, ResultBodyUtility_1.unreadableBody)(ctx, {
                        status, headers, text, sent: fetchdef.headers,
                        failed: 200 <= status && status < 300 ? undefined :
                            ctx.error('request_status', 'request: ' + status + ': ' + fetched.statusText),
                    });
                }
            }
            // Bytes are not text: decoding them would invent characters.
            const verbatim = 'string' === typeof text &&
                !(0, MediaUtility_1.isBinaryResponse)(undefined, (0, MediaUtility_1.headerValue)(headers, 'content-type'));
            return {
                ok: null == err && status >= 200 && status < 300,
                status,
                headers: fetched.headers,
                data: json,
                ...(verbatim ? { text } : {}),
                ...(null == err ? {} : { err: utility.clean(ctx, err) }),
            };
        }
        catch (err) {
            return { ok: false, err: utility.clean(ctx, (0, MakeRequestUtility_1.abortError)(ctx, err)) };
        }
    }
    async graphql(query, variables, ctrl) {
        if (!(0, OptionUtility_1.allows)((0, OptionUtility_1.option)(this._rootctx, OptionUtility_1.DERIVED.allowop), 'graphql')) {
            return {
                ok: false,
                err: new Error('InstaboxSDK: graphql: operation not allowed by' +
                    ' SDK option ' + OptionUtility_1.OPTION['allow.op'].path + ' value: "' +
                    (0, OptionUtility_1.option)(this._rootctx, OptionUtility_1.OPTION['allow.op']) + '"'),
            };
        }
        const res = await this._rawRequest({
            method: 'POST',
            headers: { 'content-type': 'application/json' },
            body: { query, variables: variables || {} },
            ctrl,
        });
        // Errors are read BEFORE any status check: a GraphQL parse or validation
        // failure comes back as HTTP 400 carrying the standard { errors: [...] }
        // body, and the raw path represents a non-2xx as { ok: false } with no
        // err — so returning early on status would discard the server's own
        // diagnostics, which are the only useful part of that response.
        const errors = null == res.data ? undefined : res.data.errors;
        if (null != errors && Array.isArray(errors) && 0 < errors.length) {
            const first = errors[0] || {};
            const err = new Error('InstaboxSDK: graphql: ' +
                (first.message || 'graphql error'));
            err.graphql = errors;
            return {
                ok: false, status: res.status, headers: res.headers, err, data: res.data,
                ...(null == res.text ? {} : { text: res.text }),
            };
        }
        return res;
    }
    // Entity access: `client.ActivityLease().list()` / `client.ActivityLease().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ActivityLease(entopts) {
        const self = this;
        return new ActivityLeaseEntity_1.ActivityLeaseEntity(self, entopts);
    }
    // Entity access: `client.App().list()` / `client.App().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    App(entopts) {
        const self = this;
        return new AppEntity_1.AppEntity(self, entopts);
    }
    // Entity access: `client.AppTemplate().list()` / `client.AppTemplate().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    AppTemplate(entopts) {
        const self = this;
        return new AppTemplateEntity_1.AppTemplateEntity(self, entopts);
    }
    // Entity access: `client.Delivery().list()` / `client.Delivery().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Delivery(entopts) {
        const self = this;
        return new DeliveryEntity_1.DeliveryEntity(self, entopts);
    }
    // Entity access: `client.ExecHistoryEntry().list()` / `client.ExecHistoryEntry().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ExecHistoryEntry(entopts) {
        const self = this;
        return new ExecHistoryEntryEntity_1.ExecHistoryEntryEntity(self, entopts);
    }
    // Entity access: `client.Export().list()` / `client.Export().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Export(entopts) {
        const self = this;
        return new ExportEntity_1.ExportEntity(self, entopts);
    }
    // Entity access: `client.ExportSource().list()` / `client.ExportSource().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    ExportSource(entopts) {
        const self = this;
        return new ExportSourceEntity_1.ExportSourceEntity(self, entopts);
    }
    // Entity access: `client.FeedbackReport().list()` / `client.FeedbackReport().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    FeedbackReport(entopts) {
        const self = this;
        return new FeedbackReportEntity_1.FeedbackReportEntity(self, entopts);
    }
    // Entity access: `client.File().list()` / `client.File().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    File(entopts) {
        const self = this;
        return new FileEntity_1.FileEntity(self, entopts);
    }
    // Entity access: `client.GithubJob().list()` / `client.GithubJob().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    GithubJob(entopts) {
        const self = this;
        return new GithubJobEntity_1.GithubJobEntity(self, entopts);
    }
    // Entity access: `client.GithubJobStat().list()` / `client.GithubJobStat().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    GithubJobStat(entopts) {
        const self = this;
        return new GithubJobStatEntity_1.GithubJobStatEntity(self, entopts);
    }
    // Entity access: `client.GpuQueue().list()` / `client.GpuQueue().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    GpuQueue(entopts) {
        const self = this;
        return new GpuQueueEntity_1.GpuQueueEntity(self, entopts);
    }
    // Entity access: `client.Identity().list()` / `client.Identity().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Identity(entopts) {
        const self = this;
        return new IdentityEntity_1.IdentityEntity(self, entopts);
    }
    // Entity access: `client.Invite().list()` / `client.Invite().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Invite(entopts) {
        const self = this;
        return new InviteEntity_1.InviteEntity(self, entopts);
    }
    // Entity access: `client.InviteCode().list()` / `client.InviteCode().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    InviteCode(entopts) {
        const self = this;
        return new InviteCodeEntity_1.InviteCodeEntity(self, entopts);
    }
    // Entity access: `client.MacQueue().list()` / `client.MacQueue().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    MacQueue(entopts) {
        const self = this;
        return new MacQueueEntity_1.MacQueueEntity(self, entopts);
    }
    // Entity access: `client.Machine().list()` / `client.Machine().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Machine(entopts) {
        const self = this;
        return new MachineEntity_1.MachineEntity(self, entopts);
    }
    // Entity access: `client.MachineIdentity().list()` / `client.MachineIdentity().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    MachineIdentity(entopts) {
        const self = this;
        return new MachineIdentityEntity_1.MachineIdentityEntity(self, entopts);
    }
    // Entity access: `client.MachineLog().list()` / `client.MachineLog().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    MachineLog(entopts) {
        const self = this;
        return new MachineLogEntity_1.MachineLogEntity(self, entopts);
    }
    // Entity access: `client.MachineMetric().list()` / `client.MachineMetric().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    MachineMetric(entopts) {
        const self = this;
        return new MachineMetricEntity_1.MachineMetricEntity(self, entopts);
    }
    // Entity access: `client.MachineSecret().list()` / `client.MachineSecret().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    MachineSecret(entopts) {
        const self = this;
        return new MachineSecretEntity_1.MachineSecretEntity(self, entopts);
    }
    // Entity access: `client.MachineVault().list()` / `client.MachineVault().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    MachineVault(entopts) {
        const self = this;
        return new MachineVaultEntity_1.MachineVaultEntity(self, entopts);
    }
    // Entity access: `client.Me().list()` / `client.Me().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Me(entopts) {
        const self = this;
        return new MeEntity_1.MeEntity(self, entopts);
    }
    // Entity access: `client.Member().list()` / `client.Member().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Member(entopts) {
        const self = this;
        return new MemberEntity_1.MemberEntity(self, entopts);
    }
    // Entity access: `client.OomClaim().list()` / `client.OomClaim().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    OomClaim(entopts) {
        const self = this;
        return new OomClaimEntity_1.OomClaimEntity(self, entopts);
    }
    // Entity access: `client.Operation().list()` / `client.Operation().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Operation(entopts) {
        const self = this;
        return new OperationEntity_1.OperationEntity(self, entopts);
    }
    // Entity access: `client.Org().list()` / `client.Org().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Org(entopts) {
        const self = this;
        return new OrgEntity_1.OrgEntity(self, entopts);
    }
    // Entity access: `client.Port().list()` / `client.Port().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Port(entopts) {
        const self = this;
        return new PortEntity_1.PortEntity(self, entopts);
    }
    // Entity access: `client.Process().list()` / `client.Process().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Process(entopts) {
        const self = this;
        return new ProcessEntity_1.ProcessEntity(self, entopts);
    }
    // Entity access: `client.Secret().list()` / `client.Secret().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Secret(entopts) {
        const self = this;
        return new SecretEntity_1.SecretEntity(self, entopts);
    }
    // Entity access: `client.SecretImport().list()` / `client.SecretImport().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    SecretImport(entopts) {
        const self = this;
        return new SecretImportEntity_1.SecretImportEntity(self, entopts);
    }
    // Entity access: `client.Snapshot().list()` / `client.Snapshot().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Snapshot(entopts) {
        const self = this;
        return new SnapshotEntity_1.SnapshotEntity(self, entopts);
    }
    // Entity access: `client.SshToken().list()` / `client.SshToken().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    SshToken(entopts) {
        const self = this;
        return new SshTokenEntity_1.SshTokenEntity(self, entopts);
    }
    // Entity access: `client.Template().list()` / `client.Template().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Template(entopts) {
        const self = this;
        return new TemplateEntity_1.TemplateEntity(self, entopts);
    }
    // Entity access: `client.UploadUrl().list()` / `client.UploadUrl().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    UploadUrl(entopts) {
        const self = this;
        return new UploadUrlEntity_1.UploadUrlEntity(self, entopts);
    }
    // Entity access: `client.Usage().list()` / `client.Usage().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Usage(entopts) {
        const self = this;
        return new UsageEntity_1.UsageEntity(self, entopts);
    }
    // Entity access: `client.UsageMachine().list()` / `client.UsageMachine().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    UsageMachine(entopts) {
        const self = this;
        return new UsageMachineEntity_1.UsageMachineEntity(self, entopts);
    }
    // Entity access: `client.Webhook().list()` / `client.Webhook().load({ id })`.
    // The argument holds the entity option `active` and, under any other
    // name, the match the entity starts with: a parent path parameter.
    Webhook(entopts) {
        const self = this;
        return new WebhookEntity_1.WebhookEntity(self, entopts);
    }
    static test(testoptsarg, sdkoptsarg) {
        const struct = stdutil.struct;
        const setpath = struct.setpath;
        const getdef = struct.getdef;
        const clone = struct.clone;
        const setprop = struct.setprop;
        const isnode = struct.isnode;
        const sdkopts = getdef(clone(sdkoptsarg), {});
        const testopts = getdef(clone(testoptsarg), {});
        setprop(testopts, 'active', true);
        setpath(sdkopts, OptionUtility_1.OPTION.feature.path + '.test', isnode(testopts) ? {} : testopts);
        for (const key of isnode(testopts) ? Object.keys(testopts) : []) {
            setpath(sdkopts, (0, OptionUtility_1.featurePath)('test', key), testopts[key]);
        }
        const testsdk = new InstaboxSDK(sdkopts);
        testsdk._mode = 'test';
        return testsdk;
    }
    tester(testopts, sdkopts) {
        return InstaboxSDK.test(testopts, sdkopts);
    }
    toJSON() {
        return { name: 'Instabox' };
    }
    toString() {
        return 'Instabox ' + this._utility.struct.jsonify(this.toJSON());
    }
    [node_util_1.inspect.custom]() {
        return this.toString();
    }
}
exports.InstaboxSDK = InstaboxSDK;
const SDK = InstaboxSDK;
exports.SDK = SDK;
//# sourceMappingURL=InstaboxSDK.js.map