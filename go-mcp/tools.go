package main

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"strings"

	"github.com/google/jsonschema-go/jsonschema"
	"github.com/modelcontextprotocol/go-sdk/mcp"
	sdk "github.com/voxgig-sdk/instabox-sdk/go"
)

// ListArgs is what an agent sends to instabox_list.
type ListArgs struct {
	Entity string         `json:"entity" jsonschema:"one of: app_template | delivery | exec_history_entry | export_source | file | github_job | gpu_queue | identity | invite | machine | machine_metric | member | org | port | process | secret | snapshot | ssh_token | template | usage_machine | webhook"`
	Query  map[string]any `json:"query,omitempty" jsonschema:"filter map; delivery, exec_history_entry, export_source, file, github_job, identity, invite, machine_metric, member, process, secret, ssh_token and webhook need one naming the parent, and for the others omit it for the first page"`
}

// LoadArgs is what an agent sends to instabox_load.
type LoadArgs struct {
	Entity string         `json:"entity" jsonschema:"one of: app | exec_history_entry | export | file | github_job | github_job_stat | invite_code | machine | machine_identity | machine_log | machine_secret | machine_vault | me | operation | org | snapshot | usage | webhook"`
	Query  map[string]any `json:"query" jsonschema:"match map naming the record by its identifying fields"`
}

func registerTools(server *mcp.Server, client *sdk.InstaboxSDK) {
	mcp.AddTool(server, &mcp.Tool{
		Name:        "instabox_list",
		Description: "List records from Instabox. Args: entity, query (filter map; delivery, exec_history_entry, export_source, file, github_job, identity, invite, machine_metric, member, process, secret, ssh_token and webhook need one naming the parent, and for the others omit it for the first page). Returns the first page of records under `items` as JSON.",
		Annotations: &mcp.ToolAnnotations{ReadOnlyHint: true},
		InputSchema: entitySchema[ListArgs]("app_template", "delivery", "exec_history_entry", "export_source", "file", "github_job", "gpu_queue", "identity", "invite", "machine", "machine_metric", "member", "org", "port", "process", "secret", "snapshot", "ssh_token", "template", "usage_machine", "webhook"),
	}, func(ctx context.Context, req *mcp.CallToolRequest, args ListArgs) (*mcp.CallToolResult, any, error) {
		return runOp(ctx, client, "list", args.Entity, args.Query)
	})
	mcp.AddTool(server, &mcp.Tool{
		Name:        "instabox_load",
		Description: "Load one record from Instabox. Args: entity, query (match map naming the record by its identifying fields). Returns the record as JSON.",
		Annotations: &mcp.ToolAnnotations{ReadOnlyHint: true},
		InputSchema: entitySchema[LoadArgs]("app", "exec_history_entry", "export", "file", "github_job", "github_job_stat", "invite_code", "machine", "machine_identity", "machine_log", "machine_secret", "machine_vault", "me", "operation", "org", "snapshot", "usage", "webhook"),
	}, func(ctx context.Context, req *mcp.CallToolRequest, args LoadArgs) (*mcp.CallToolResult, any, error) {
		return runOp(ctx, client, "load", args.Entity, args.Query)
	})
}

// entitySchema is the schema inferred from In, its entity limited to the
// entities the tool serves.
func entitySchema[In any](names ...string) *jsonschema.Schema {
	schema, err := jsonschema.For[In](nil)
	if err != nil {
		panic(err)
	}
	enum := make([]any, len(names))
	for i, name := range names {
		enum[i] = name
	}
	schema.Properties["entity"].Enum = enum
	return schema
}

func runOp(_ context.Context, client *sdk.InstaboxSDK, op string, entity string, input map[string]any) (*mcp.CallToolResult, any, error) {
	ent, err := entityFor(client, entity)
	if err != nil {
		return opError(err)
	}

	var result any
	switch op {
	case "list":
		result, err = ent.List(input, nil)
	case "load":
		result, err = ent.Load(input, nil)
	case "create":
		result, err = ent.Create(input, nil)
	case "update":
		result, err = ent.Update(input, nil)
	case "patch":
		result, err = ent.Patch(input, nil)
	case "remove":
		result, err = ent.Remove(input, nil)
	default:
		return toolError(fmt.Sprintf("unknown op %q", op))
	}
	if err != nil {
		return opError(err)
	}

	// SDK returns *Entity wrappers; unwrap each via .Data() to get a
	// plain map[string]any (or []any of maps for list) suitable for
	// JSON marshalling.
	data := extractData(result)
	// MCP requires structuredContent to be an object, so a list is wrapped.
	switch items := data.(type) {
	case []any:
		data = map[string]any{"items": items}
	case nil:
		if "list" == op {
			data = map[string]any{"items": []any{}}
		}
	}
	body, err := json.MarshalIndent(data, "", "  ")
	if err != nil {
		return toolError(fmt.Sprintf("marshal: %v", err))
	}
	return &mcp.CallToolResult{
		Content: []mcp.Content{
			&mcp.TextContent{Text: string(body)},
		},
	}, data, nil
}

