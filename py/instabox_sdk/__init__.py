# Instabox SDK

from instabox_sdk.utility.voxgig_struct import voxgig_struct as vs
from instabox_sdk.core.utility_type import InstaboxUtility
from instabox_sdk.core.spec import InstaboxSpec
from instabox_sdk.core import helpers
from instabox_sdk.utility.option import (
    DERIVED, OPTION, allows, feature_option, feature_path, option)
from instabox_sdk.utility.param import direct_params
from instabox_sdk.utility.result_body import unreadable_body
from instabox_sdk.utility.media import header_value, is_binary_response
from instabox_sdk.core.binary_source import BinarySource, ClientBinary, binary

# Load utility registration (populates Utility._registrar)
from instabox_sdk.utility import register

# Load features
from instabox_sdk.feature.base_feature import InstaboxBaseFeature
from instabox_sdk.features import _has_feature, _make_feature


class InstaboxSDK:
    # The options hold the credential. A slot keeps them reachable as
    # `client.options` and out of `vars(client)` and every attribute dump;
    # the dict entry keeps the instance open for everything else.
    __slots__ = ("_options", "__dict__")

    def __init__(self, options=None):
        self.mode = "live"
        # Builds the file sources a binary field or a raw body takes, per client:
        # the stream and path sources belong to the binary feature.
        self.binary = ClientBinary(self)
        self.features = []
        self._options = None

        utility = InstaboxUtility()
        self._utility = utility

        from instabox_sdk.config import shared_config
        config = shared_config()

        self._rootctx = utility.make_context({
            "client": self,
            "utility": utility,
            "config": config,
            "options": options if options is not None else {},
            "shared": {},
        }, None)

        self.options = utility.make_options(self._rootctx)

        rootctx = self._rootctx

        if feature_option(rootctx, "test", "active") is True:
            self.mode = "test"

        self._rootctx.options = self.options

        # Add features in the resolved order (make_options puts an explicit
        # list order first, else defaults to test-first). Ordering matters: the
        # `test` feature installs the base mock transport and the features
        # whose model declares `transport: 'wrap'` wrap whatever is
        # current, so `test` must be added before them to sit at the base.
        # Extension feature INSTANCES are held by the option table as the
        # caller gave them: make_options keeps them out of self.options, as
        # vs.clone flattens arbitrary objects.
        extend = option(rootctx, OPTION.get("extend"))
        if not isinstance(extend, list):
            extend = []
        def fname_of(f):
            return f.get("name") if isinstance(f, dict) else getattr(f, "name", None)

        placed = []
        featureorder = option(rootctx, DERIVED["featureorder"])
        for fname in featureorder if isinstance(featureorder, list) else []:
            if feature_option(rootctx, fname, "active") is True:
                # An active name with no generated feature class is
                # legal when an extend-supplied instance carries that
                # name (station's adopt path): the instance takes the
                # slot the order gives its name.
                carried = None if _has_feature(fname) else next(
                    (f for f in extend if fname == fname_of(f)), None)
                if carried is not None:
                    placed.append(carried)
                    utility.feature_add(self._rootctx, carried)
                    continue
                utility.feature_add(self._rootctx, _make_feature(fname))

        # An extend feature is active by its option, else by its own flag.
        def ext_active(f):
            name = fname_of(f)
            fa = None if name is None else feature_option(rootctx, name, "active")
            if fa is not None:
                return fa is True
            own = f.get("active") if isinstance(f, dict) else getattr(f, "active", None)
            return own is True

        for f in extend:
            if any(f is p for p in placed) or not ext_active(f):
                continue
            if isinstance(f, dict) or (hasattr(f, "get_name") and callable(f.get_name)):
                utility.feature_add(self._rootctx, f)

        # A signer wraps the base transport wherever it sits in the order: it
        # inits after the last base feature and before every wrapping one.
        def role(f):
            name = f.get("name") if isinstance(f, dict) else getattr(f, "name", None)
            return None if name is None else vs.getpath(config, ["feature", name, "transport"])
        rest = [f for f in self.features if "sign" != role(f)]
        roles = [role(f) for f in rest]
        at = len(roles) - roles[::-1].index("base") if "base" in roles else 0
        signers = [f for f in self.features if "sign" == role(f)]
        for f in rest[:at] + signers + rest[at:]:
            utility.feature_init(self._rootctx, f)

        utility.feature_hook(self._rootctx, "PostConstruct")

    @property
    def options(self):
        """The options as construction validated them. The client reads each
        one once, at construction: a change written into this map, or a new map
        assigned here, changes no request, so build another client for other
        options."""
        return self._options

    @options.setter
    def options(self, value):
        self._options = value

    def __repr__(self):
        return "InstaboxSDK(mode=" + repr(self.mode) + ")"

    def options_map(self):
        out = vs.clone(self.options)
        if isinstance(out, dict):
            return out
        return {}

    def get_utility(self):
        return InstaboxUtility.copy(self._utility)

    def get_root_ctx(self):
        return self._rootctx

    def secrets(self):
        _s = getattr(self, "_secrets", None)
        return None if _s is None else _s.sekreto()

    def prepare(self, fetchargs=None):
        utility = self._utility

        if fetchargs is None:
            fetchargs = {}

        ctrl = helpers.to_map(vs.getprop(fetchargs, "ctrl"))
        if ctrl is None:
            ctrl = {}

        ctx = utility.make_context({
            "opname": "prepare",
            "ctrl": ctrl,
        }, self._rootctx)

        if getattr(self, "_secrets", None) is not None:
            self._secrets.resolve()


        path = vs.getprop(fetchargs, "path") or ""
        if not isinstance(path, str):
            path = ""

        method = vs.getprop(fetchargs, "method") or "GET"
        if not isinstance(method, str):
            method = "GET"
        method = method.upper()

        if not allows(option(ctx, DERIVED["allowmethod"]), method):
            raise ctx.make_error("spec_method_allow",
                'Method "' + method + '" not allowed by SDK option ' +
                OPTION["allow.method"]["path"] + ' value: "' +
                str(option(ctx, OPTION["allow.method"])) + '"')

        params = direct_params(ctx, path, helpers.to_map(vs.getprop(fetchargs, "params")))
        query = helpers.to_map(vs.getprop(fetchargs, "query"))
        if query is None:
            query = {}

        headers = utility.prepare_headers(ctx)

        base = option(ctx, OPTION["base"]) or ""
        if not isinstance(base, str):
            base = ""
        prefix = option(ctx, OPTION["path.prefix"]) or ""
        if not isinstance(prefix, str):
            prefix = ""
        suffix = option(ctx, OPTION["path.suffix"]) or ""
        if not isinstance(suffix, str):
            suffix = ""

        ctx.spec = InstaboxSpec({
            "base": base,
            "prefix": prefix,
            "suffix": suffix,
            "path": path,
            "method": method,
            "params": params,
            "query": query,
            "headers": headers,
            "body": vs.getprop(fetchargs, "body"),
            "step": "start",
        })

        # Merge user-provided headers.
        uh = vs.getprop(fetchargs, "headers")
        if isinstance(uh, dict):
            for k, v in uh.items():
                ctx.spec.headers[k] = v

        # A raw request has no point to declare its response type, so it asks
        # for the JSON it reads: an API that negotiates on Accept otherwise
        # answers in its own default format. A caller's own accept wins.
        if not any(str(k).lower() == "accept" for k in ctx.spec.headers):
            ctx.spec.headers["accept"] = "application/json"

        _, err = utility.prepare_auth(ctx)
        if err is not None:
            raise err

        fetchdef, err = utility.make_fetch_def(ctx)
        if err is not None:
            raise err

        return fetchdef

    # Raw endpoint access is operator-controllable, like every entity op.
    # Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
    # either one reaches the same endpoint.
    def direct(self, fetchargs=None):
        if not self._op_allowed("direct"):
            return self._op_denied("direct")

        return self._raw_request(fetchargs)

    # Is this raw-access op permitted by the SDK's allow.op option?
    def _op_allowed(self, op):
        return allows(option(self._rootctx, DERIVED["allowop"]), op)

    def _op_denied(self, op):
        allow_op = option(self._rootctx, OPTION["allow.op"])
        return {
            "ok": False,
            "err": Exception(
                "InstaboxSDK: " + op + ": operation not allowed by"
                " SDK option " + OPTION["allow.op"]["path"] +
                ' value: "' + str(allow_op) + '"'),
        }

    # Ungated request path shared by direct and graphql, each of which checks
    # its own allow.op token first. Private, rather than a flag on fetchargs:
    # a caller-supplied marker would let anyone opt straight back out of the
    # gate by passing it.
    def _raw_request(self, fetchargs=None):
        utility = self._utility

        try:
            fetchdef = self.prepare(fetchargs)
        except Exception as err:
            # direct() is the raw-HTTP escape hatch: it never raises, it
            # returns a result object callers branch on via result["ok"].
            # That error never passes through make_error, so it is cleaned.
            return {"ok": False, "err": utility.clean(self._rootctx, err)}

        if fetchargs is None:
            fetchargs = {}
        ctrl = helpers.to_map(vs.getprop(fetchargs, "ctrl"))
        if ctrl is None:
            ctrl = {}

        ctx = utility.make_context({
            "opname": "direct",
            "ctrl": ctrl,
        }, self._rootctx)

        url = fetchdef.get("url", "")
        fetched, fetch_err = utility.fetcher(ctx, url, fetchdef)

        if fetch_err is not None:
            return {"ok": False, "err": utility.clean(ctx, fetch_err)}

        if fetched is None:
            return {
                "ok": False,
                "err": ctx.make_error("direct_no_response", "response: undefined"),
            }

        if isinstance(fetched, dict):
            status = helpers.to_int(vs.getprop(fetched, "status"))
            headers = vs.getprop(fetched, "headers") or {}

            # No-body responses (204, 304) and explicit zero content-length
            # must skip JSON parsing — calling json() on an empty body raises.
            content_length = None
            if isinstance(headers, dict):
                content_length = headers.get("content-length")
            no_body = status in (204, 304) or str(content_length) == "0"

            json_data = None
            body_err = None
            if not no_body:
                jf = vs.getprop(fetched, "json")
                if callable(jf):
                    try:
                        json_data = jf()
                    except Exception:
                        # Non-JSON body (e.g. text/plain, text/html). Surface
                        # status + headers but leave data as None.
                        json_data = None
                if vs.getprop(fetched, "unreadable") is True:
                    failed = None if 200 <= status < 300 else ctx.make_error(
                        "request_status",
                        "request: " + str(status) + ": " + str(vs.getprop(fetched, "statusText")))
                    body_err = unreadable_body(ctx, status, headers, vs.getprop(fetched, "body"),
                                               fetchdef.get("headers"), failed)

            out = {
                "ok": body_err is None and status >= 200 and status < 300,
                "status": status,
                "headers": headers,
                "data": json_data,
            }
            # Bytes are not text: decoding them would invent characters.
            text = "" if no_body else vs.getprop(fetched, "body")
            if isinstance(text, str) and \
                    not is_binary_response(None, header_value(headers, "content-type")):
                out["text"] = text
            if body_err is not None:
                out["err"] = utility.clean(ctx, body_err)
            return out

        return {
            "ok": False,
            "err": ctx.make_error("direct_invalid", "invalid response type"),
        }

    # Raw GraphQL access: the pressure valve that makes the generated
    # surface's deliberate omissions (per-call selection sets, typed filter
    # builders, batching, subscriptions) livable — the whole schema stays
    # reachable.
    #
    # Thin wrapper over the same prepare/fetch path direct uses, with the one
    # thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP 200
    # as a top-level `errors` array, so status alone would report a failed
    # query as ok.
    #
    # NOTE: like direct, this bypasses the feature pipeline: no feature
    # hook runs on this path.
    def graphql(self, query, variables=None, ctrl=None):
        if not self._op_allowed("graphql"):
            return self._op_denied("graphql")

        res = self._raw_request({
            "method": "POST",
            "headers": {"content-type": "application/json"},
            "body": {"query": query, "variables": variables or {}},
            "ctrl": ctrl or {},
        })

        # Errors are read BEFORE any status check: a GraphQL parse or
        # validation failure comes back as HTTP 400 carrying the standard
        # { errors: [...] } body, and the raw path represents a non-2xx as
        # ok:False with no err — so returning early on status would discard
        # the server's own diagnostics, which are the only useful part of
        # that response.
        errors = vs.getpath(res, "data.errors")

        if isinstance(errors, list) and 0 < len(errors):
            first = errors[0] if isinstance(errors[0], dict) else {}
            msg = first.get("message") or "graphql error"
            res["ok"] = False
            res["err"] = Exception("InstaboxSDK: graphql: " + str(msg))
            res["graphql"] = errors

        return res


    def ActivityLease(self, data=None) -> "ActivityLeaseEntity":
        """Entity factory: client.ActivityLease().list() / client.ActivityLease().load({"id": ...})."""
        from instabox_sdk.entity.activity_lease_entity import ActivityLeaseEntity
        return ActivityLeaseEntity(self, data)


    def App(self, data=None) -> "AppEntity":
        """Entity factory: client.App().list() / client.App().load({"id": ...})."""
        from instabox_sdk.entity.app_entity import AppEntity
        return AppEntity(self, data)


    def AppTemplate(self, data=None) -> "AppTemplateEntity":
        """Entity factory: client.AppTemplate().list() / client.AppTemplate().load({"id": ...})."""
        from instabox_sdk.entity.app_template_entity import AppTemplateEntity
        return AppTemplateEntity(self, data)


    def Delivery(self, data=None) -> "DeliveryEntity":
        """Entity factory: client.Delivery().list() / client.Delivery().load({"id": ...})."""
        from instabox_sdk.entity.delivery_entity import DeliveryEntity
        return DeliveryEntity(self, data)


    def ExecHistoryEntry(self, data=None) -> "ExecHistoryEntryEntity":
        """Entity factory: client.ExecHistoryEntry().list() / client.ExecHistoryEntry().load({"id": ...})."""
        from instabox_sdk.entity.exec_history_entry_entity import ExecHistoryEntryEntity
        return ExecHistoryEntryEntity(self, data)


    def Export(self, data=None) -> "ExportEntity":
        """Entity factory: client.Export().list() / client.Export().load({"id": ...})."""
        from instabox_sdk.entity.export_entity import ExportEntity
        return ExportEntity(self, data)


    def ExportSource(self, data=None) -> "ExportSourceEntity":
        """Entity factory: client.ExportSource().list() / client.ExportSource().load({"id": ...})."""
        from instabox_sdk.entity.export_source_entity import ExportSourceEntity
        return ExportSourceEntity(self, data)


    def FeedbackReport(self, data=None) -> "FeedbackReportEntity":
        """Entity factory: client.FeedbackReport().list() / client.FeedbackReport().load({"id": ...})."""
        from instabox_sdk.entity.feedback_report_entity import FeedbackReportEntity
        return FeedbackReportEntity(self, data)


    def File(self, data=None) -> "FileEntity":
        """Entity factory: client.File().list() / client.File().load({"id": ...})."""
        from instabox_sdk.entity.file_entity import FileEntity
        return FileEntity(self, data)


    def GithubJob(self, data=None) -> "GithubJobEntity":
        """Entity factory: client.GithubJob().list() / client.GithubJob().load({"id": ...})."""
        from instabox_sdk.entity.github_job_entity import GithubJobEntity
        return GithubJobEntity(self, data)


    def GithubJobStat(self, data=None) -> "GithubJobStatEntity":
        """Entity factory: client.GithubJobStat().list() / client.GithubJobStat().load({"id": ...})."""
        from instabox_sdk.entity.github_job_stat_entity import GithubJobStatEntity
        return GithubJobStatEntity(self, data)


    def GpuQueue(self, data=None) -> "GpuQueueEntity":
        """Entity factory: client.GpuQueue().list() / client.GpuQueue().load({"id": ...})."""
        from instabox_sdk.entity.gpu_queue_entity import GpuQueueEntity
        return GpuQueueEntity(self, data)


    def Identity(self, data=None) -> "IdentityEntity":
        """Entity factory: client.Identity().list() / client.Identity().load({"id": ...})."""
        from instabox_sdk.entity.identity_entity import IdentityEntity
        return IdentityEntity(self, data)


    def Invite(self, data=None) -> "InviteEntity":
        """Entity factory: client.Invite().list() / client.Invite().load({"id": ...})."""
        from instabox_sdk.entity.invite_entity import InviteEntity
        return InviteEntity(self, data)


    def InviteCode(self, data=None) -> "InviteCodeEntity":
        """Entity factory: client.InviteCode().list() / client.InviteCode().load({"id": ...})."""
        from instabox_sdk.entity.invite_code_entity import InviteCodeEntity
        return InviteCodeEntity(self, data)


    def MacQueue(self, data=None) -> "MacQueueEntity":
        """Entity factory: client.MacQueue().list() / client.MacQueue().load({"id": ...})."""
        from instabox_sdk.entity.mac_queue_entity import MacQueueEntity
        return MacQueueEntity(self, data)


    def Machine(self, data=None) -> "MachineEntity":
        """Entity factory: client.Machine().list() / client.Machine().load({"id": ...})."""
        from instabox_sdk.entity.machine_entity import MachineEntity
        return MachineEntity(self, data)


    def MachineIdentity(self, data=None) -> "MachineIdentityEntity":
        """Entity factory: client.MachineIdentity().list() / client.MachineIdentity().load({"id": ...})."""
        from instabox_sdk.entity.machine_identity_entity import MachineIdentityEntity
        return MachineIdentityEntity(self, data)


    def MachineLog(self, data=None) -> "MachineLogEntity":
        """Entity factory: client.MachineLog().list() / client.MachineLog().load({"id": ...})."""
        from instabox_sdk.entity.machine_log_entity import MachineLogEntity
        return MachineLogEntity(self, data)


    def MachineMetric(self, data=None) -> "MachineMetricEntity":
        """Entity factory: client.MachineMetric().list() / client.MachineMetric().load({"id": ...})."""
        from instabox_sdk.entity.machine_metric_entity import MachineMetricEntity
        return MachineMetricEntity(self, data)


    def MachineSecret(self, data=None) -> "MachineSecretEntity":
        """Entity factory: client.MachineSecret().list() / client.MachineSecret().load({"id": ...})."""
        from instabox_sdk.entity.machine_secret_entity import MachineSecretEntity
        return MachineSecretEntity(self, data)


    def MachineVault(self, data=None) -> "MachineVaultEntity":
        """Entity factory: client.MachineVault().list() / client.MachineVault().load({"id": ...})."""
        from instabox_sdk.entity.machine_vault_entity import MachineVaultEntity
        return MachineVaultEntity(self, data)


    def Me(self, data=None) -> "MeEntity":
        """Entity factory: client.Me().list() / client.Me().load({"id": ...})."""
        from instabox_sdk.entity.me_entity import MeEntity
        return MeEntity(self, data)


    def Member(self, data=None) -> "MemberEntity":
        """Entity factory: client.Member().list() / client.Member().load({"id": ...})."""
        from instabox_sdk.entity.member_entity import MemberEntity
        return MemberEntity(self, data)


    def OomClaim(self, data=None) -> "OomClaimEntity":
        """Entity factory: client.OomClaim().list() / client.OomClaim().load({"id": ...})."""
        from instabox_sdk.entity.oom_claim_entity import OomClaimEntity
        return OomClaimEntity(self, data)


    def Operation(self, data=None) -> "OperationEntity":
        """Entity factory: client.Operation().list() / client.Operation().load({"id": ...})."""
        from instabox_sdk.entity.operation_entity import OperationEntity
        return OperationEntity(self, data)


    def Org(self, data=None) -> "OrgEntity":
        """Entity factory: client.Org().list() / client.Org().load({"id": ...})."""
        from instabox_sdk.entity.org_entity import OrgEntity
        return OrgEntity(self, data)


    def Port(self, data=None) -> "PortEntity":
        """Entity factory: client.Port().list() / client.Port().load({"id": ...})."""
        from instabox_sdk.entity.port_entity import PortEntity
        return PortEntity(self, data)


    def Process(self, data=None) -> "ProcessEntity":
        """Entity factory: client.Process().list() / client.Process().load({"id": ...})."""
        from instabox_sdk.entity.process_entity import ProcessEntity
        return ProcessEntity(self, data)


    def Secret(self, data=None) -> "SecretEntity":
        """Entity factory: client.Secret().list() / client.Secret().load({"id": ...})."""
        from instabox_sdk.entity.secret_entity import SecretEntity
        return SecretEntity(self, data)


    def SecretImport(self, data=None) -> "SecretImportEntity":
        """Entity factory: client.SecretImport().list() / client.SecretImport().load({"id": ...})."""
        from instabox_sdk.entity.secret_import_entity import SecretImportEntity
        return SecretImportEntity(self, data)


    def Snapshot(self, data=None) -> "SnapshotEntity":
        """Entity factory: client.Snapshot().list() / client.Snapshot().load({"id": ...})."""
        from instabox_sdk.entity.snapshot_entity import SnapshotEntity
        return SnapshotEntity(self, data)


    def SshToken(self, data=None) -> "SshTokenEntity":
        """Entity factory: client.SshToken().list() / client.SshToken().load({"id": ...})."""
        from instabox_sdk.entity.ssh_token_entity import SshTokenEntity
        return SshTokenEntity(self, data)


    def Template(self, data=None) -> "TemplateEntity":
        """Entity factory: client.Template().list() / client.Template().load({"id": ...})."""
        from instabox_sdk.entity.template_entity import TemplateEntity
        return TemplateEntity(self, data)


    def UploadUrl(self, data=None) -> "UploadUrlEntity":
        """Entity factory: client.UploadUrl().list() / client.UploadUrl().load({"id": ...})."""
        from instabox_sdk.entity.upload_url_entity import UploadUrlEntity
        return UploadUrlEntity(self, data)


    def Usage(self, data=None) -> "UsageEntity":
        """Entity factory: client.Usage().list() / client.Usage().load({"id": ...})."""
        from instabox_sdk.entity.usage_entity import UsageEntity
        return UsageEntity(self, data)


    def UsageMachine(self, data=None) -> "UsageMachineEntity":
        """Entity factory: client.UsageMachine().list() / client.UsageMachine().load({"id": ...})."""
        from instabox_sdk.entity.usage_machine_entity import UsageMachineEntity
        return UsageMachineEntity(self, data)


    def Webhook(self, data=None) -> "WebhookEntity":
        """Entity factory: client.Webhook().list() / client.Webhook().load({"id": ...})."""
        from instabox_sdk.entity.webhook_entity import WebhookEntity
        return WebhookEntity(self, data)



    @classmethod
    def test(cls, testopts=None, sdkopts=None) -> "InstaboxSDK":
        if sdkopts is None:
            sdkopts = {}
        sdkopts = vs.clone(sdkopts)
        if not isinstance(sdkopts, dict):
            sdkopts = {}

        if testopts is None:
            testopts = {}
        testopts = vs.clone(testopts)
        if not isinstance(testopts, dict):
            testopts = {}
        testopts["active"] = True

        # Each test option goes where the model puts it.
        vs.setpath(sdkopts, OPTION["feature"]["path"] + ".test", {})
        for key, val in testopts.items():
            vs.setpath(sdkopts, feature_path("test", key), val)

        sdk = cls(sdkopts)
        sdk.mode = "test"

        return sdk


