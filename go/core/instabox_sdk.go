package core

import (
	"encoding/json"
	"fmt"
	"strings"

	vs "github.com/voxgig-sdk/instabox-sdk/go/utility/struct"
)

type InstaboxSDK struct {
	Mode     string
	options  map[string]any
	utility  *Utility
	Features []Feature
	rootctx  *Context
	// Builds the file sources a binary field or a raw body takes.
	Binary BinaryMaker
	// The active binary feature, set by its Init.
	binarySeam BinarySeam
	// Signs a redirect hop the transport follows; set by a signing feature.
	Signer func(ctx *Context, fullurl string, fetchdef map[string]any) (map[string]any, error) `json:"-"`
}

func (sdk *InstaboxSDK) BinarySeam() BinarySeam {
	return sdk.binarySeam
}

func (sdk *InstaboxSDK) SetBinarySeam(seam BinarySeam) {
	sdk.binarySeam = seam
}

func NewInstaboxSDK(options map[string]any) (*InstaboxSDK, error) {
	sdk := &InstaboxSDK{
		Mode:     "live",
		Features: []Feature{},
	}
	sdk.Binary = BinaryMaker{client: sdk}

	sdk.utility = NewUtility()

	config := SharedConfig()

	sdk.rootctx = sdk.utility.MakeContext(map[string]any{
		"client":  sdk,
		"utility": sdk.utility,
		"config":  config,
		"options": options,
		"shared":  map[string]any{},
	}, nil)

	opts, err := sdk.utility.MakeOptions(sdk.rootctx)
	if err != nil {
		return nil, err
	}
	sdk.options = opts

	rootctx := sdk.rootctx

	if true == FeatureOption(rootctx, "test", "active") {
		sdk.Mode = "test"
	}

	sdk.rootctx.Options = sdk.options

	// Add features in the resolved order (MakeOptions puts an explicit array
	// order first, else defaults to test-first). Ordering matters: the `test`
	// feature installs the base mock transport and the features whose model
	// declares `transport: 'wrap'` wrap whatever is current, so `test`
	// must be added before them to sit at the base of the chain.
	active := func(fname string) bool {
		return true == FeatureOption(rootctx, fname, "active")
	}
	// An extend feature is active by its option, else by its own flag.
	extActive := func(feat Feature) bool {
		if ab, ok := FeatureOption(rootctx, feat.GetName(), "active").(bool); ok {
			return ab
		}
		return feat.GetActive()
	}

	extList, _ := Option(rootctx, OPTION["extend"]).([]any)
	carried := func(fname string) Feature {
		for _, f := range extList {
			if feat, ok := f.(Feature); ok && feat.GetName() == fname {
				return feat
			}
		}
		return nil
	}

	placed := map[Feature]bool{}
	featureorder, _ := Option(rootctx, DERIVED.FeatureOrder).([]string)
	for _, fname := range featureorder {
		if !active(fname) {
			continue
		}
		gen := makeFeature(fname)
		// An active name with no generated class is legal when an
		// extend-supplied instance carries that name (station's adopt
		// path): the instance takes the slot the order gives its name.
		if gen == nil || gen.GetName() != fname {
			if feat := carried(fname); feat != nil {
				placed[feat] = true
				sdk.utility.FeatureAdd(sdk.rootctx, feat)
				continue
			}
		}
		sdk.utility.FeatureAdd(sdk.rootctx, gen)
	}

	for _, f := range extList {
		if feat, ok := f.(Feature); ok && !placed[feat] && extActive(feat) {
			sdk.utility.FeatureAdd(sdk.rootctx, feat)
		}
	}

	// A signer wraps the base transport wherever it sits in the order: it
	// inits after the last base feature and before every wrapping one.
	role := func(f Feature) any {
		return vs.GetPath(config, []any{"feature", f.GetName(), "transport"})
	}
	rest, signers := []Feature{}, []Feature{}
	for _, f := range sdk.Features {
		if "sign" == role(f) {
			signers = append(signers, f)
		} else {
			rest = append(rest, f)
		}
	}
	at := 0
	for i, f := range rest {
		if "base" == role(f) {
			at = i + 1
		}
	}
	ordered := append(append(append([]Feature{}, rest[:at]...), signers...), rest[at:]...)
	for _, f := range ordered {
		sdk.utility.FeatureInit(sdk.rootctx, f)
	}

	sdk.utility.FeatureHook(sdk.rootctx, "PostConstruct")

	return sdk, nil
}