// entityFor dispatches on the lowercase entity name. The generator
// emits one `case "<name>":` per entity defined in the SDK model.
func entityFor(client *sdk.InstaboxSDK, name string) (sdk.InstaboxEntityBase, error) {
	switch strings.ToLower(name) {
	case "activity_lease":
		return client.ActivityLease(nil), nil
	case "app":
		return client.App(nil), nil
	case "app_template":
		return client.AppTemplate(nil), nil
	case "delivery":
		return client.Delivery(nil), nil
	case "exec_history_entry":
		return client.ExecHistoryEntry(nil), nil
	case "export":
		return client.Export(nil), nil
	case "export_source":
		return client.ExportSource(nil), nil
	case "feedback_report":
		return client.FeedbackReport(nil), nil
	case "file":
		return client.File(nil), nil
	case "github_job":
		return client.GithubJob(nil), nil
	case "github_job_stat":
		return client.GithubJobStat(nil), nil
	case "gpu_queue":
		return client.GpuQueue(nil), nil
	case "identity":
		return client.Identity(nil), nil
	case "invite":
		return client.Invite(nil), nil
	case "invite_code":
		return client.InviteCode(nil), nil
	case "mac_queue":
		return client.MacQueue(nil), nil
	case "machine":
		return client.Machine(nil), nil
	case "machine_identity":
		return client.MachineIdentity(nil), nil
	case "machine_log":
		return client.MachineLog(nil), nil
	case "machine_metric":
		return client.MachineMetric(nil), nil
	case "machine_secret":
		return client.MachineSecret(nil), nil
	case "machine_vault":
		return client.MachineVault(nil), nil
	case "me":
		return client.Me(nil), nil
	case "member":
		return client.Member(nil), nil
	case "oom_claim":
		return client.OomClaim(nil), nil
	case "operation":
		return client.Operation(nil), nil
	case "org":
		return client.Org(nil), nil
	case "port":
		return client.Port(nil), nil
	case "process":
		return client.Process(nil), nil
	case "secret":
		return client.Secret(nil), nil
	case "secret_import":
		return client.SecretImport(nil), nil
	case "snapshot":
		return client.Snapshot(nil), nil
	case "ssh_token":
		return client.SshToken(nil), nil
	case "template":
		return client.Template(nil), nil
	case "upload_url":
		return client.UploadUrl(nil), nil
	case "usage":
		return client.Usage(nil), nil
	case "usage_machine":
		return client.UsageMachine(nil), nil
	case "webhook":
		return client.Webhook(nil), nil
	}
	return nil, fmt.Errorf("unknown entity %q", name)
}

func extractData(x any) any {
	switch v := x.(type) {
	case sdk.Entity:
		return extractData(v.Data())
	case []any:
		out := make([]any, len(v))
		for i, e := range v {
			out[i] = extractData(e)
		}
		return out
	case map[string]any:
		out := make(map[string]any, len(v))
		for k, vv := range v {
			out[k] = extractData(vv)
		}
		return out
	}
	return x
}

// The variables the credential is read from.
var credentialVars = []string{"INSTABOX_APIKEY"}

// opError is an operation's error as the SDK made it, and, after a 401 or 403,
// a sentence naming the credential variables that are unset.
func opError(err error) (*mcp.CallToolResult, any, error) {
	if line := unsetLine(err); "" != line {
		return toolError(err.Error() + "\n" + line + ".")
	}
	return toolError(err.Error())
}

// unsetLine names the credential variables that are unset, after a 401 or 403
// or a client refused for want of its credential; empty otherwise.
func unsetLine(err error) string {
	var sdkErr *sdk.InstaboxError
	if !errors.As(err, &sdkErr) ||
		(401 != sdkErr.Status && 403 != sdkErr.Status && "auth_required" != sdkErr.Code) {
		return ""
	}
	unset := []string{}
	for _, name := range credentialVars {
		if os.Getenv(name) == "" {
			unset = append(unset, name)
		}
	}
	switch len(unset) {
	case 0:
		return ""
	case 1:
		return unset[0] + " is not set"
	}
	return strings.Join(unset, " and ") + " are not set"
}

func toolError(msg string) (*mcp.CallToolResult, any, error) {
	return &mcp.CallToolResult{
		IsError: true,
		Content: []mcp.Content{
			&mcp.TextContent{Text: msg},
		},
	}, nil, nil
}

// hint is an MCP annotation that defaults to true unless stated.
func hint(b bool) *bool {
	return &b
}