from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from instabox_sdk.entity.activity_lease_entity import ActivityLeaseEntity
    from instabox_sdk.entity.app_entity import AppEntity
    from instabox_sdk.entity.app_template_entity import AppTemplateEntity
    from instabox_sdk.entity.delivery_entity import DeliveryEntity
    from instabox_sdk.entity.exec_history_entry_entity import ExecHistoryEntryEntity
    from instabox_sdk.entity.export_entity import ExportEntity
    from instabox_sdk.entity.export_source_entity import ExportSourceEntity
    from instabox_sdk.entity.feedback_report_entity import FeedbackReportEntity
    from instabox_sdk.entity.file_entity import FileEntity
    from instabox_sdk.entity.github_job_entity import GithubJobEntity
    from instabox_sdk.entity.github_job_stat_entity import GithubJobStatEntity
    from instabox_sdk.entity.gpu_queue_entity import GpuQueueEntity
    from instabox_sdk.entity.identity_entity import IdentityEntity
    from instabox_sdk.entity.invite_entity import InviteEntity
    from instabox_sdk.entity.invite_code_entity import InviteCodeEntity
    from instabox_sdk.entity.mac_queue_entity import MacQueueEntity
    from instabox_sdk.entity.machine_entity import MachineEntity
    from instabox_sdk.entity.machine_identity_entity import MachineIdentityEntity
    from instabox_sdk.entity.machine_log_entity import MachineLogEntity
    from instabox_sdk.entity.machine_metric_entity import MachineMetricEntity
    from instabox_sdk.entity.machine_secret_entity import MachineSecretEntity
    from instabox_sdk.entity.machine_vault_entity import MachineVaultEntity
    from instabox_sdk.entity.me_entity import MeEntity
    from instabox_sdk.entity.member_entity import MemberEntity
    from instabox_sdk.entity.oom_claim_entity import OomClaimEntity
    from instabox_sdk.entity.operation_entity import OperationEntity
    from instabox_sdk.entity.org_entity import OrgEntity
    from instabox_sdk.entity.port_entity import PortEntity
    from instabox_sdk.entity.process_entity import ProcessEntity
    from instabox_sdk.entity.secret_entity import SecretEntity
    from instabox_sdk.entity.secret_import_entity import SecretImportEntity
    from instabox_sdk.entity.snapshot_entity import SnapshotEntity
    from instabox_sdk.entity.ssh_token_entity import SshTokenEntity
    from instabox_sdk.entity.template_entity import TemplateEntity
    from instabox_sdk.entity.upload_url_entity import UploadUrlEntity
    from instabox_sdk.entity.usage_entity import UsageEntity
    from instabox_sdk.entity.usage_machine_entity import UsageMachineEntity
    from instabox_sdk.entity.webhook_entity import WebhookEntity