// The client holds the credential in its options, so a print or a JSON dump
// carries the name alone. Value receivers: a dereferenced client prints the
// same way.
func (sdk InstaboxSDK) String() string {
	return "Instabox " + vs.Jsonify(map[string]any{"name": "Instabox"},
		map[string]any{"indent": 0})
}

func (sdk InstaboxSDK) GoString() string {
	return sdk.String()
}

func (sdk InstaboxSDK) MarshalJSON() ([]byte, error) {
	return json.Marshal(map[string]any{"name": "Instabox"})
}

func (sdk *InstaboxSDK) OptionsMap() map[string]any {
	out := vs.Clone(sdk.options)
	if om, ok := out.(map[string]any); ok {
		return om
	}
	return map[string]any{}
}

func (sdk *InstaboxSDK) GetUtility() *Utility {
	return CopyUtility(sdk.utility)
}

func (sdk *InstaboxSDK) GetRootCtx() *Context {
	return sdk.rootctx
}

func (sdk *InstaboxSDK) Prepare(fetchargs map[string]any) (map[string]any, error) {
	utility := sdk.utility

	if fetchargs == nil {
		fetchargs = map[string]any{}
	}

	var ctrl map[string]any
	if c := vs.GetProp(fetchargs, "ctrl"); c != nil {
		if cm, ok := c.(map[string]any); ok {
			ctrl = cm
		}
	}
	if ctrl == nil {
		ctrl = map[string]any{}
	}

	ctx := utility.MakeContext(map[string]any{
		"opname": "prepare",
		"ctrl":   ctrl,
	}, sdk.rootctx)

	path, _ := vs.GetProp(fetchargs, "path").(string)
	method, _ := vs.GetProp(fetchargs, "method").(string)
	if method == "" {
		method = "GET"
	}
	method = strings.ToUpper(method)

	if !Allows(Option(ctx, DERIVED.AllowMethod), method) {
		allowMethod, _ := Option(ctx, OPTION["allow.method"]).(string)
		return nil, ctx.MakeError("spec_method_allow", "Method \""+method+
			"\" not allowed by SDK option "+OptionPath("allow.method")+" value: \""+allowMethod+"\"")
	}

	params := utility.DirectParams(ctx, path, ToMapAny(vs.GetProp(fetchargs, "params")))
	query := ToMapAny(vs.GetProp(fetchargs, "query"))
	if query == nil {
		query = map[string]any{}
	}

	headers := utility.PrepareHeaders(ctx)

	base, _ := Option(ctx, OPTION["base"]).(string)
	prefix, _ := Option(ctx, OPTION["path.prefix"]).(string)
	suffix, _ := Option(ctx, OPTION["path.suffix"]).(string)

	ctx.Spec = NewSpec(map[string]any{
		"base":    base,
		"prefix":  prefix,
		"suffix":  suffix,
		"path":    path,
		"method":  method,
		"params":  params,
		"query":   query,
		"headers": headers,
		"body":    vs.GetProp(fetchargs, "body"),
		"step":    "start",
	})

	// Merge user-provided headers.
	if uh := vs.GetProp(fetchargs, "headers"); uh != nil {
		if uhm, ok := uh.(map[string]any); ok {
			for k, v := range uhm {
				ctx.Spec.Headers[k] = v
			}
		}
	}

	// A raw request has no point to declare its response type, so it asks
	// for the JSON it reads: an API that negotiates on Accept otherwise
	// answers in its own default format. A caller's own accept wins.
	hasAccept := false
	for k := range ctx.Spec.Headers {
		if strings.ToLower(k) == "accept" {
			hasAccept = true
			break
		}
	}
	if !hasAccept {
		ctx.Spec.Headers["accept"] = "application/json"
	}

	_, err := utility.PrepareAuth(ctx)
	if err != nil {
		return nil, err
	}

	return utility.MakeFetchDef(ctx)
}

// Raw endpoint access is operator-controllable, like every entity op.
// Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
// either one reaches the same endpoint.
func (sdk *InstaboxSDK) Direct(fetchargs map[string]any) (map[string]any, error) {
	if !sdk.opAllowed("direct") {
		return sdk.opDenied("direct"), nil
	}

	return sdk.rawRequest(fetchargs)
}

// Is this raw-access op permitted by the SDK's allow.op option?
func (sdk *InstaboxSDK) opAllowed(op string) bool {
	return Allows(Option(sdk.rootctx, DERIVED.AllowOp), op)
}

func (sdk *InstaboxSDK) opDenied(op string) map[string]any {
	allowOp, _ := Option(sdk.rootctx, OPTION["allow.op"]).(string)
	return map[string]any{
		"ok": false,
		"err": fmt.Errorf("InstaboxSDK: %s: operation not allowed by"+
			" SDK option %s value: \"%s\"", op, OptionPath("allow.op"), allowOp),
	}
}

// Ungated request path shared by Direct and Graphql, each of which checks
// its own allow.op token first. Unexported, rather than a flag on fetchargs:
// a caller-supplied marker would let anyone opt straight back out of the
// gate by passing it.
func (sdk *InstaboxSDK) rawRequest(fetchargs map[string]any) (map[string]any, error) {
	utility := sdk.utility

	fetchdef, err := sdk.Prepare(fetchargs)
	if err != nil {
		return map[string]any{"ok": false, "err": sdk.cleanErr(sdk.rootctx, err)}, nil
	}

	if fetchargs == nil {
		fetchargs = map[string]any{}
	}

	var ctrl map[string]any
	if c := vs.GetProp(fetchargs, "ctrl"); c != nil {
		if cm, ok := c.(map[string]any); ok {
			ctrl = cm
		}
	}
	if ctrl == nil {
		ctrl = map[string]any{}
	}

	ctx := utility.MakeContext(map[string]any{
		"opname": "direct",
		"ctrl":   ctrl,
	}, sdk.rootctx)

	url, _ := fetchdef["url"].(string)
	fetched, fetchErr := utility.Fetcher(ctx, url, fetchdef)

	if fetchErr != nil {
		return map[string]any{"ok": false, "err": sdk.cleanErr(ctx, fetchErr)}, nil
	}

	if fetched == nil {
		return map[string]any{
			"ok":  false,
			"err": ctx.MakeError("direct_no_response", "response: undefined"),
		}, nil
	}

	if fm, ok := fetched.(map[string]any); ok {
		status := ToInt(vs.GetProp(fm, "status"))
		headers := vs.GetProp(fm, "headers")

		// No-body responses (204, 304) and explicit zero content-length
		// must skip JSON parsing — calling json() on an empty body errors.
		var contentLength string
		if hm, ok := headers.(map[string]any); ok {
			if cl, ok := hm["content-length"]; ok {
				contentLength = fmt.Sprintf("%v", cl)
			}
		}
		noBody := status == 204 || status == 304 || contentLength == "0"

		var jsonData any
		var bodyErr error
		if !noBody {
			if jf := vs.GetProp(fm, "json"); jf != nil {
				if f, ok := jf.(func() any); ok {
					jsonData = f()
				}
			}
			if unreadable, _ := vs.GetProp(fm, "unreadable").(bool); unreadable {
				var failed error
				if status < 200 || status >= 300 {
					failed = ctx.MakeError("request_status",
						fmt.Sprintf("request: %d: %v", status, vs.GetProp(fm, "statusText")))
				}
				bodyErr = UnreadableBody(ctx, status, headers, vs.GetProp(fm, "body"),
					fetchdef["headers"], failed)
			}
		}

		out := map[string]any{
			"ok":      bodyErr == nil && status >= 200 && status < 300,
			"status":  status,
			"headers": headers,
			"data":    jsonData,
		}
		// Bytes are not text: decoding them would invent characters.
		text, isText := vs.GetProp(fm, "body").(string)
		if noBody {
			text, isText = "", true
		}
		if isText && !IsBinaryResponse(nil, HeaderValue(headers, "content-type")) {
			out["text"] = text
		}
		if bodyErr != nil {
			out["err"] = sdk.cleanErr(ctx, bodyErr)
		}
		return out, nil
	}

	return map[string]any{"ok": false, "err": ctx.MakeError("direct_invalid", "invalid response type")}, nil
}

// A raw request returns its error rather than passing it through MakeError.
func (sdk *InstaboxSDK) cleanErr(ctx *Context, err error) error {
	if cleaned, ok := sdk.utility.Clean(ctx, err).(error); ok {
		return cleaned
	}
	return err
}

func (sdk *InstaboxSDK) Graphql(
	query string, variables map[string]any, ctrl map[string]any,
) (map[string]any, error) {
	if !sdk.opAllowed("graphql") {
		return sdk.opDenied("graphql"), nil
	}

	if variables == nil {
		variables = map[string]any{}
	}
	if ctrl == nil {
		ctrl = map[string]any{}
	}

	res, err := sdk.rawRequest(map[string]any{
		"method":  "POST",
		"headers": map[string]any{"content-type": "application/json"},
		"body":    map[string]any{"query": query, "variables": variables},
		"ctrl":    ctrl,
	})

	if err != nil {
		return res, err
	}

	// Errors are read BEFORE any status check: a GraphQL parse or validation
	// failure comes back as HTTP 400 carrying the standard { errors: [...] }
	// body, and the raw path represents a non-2xx as ok:false with no err —
	// so returning early on status would discard the server's own
	// diagnostics, which are the only useful part of that response.
	errors, _ := vs.GetPath(res, []any{"data", "errors"}).([]any)

	if 0 < len(errors) {
		msg, _ := vs.GetProp(errors[0], "message").(string)
		if msg == "" {
			msg = "graphql error"
		}
		res["ok"] = false
		res["err"] = fmt.Errorf("InstaboxSDK: graphql: %s", msg)
		res["graphql"] = errors
	}

	return res, nil
}


// ActivityLease returns a ActivityLease entity bound to this client.
// Idiomatic usage: client.ActivityLease(nil).List(nil, nil) or
// client.ActivityLease(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) ActivityLease(data map[string]any) InstaboxEntityBase {
	return NewActivityLeaseEntityFunc(sdk, data)
}


// App returns a App entity bound to this client.
// Idiomatic usage: client.App(nil).List(nil, nil) or
// client.App(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) App(data map[string]any) InstaboxEntityBase {
	return NewAppEntityFunc(sdk, data)
}


// AppTemplate returns a AppTemplate entity bound to this client.
// Idiomatic usage: client.AppTemplate(nil).List(nil, nil) or
// client.AppTemplate(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) AppTemplate(data map[string]any) InstaboxEntityBase {
	return NewAppTemplateEntityFunc(sdk, data)
}


// Delivery returns a Delivery entity bound to this client.
// Idiomatic usage: client.Delivery(nil).List(nil, nil) or
// client.Delivery(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Delivery(data map[string]any) InstaboxEntityBase {
	return NewDeliveryEntityFunc(sdk, data)
}


// ExecHistoryEntry returns a ExecHistoryEntry entity bound to this client.
// Idiomatic usage: client.ExecHistoryEntry(nil).List(nil, nil) or
// client.ExecHistoryEntry(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) ExecHistoryEntry(data map[string]any) InstaboxEntityBase {
	return NewExecHistoryEntryEntityFunc(sdk, data)
}


// Export returns a Export entity bound to this client.
// Idiomatic usage: client.Export(nil).List(nil, nil) or
// client.Export(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Export(data map[string]any) InstaboxEntityBase {
	return NewExportEntityFunc(sdk, data)
}


// ExportSource returns a ExportSource entity bound to this client.
// Idiomatic usage: client.ExportSource(nil).List(nil, nil) or
// client.ExportSource(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) ExportSource(data map[string]any) InstaboxEntityBase {
	return NewExportSourceEntityFunc(sdk, data)
}


// FeedbackReport returns a FeedbackReport entity bound to this client.
// Idiomatic usage: client.FeedbackReport(nil).List(nil, nil) or
// client.FeedbackReport(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) FeedbackReport(data map[string]any) InstaboxEntityBase {
	return NewFeedbackReportEntityFunc(sdk, data)
}


// File returns a File entity bound to this client.
// Idiomatic usage: client.File(nil).List(nil, nil) or
// client.File(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) File(data map[string]any) InstaboxEntityBase {
	return NewFileEntityFunc(sdk, data)
}


// GithubJob returns a GithubJob entity bound to this client.
// Idiomatic usage: client.GithubJob(nil).List(nil, nil) or
// client.GithubJob(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) GithubJob(data map[string]any) InstaboxEntityBase {
	return NewGithubJobEntityFunc(sdk, data)
}


// GithubJobStat returns a GithubJobStat entity bound to this client.
// Idiomatic usage: client.GithubJobStat(nil).List(nil, nil) or
// client.GithubJobStat(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) GithubJobStat(data map[string]any) InstaboxEntityBase {
	return NewGithubJobStatEntityFunc(sdk, data)
}


// GpuQueue returns a GpuQueue entity bound to this client.
// Idiomatic usage: client.GpuQueue(nil).List(nil, nil) or
// client.GpuQueue(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) GpuQueue(data map[string]any) InstaboxEntityBase {
	return NewGpuQueueEntityFunc(sdk, data)
}


// Identity returns a Identity entity bound to this client.
// Idiomatic usage: client.Identity(nil).List(nil, nil) or
// client.Identity(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Identity(data map[string]any) InstaboxEntityBase {
	return NewIdentityEntityFunc(sdk, data)
}


// Invite returns a Invite entity bound to this client.
// Idiomatic usage: client.Invite(nil).List(nil, nil) or
// client.Invite(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Invite(data map[string]any) InstaboxEntityBase {
	return NewInviteEntityFunc(sdk, data)
}


// InviteCode returns a InviteCode entity bound to this client.
// Idiomatic usage: client.InviteCode(nil).List(nil, nil) or
// client.InviteCode(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) InviteCode(data map[string]any) InstaboxEntityBase {
	return NewInviteCodeEntityFunc(sdk, data)
}


// MacQueue returns a MacQueue entity bound to this client.
// Idiomatic usage: client.MacQueue(nil).List(nil, nil) or
// client.MacQueue(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) MacQueue(data map[string]any) InstaboxEntityBase {
	return NewMacQueueEntityFunc(sdk, data)
}


// Machine returns a Machine entity bound to this client.
// Idiomatic usage: client.Machine(nil).List(nil, nil) or
// client.Machine(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Machine(data map[string]any) InstaboxEntityBase {
	return NewMachineEntityFunc(sdk, data)
}


// MachineIdentity returns a MachineIdentity entity bound to this client.
// Idiomatic usage: client.MachineIdentity(nil).List(nil, nil) or
// client.MachineIdentity(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) MachineIdentity(data map[string]any) InstaboxEntityBase {
	return NewMachineIdentityEntityFunc(sdk, data)
}


// MachineLog returns a MachineLog entity bound to this client.
// Idiomatic usage: client.MachineLog(nil).List(nil, nil) or
// client.MachineLog(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) MachineLog(data map[string]any) InstaboxEntityBase {
	return NewMachineLogEntityFunc(sdk, data)
}


// MachineMetric returns a MachineMetric entity bound to this client.
// Idiomatic usage: client.MachineMetric(nil).List(nil, nil) or
// client.MachineMetric(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) MachineMetric(data map[string]any) InstaboxEntityBase {
	return NewMachineMetricEntityFunc(sdk, data)
}


// MachineSecret returns a MachineSecret entity bound to this client.
// Idiomatic usage: client.MachineSecret(nil).List(nil, nil) or
// client.MachineSecret(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) MachineSecret(data map[string]any) InstaboxEntityBase {
	return NewMachineSecretEntityFunc(sdk, data)
}


// MachineVault returns a MachineVault entity bound to this client.
// Idiomatic usage: client.MachineVault(nil).List(nil, nil) or
// client.MachineVault(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) MachineVault(data map[string]any) InstaboxEntityBase {
	return NewMachineVaultEntityFunc(sdk, data)
}


// Me returns a Me entity bound to this client.
// Idiomatic usage: client.Me(nil).List(nil, nil) or
// client.Me(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Me(data map[string]any) InstaboxEntityBase {
	return NewMeEntityFunc(sdk, data)
}


// Member returns a Member entity bound to this client.
// Idiomatic usage: client.Member(nil).List(nil, nil) or
// client.Member(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Member(data map[string]any) InstaboxEntityBase {
	return NewMemberEntityFunc(sdk, data)
}


// OomClaim returns a OomClaim entity bound to this client.
// Idiomatic usage: client.OomClaim(nil).List(nil, nil) or
// client.OomClaim(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) OomClaim(data map[string]any) InstaboxEntityBase {
	return NewOomClaimEntityFunc(sdk, data)
}


// Operation returns a Operation entity bound to this client.
// Idiomatic usage: client.Operation(nil).List(nil, nil) or
// client.Operation(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Operation(data map[string]any) InstaboxEntityBase {
	return NewOperationEntityFunc(sdk, data)
}


// Org returns a Org entity bound to this client.
// Idiomatic usage: client.Org(nil).List(nil, nil) or
// client.Org(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Org(data map[string]any) InstaboxEntityBase {
	return NewOrgEntityFunc(sdk, data)
}


// Port returns a Port entity bound to this client.
// Idiomatic usage: client.Port(nil).List(nil, nil) or
// client.Port(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Port(data map[string]any) InstaboxEntityBase {
	return NewPortEntityFunc(sdk, data)
}


// Process returns a Process entity bound to this client.
// Idiomatic usage: client.Process(nil).List(nil, nil) or
// client.Process(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Process(data map[string]any) InstaboxEntityBase {
	return NewProcessEntityFunc(sdk, data)
}


// Secret returns a Secret entity bound to this client.
// Idiomatic usage: client.Secret(nil).List(nil, nil) or
// client.Secret(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Secret(data map[string]any) InstaboxEntityBase {
	return NewSecretEntityFunc(sdk, data)
}


// SecretImport returns a SecretImport entity bound to this client.
// Idiomatic usage: client.SecretImport(nil).List(nil, nil) or
// client.SecretImport(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) SecretImport(data map[string]any) InstaboxEntityBase {
	return NewSecretImportEntityFunc(sdk, data)
}


// Snapshot returns a Snapshot entity bound to this client.
// Idiomatic usage: client.Snapshot(nil).List(nil, nil) or
// client.Snapshot(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Snapshot(data map[string]any) InstaboxEntityBase {
	return NewSnapshotEntityFunc(sdk, data)
}


// SshToken returns a SshToken entity bound to this client.
// Idiomatic usage: client.SshToken(nil).List(nil, nil) or
// client.SshToken(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) SshToken(data map[string]any) InstaboxEntityBase {
	return NewSshTokenEntityFunc(sdk, data)
}


// Template returns a Template entity bound to this client.
// Idiomatic usage: client.Template(nil).List(nil, nil) or
// client.Template(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Template(data map[string]any) InstaboxEntityBase {
	return NewTemplateEntityFunc(sdk, data)
}


// UploadUrl returns a UploadUrl entity bound to this client.
// Idiomatic usage: client.UploadUrl(nil).List(nil, nil) or
// client.UploadUrl(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) UploadUrl(data map[string]any) InstaboxEntityBase {
	return NewUploadUrlEntityFunc(sdk, data)
}


// Usage returns a Usage entity bound to this client.
// Idiomatic usage: client.Usage(nil).List(nil, nil) or
// client.Usage(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Usage(data map[string]any) InstaboxEntityBase {
	return NewUsageEntityFunc(sdk, data)
}


// UsageMachine returns a UsageMachine entity bound to this client.
// Idiomatic usage: client.UsageMachine(nil).List(nil, nil) or
// client.UsageMachine(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) UsageMachine(data map[string]any) InstaboxEntityBase {
	return NewUsageMachineEntityFunc(sdk, data)
}


// Webhook returns a Webhook entity bound to this client.
// Idiomatic usage: client.Webhook(nil).List(nil, nil) or
// client.Webhook(nil).Load(map[string]any{"id": ...}, nil).
func (sdk *InstaboxSDK) Webhook(data map[string]any) InstaboxEntityBase {
	return NewWebhookEntityFunc(sdk, data)
}



func TestSDK(testopts map[string]any, sdkopts map[string]any) *InstaboxSDK {
	if sdkopts == nil {
		sdkopts = map[string]any{}
	}
	sdkopts = vs.Clone(sdkopts).(map[string]any)

	if testopts == nil {
		testopts = map[string]any{}
	}
	testopts = vs.Clone(testopts).(map[string]any)
	testopts["active"] = true

	vs.SetPath(sdkopts, OptionPath("feature")+".test", map[string]any{})
	for key, val := range testopts {
		vs.SetPath(sdkopts, FeaturePath("test", key), val)
	}

	sdk, err := NewInstaboxSDK(sdkopts)
	if err != nil {
		// Test mode fills every server variable, so only a custom makeOptions refuses.
		panic(err)
	}
	sdk.Mode = "test"

	return sdk
}
