// Instabox SDK - generated model configuration and feature
// factory. GENERATED from the API model - do not edit by hand.

namespace InstaboxSdk;

public static class SdkConfig
{
    public static Dictionary<string, object?> MakeConfig()
    {
        return new Dictionary<string, object?>
        {
            ["main"] = new Dictionary<string, object?>
            {
                ["name"] = "Instabox",
                ["slug"] = "instabox",
                ["version"] = "0.0.1",
                ["target"] = "csharp",
            },
            ["feature"] = new Dictionary<string, object?>
            {
                ["debug"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["max"] = 100,
                        ["redact"] = new List<object?>
                        {
                            "authorization",
                            "cookie",
                            "set-cookie",
                            "api-key",
                            "apikey",
                            "x-api-key",
                            "idempotency-key",
                        },
                        ["trace"] = false,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["now"] = "`$FUNCTION`",
                        ["onEntry"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
                    ["transport"] = "none",
                },
                ["idempotency"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["header"] = "Idempotency-Key",
                        ["methods"] = new List<object?>
                        {
                            "POST",
                            "PUT",
                            "PATCH",
                            "DELETE",
                        },
                        ["ops"] = new List<object?>
                        {
                            "create",
                            "update",
                            "remove",
                        },
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["keygen"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
                    ["transport"] = "none",
                },
                ["metrics"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["now"] = "`$FUNCTION`",
                        ["sink"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
                    ["transport"] = "none",
                },
                ["paging"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["afterVar"] = "after",
                        ["cursorParam"] = "cursor",
                        ["firstVar"] = "first",
                        ["limitParam"] = "limit",
                        ["next"] = "auto",
                        ["pageParam"] = "page",
                        ["startPage"] = 1,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["limit"] = "`$NUMBER`",
                        ["ops"] = "`$LIST`",
                    },
                    ["strict"] = true,
                    ["transport"] = "none",
                },
                ["ratelimit"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["rate"] = 5,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["burst"] = "`$NUMBER`",
                        ["now"] = "`$FUNCTION`",
                        ["sleep"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
                    ["transport"] = "wrap",
                },
                ["retry"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["factor"] = 2,
                        ["maxDelay"] = 2000,
                        ["minDelay"] = 50,
                        ["retries"] = 2,
                        ["statuses"] = new List<object?>
                        {
                            408,
                            425,
                            429,
                            500,
                            502,
                            503,
                            504,
                        },
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["jitter"] = "`$BOOLEAN`",
                        ["sleep"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
                    ["transport"] = "wrap",
                },
                ["secrets"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["cache"] = true,
                        ["exchange"] = new Dictionary<string, object?>
                        {
                            ["active"] = false,
                            ["clientid"] = "",
                            ["clientsecret"] = "",
                            ["grant"] = "refresh_token",
                            ["method"] = "POST",
                            ["path"] = "oauth/token",
                            ["redirect"] = "refuse",
                            ["refresh"] = "",
                            ["request"] = "refresh_token",
                            ["response"] = "access_token",
                            ["retries"] = 1,
                            ["scope"] = "",
                            ["statuses"] = new List<object?>
                            {
                                401,
                            },
                            ["url"] = "",
                        },
                        ["name"] = "apikey",
                        ["providers"] = new List<object?>(),
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["exchange"] = new Dictionary<string, object?>
                        {
                            ["`$OPEN`"] = true,
                            ["url"] = new List<object?>
                            {
                                "`$NOF`",
                                new Dictionary<string, object?>
                                {
                                    ["min"] = 1,
                                },
                                new List<object?>
                                {
                                    "`$EXACT`",
                                    "",
                                },
                                new List<object?>
                                {
                                    "`$LIKE`",
                                    "^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]",
                                },
                                "`$NIL`",
                            },
                        },
                    },
                    ["strict"] = true,
                    ["transport"] = "wrap",
                },
                ["test"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["binary"] = "`$MAP`",
                        ["entity"] = "`$MAP`",
                        ["net"] = "`$MAP`",
                    },
                    ["strict"] = true,
                    ["transport"] = "base",
                },
                ["timeout"] = new Dictionary<string, object?>
                {
                    ["options"] = new Dictionary<string, object?>
                    {
                        ["active"] = false,
                        ["ms"] = 30000,
                    },
                    ["optspec"] = new Dictionary<string, object?>
                    {
                        ["clearTimer"] = "`$FUNCTION`",
                        ["now"] = "`$FUNCTION`",
                        ["setTimer"] = "`$FUNCTION`",
                    },
                    ["strict"] = true,
                    ["transport"] = "wrap",
                },
            },
            ["options"] = new Dictionary<string, object?>
            {
                ["base"] = "https://api.instabox.sh",
                ["auth"] = new Dictionary<string, object?>
                {
                    ["prefix"] = "Bearer",
                },
                ["headers"] = new Dictionary<string, object?>
                {
                    ["content-type"] = "application/json",
                },
                ["entity"] = new Dictionary<string, object?>
                {
                    ["activity_lease"] = new Dictionary<string, object?>(),
                    ["app"] = new Dictionary<string, object?>(),
                    ["app_template"] = new Dictionary<string, object?>(),
                    ["delivery"] = new Dictionary<string, object?>(),
                    ["exec_history_entry"] = new Dictionary<string, object?>(),
                    ["export"] = new Dictionary<string, object?>(),
                    ["export_source"] = new Dictionary<string, object?>(),
                    ["feedback_report"] = new Dictionary<string, object?>(),
                    ["file"] = new Dictionary<string, object?>(),
                    ["github_job"] = new Dictionary<string, object?>(),
                    ["github_job_stat"] = new Dictionary<string, object?>(),
                    ["gpu_queue"] = new Dictionary<string, object?>(),
                    ["identity"] = new Dictionary<string, object?>(),
                    ["invite"] = new Dictionary<string, object?>(),
                    ["invite_code"] = new Dictionary<string, object?>(),
                    ["mac_queue"] = new Dictionary<string, object?>(),
                    ["machine"] = new Dictionary<string, object?>(),
                    ["machine_identity"] = new Dictionary<string, object?>(),
                    ["machine_log"] = new Dictionary<string, object?>(),
                    ["machine_metric"] = new Dictionary<string, object?>(),
                    ["machine_secret"] = new Dictionary<string, object?>(),
                    ["machine_vault"] = new Dictionary<string, object?>(),
                    ["me"] = new Dictionary<string, object?>(),
                    ["member"] = new Dictionary<string, object?>(),
                    ["oom_claim"] = new Dictionary<string, object?>(),
                    ["operation"] = new Dictionary<string, object?>(),
                    ["org"] = new Dictionary<string, object?>(),
                    ["port"] = new Dictionary<string, object?>(),
                    ["process"] = new Dictionary<string, object?>(),
                    ["secret"] = new Dictionary<string, object?>(),
                    ["secret_import"] = new Dictionary<string, object?>(),
                    ["snapshot"] = new Dictionary<string, object?>(),
                    ["ssh_token"] = new Dictionary<string, object?>(),
                    ["template"] = new Dictionary<string, object?>(),
                    ["upload_url"] = new Dictionary<string, object?>(),
                    ["usage"] = new Dictionary<string, object?>(),
                    ["usage_machine"] = new Dictionary<string, object?>(),
                    ["webhook"] = new Dictionary<string, object?>(),
                },
            },
            ["entity"] = new Dictionary<string, object?>
            {
                ["activity_lease"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "ttlSeconds",
                            ["title"] = "Ttl Seconds",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "30-3600 seconds; 0 or absent uses 300.",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "activity_lease",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/machines/{id}/activity-leases/{leaseID}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "activity-leases",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "activity-leases",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                            ["leaseID"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "leaseID",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PUT",
                                    ["orig"] = "/v1/machines/{id}/activity-leases/{leaseID}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "activity-leases",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "activity-leases",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                            ["leaseID"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "leaseID",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["app"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>(),
                    ["name"] = "app",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/app",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "app",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "app",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["app_template"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "authorGithub",
                            ["title"] = "Author Github",
                            ["type"] = "`$STRING`",
                            ["format"] = "uri",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "authors",
                            ["title"] = "Authors",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "availableGpu",
                            ["title"] = "Available Gpu",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "extras",
                            ["title"] = "Extras",
                            ["type"] = "`$ARRAY`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpus",
                            ["title"] = "Gpus",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "installCount",
                            ["title"] = "Install Count",
                            ["type"] = "`$INTEGER`",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "installScope",
                            ["title"] = "Install Scope",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "kind",
                            ["title"] = "Kind",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "recipeUrl",
                            ["title"] = "Recipe Url",
                            ["type"] = "`$STRING`",
                            ["format"] = "uri",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "title",
                            ["title"] = "Title",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "app_template",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/app-templates",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "app-templates",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "app-templates",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "available_for",
                                                ["orig"] = "availableFor",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org",
                                                ["orig"] = "org",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>(),
                    },
                },
                ["delivery"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "attemptLog",
                            ["title"] = "Attempt Log",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "attempts",
                            ["title"] = "Attempts",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "eventId",
                            ["title"] = "Event Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "eventType",
                            ["title"] = "Event Type",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "lastAttemptAt",
                            ["title"] = "Last Attempt At",
                            ["type"] = "`$STRING`",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "lastError",
                            ["title"] = "Last Error",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "lastStatus",
                            ["title"] = "Last Status",
                            ["type"] = "`$INTEGER`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "nextAttemptAt",
                            ["title"] = "Next Attempt At",
                            ["type"] = "`$STRING`",
                            ["short"] = "Pending only.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "payload",
                            ["title"] = "Payload",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                            ["short"] = "The body of every webhook request.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "retryable",
                            ["title"] = "Retryable",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["short"] = "Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "delivery",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/webhooks/{webhookId}/deliveries",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "webhook_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "deliveries",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                        "{webhook_id}",
                                        "deliveries",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["webhookId"] = "webhook_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["page"] = new Dictionary<string, object?>
                                        {
                                            ["cursor"] = "`body.nextCursor`",
                                        },
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.items`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "webhook_id",
                                                ["orig"] = "webhookId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "cursor",
                                                ["orig"] = "cursor",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 20,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                            "webhook_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "webhook_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "deliveries",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "retry",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                        "{webhook_id}",
                                        "deliveries",
                                        "{id}",
                                        "retry",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["deliveryId"] = "id",
                                            ["id"] = "org_id",
                                            ["webhookId"] = "webhook_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "deliveryId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "webhook_id",
                                                ["orig"] = "webhookId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "retry",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                            "webhook_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.webhook",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["exec_history_entry"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "command",
                            ["title"] = "Command",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cwd",
                            ["title"] = "Cwd",
                            ["type"] = "`$STRING`",
                            ["short"] = "The request's `cwd` (absent: HOME).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "durationMs",
                            ["title"] = "Duration Ms",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "endedAt",
                            ["title"] = "Ended At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "exitCode",
                            ["title"] = "Exit Code",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "Command ID (`ex_…`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "outputTruncated",
                            ["title"] = "Output Truncated",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["short"] = "The stored output is cut: the history keeps the first 64 KiB of each stream.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "signal",
                            ["title"] = "Signal",
                            ["type"] = "`$STRING`",
                            ["short"] = "The signal that killed the command, as the sandbox named it (absent otherwise).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "startedAt",
                            ["title"] = "Started At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["title"] = "Status",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the…",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "stderr",
                            ["title"] = "Stderr",
                            ["type"] = "`$STRING`",
                            ["short"] = "The stored stderr (`GET /v1/machines/{id}/history/{execId}` only).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "stderrBytes",
                            ["title"] = "Stderr Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Size of the stored stderr.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "stdout",
                            ["title"] = "Stdout",
                            ["type"] = "`$STRING`",
                            ["short"] = "The stored stdout (`GET /v1/machines/{id}/history/{execId}` only).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "stdoutBytes",
                            ["title"] = "Stdout Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Size of the stored stdout.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "streamed",
                            ["title"] = "Streamed",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["short"] = "The client streamed the output (`Accept: text/event-stream`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "timedOut",
                            ["title"] = "Timed Out",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "truncated",
                            ["title"] = "Truncated",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["short"] = "The exec's result had its output cut at 1 MiB per stream (never for a streamed exec).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "userId",
                            ["title"] = "User Id",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The account that ran it.",
                            ["format"] = "int64",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "exec_history_entry",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/history",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "history",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "history",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["page"] = new Dictionary<string, object?>
                                        {
                                            ["cursor"] = "`body.nextCursor`",
                                        },
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.commands`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "cursor",
                                                ["orig"] = "cursor",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/history/{execId}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "history",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "history",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["execId"] = "id",
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "execId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["export"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "bytes",
                            ["title"] = "Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The archive's size, once ready.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "error",
                            ["title"] = "Error",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When a ready archive is deleted, 7 days after it was built and never after the workspace's data.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "fileName",
                            ["title"] = "File Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The archive's download name: `<name>-data-<date>.tar.gz`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`exp_...`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The sandbox's or snapshot's name when the export was asked for.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "readyAt",
                            ["title"] = "Ready At",
                            ["type"] = "`$STRING`",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "requestedBy",
                            ["title"] = "Requested By",
                            ["type"] = "`$INTEGER`",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "savedAt",
                            ["title"] = "Saved At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When the disk was saved: the sandbox's last stop or pause, or the snapshot.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "sha256",
                            ["title"] = "Sha256",
                            ["type"] = "`$STRING`",
                            ["short"] = "The archive's SHA-256 (hex), once ready; also its download ETag.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "snapshotId",
                            ["title"] = "Snapshot Id",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["title"] = "Status",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`ready`: download it.",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "export",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/exports",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "exports",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "exports",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/exports/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "exports",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "exports",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/exports/{id}/download",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "exports",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "download",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "exports",
                                        "{id}",
                                        "download",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "download",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["binary"] = true,
                                        ["kind"] = "raw",
                                        ["media"] = "application/gzip",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "field",
                                    ["via"] = "machineId",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.snapshot",
                                    ["kind"] = "field",
                                    ["via"] = "snapshotId",
                                },
                            },
                        },
                    },
                },
                ["export_source"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "dataSizeBytes",
                            ["title"] = "Data Size Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The size of its `/data` disk.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "export",
                            ["title"] = "Export",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "exportable",
                            ["title"] = "Exportable",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "kind",
                            ["title"] = "Kind",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "export_source",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/exports",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "exports",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "exports",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.sources`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["feedback_report"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "area",
                            ["title"] = "Area",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "client_version",
                            ["title"] = "Client Version",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "command",
                            ["title"] = "Command",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "component",
                            ["title"] = "Component",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "detail",
                            ["title"] = "Detail",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "doc_ref",
                            ["title"] = "Doc Ref",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "error",
                            ["title"] = "Error",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expected",
                            ["title"] = "Expected",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "os",
                            ["title"] = "Os",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "sandbox",
                            ["title"] = "Sandbox",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "severity",
                            ["title"] = "Severity",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["title"] = "Status",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "ticket",
                            ["title"] = "Ticket",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "title",
                            ["title"] = "Title",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "type",
                            ["title"] = "Type",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "workaround",
                            ["title"] = "Workaround",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "feedback_report",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/feedback",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "feedback",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "feedback",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>(),
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>(),
                    },
                },
                ["file"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "binary",
                            ["title"] = "Binary",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "The file is not UTF-8 text; content is empty.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "content",
                            ["title"] = "Content",
                            ["type"] = "`$STRING`",
                            ["short"] = "A text file's content (UTF-8).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "created",
                            ["title"] = "Created",
                            ["type"] = "`$BOOLEAN`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$BOOLEAN`",
                                },
                            },
                            ["short"] = "The file is new (201); false when it replaced one (200).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "entries",
                            ["title"] = "Entries",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "A directory's entries, directories first, then by name.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "modTime",
                            ["title"] = "Mod Time",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["list"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                                ["load"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "mode",
                            ["title"] = "Mode",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "As ls -l, for example drwxr-xr-x.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["list"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "path",
                            ["title"] = "Path",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["load"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "The path read, with symbolic links resolved.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "sha256",
                            ["title"] = "Sha256",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "Hex SHA-256 of the bytes the server received and wrote.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "size",
                            ["title"] = "Size",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Bytes; 0 for a directory.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "target",
                            ["title"] = "Target",
                            ["type"] = "`$STRING`",
                            ["short"] = "A symbolic link's target, as stored.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "truncated",
                            ["title"] = "Truncated",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "The directory has more entries, or the file more bytes, than returned.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "type",
                            ["title"] = "Type",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["list"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                                ["load"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                    },
                    ["name"] = "file",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/files",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "files",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "files",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.entries`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "path",
                                                ["orig"] = "path",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "/",
                                                ["field"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/snapshots/{id}/files",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "snapshots",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "snapshot_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "files",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "snapshots",
                                        "{snapshot_id}",
                                        "files",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "snapshot_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.entries`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "snapshot_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "path",
                                                ["orig"] = "path",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "/",
                                                ["field"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "snapshot_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/files",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "files",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "files",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "path",
                                                ["orig"] = "path",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "/",
                                                ["field"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PUT",
                                    ["orig"] = "/v1/machines/{id}/files",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "files",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "files",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "mode",
                                                ["orig"] = "mode",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["field"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "parent",
                                                ["orig"] = "parents",
                                                ["type"] = "`$BOOLEAN`",
                                                ["kind"] = "query",
                                                ["example"] = false,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "path",
                                                ["orig"] = "path",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["reqd"] = true,
                                                ["field"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "token",
                                                ["orig"] = "token",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                            "path",
                                        },
                                    },
                                    ["credential"] = "optional",
                                    ["body"] = new Dictionary<string, object?>
                                    {
                                        ["binary"] = true,
                                        ["kind"] = "raw",
                                        ["media"] = "application/octet-stream",
                                    },
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.snapshot",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["github_job"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "actor",
                            ["title"] = "Actor",
                            ["type"] = "`$STRING`",
                            ["short"] = "The GitHub login that triggered its run; left out for a job recorded before it was.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "branch",
                            ["title"] = "Branch",
                            ["type"] = "`$STRING`",
                            ["short"] = "Its run's head branch; left out for a job recorded before it was.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "commit",
                            ["title"] = "Commit",
                            ["type"] = "`$STRING`",
                            ["short"] = "Its run's head commit SHA; left out for a job recorded before it was.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "completedAt",
                            ["title"] = "Completed At",
                            ["type"] = "`$STRING`",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "completionSource",
                            ["title"] = "Completion Source",
                            ["type"] = "`$STRING`",
                            ["short"] = "How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox…",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "conclusion",
                            ["title"] = "Conclusion",
                            ["type"] = "`$STRING`",
                            ["short"] = "GitHub's conclusion once completed: success, failure, cancelled...",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "When GitHub queued it.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The GitHub workflow job ID.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "job",
                            ["title"] = "Job",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "labels",
                            ["title"] = "Labels",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["short"] = "The job's runs-on labels.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "ranOn",
                            ["title"] = "Ran On",
                            ["type"] = "`$STRING`",
                            ["short"] = "The runner GitHub ran the job on.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "readyAt",
                            ["title"] = "Ready At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt).",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "reason",
                            ["title"] = "Reason",
                            ["type"] = "`$STRING`",
                            ["short"] = "Why the job waits, was refused or failed.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "repo",
                            ["title"] = "Repo",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "owner/name",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "size",
                            ["title"] = "Size",
                            ["type"] = "`$STRING`",
                            ["short"] = "The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "snapshot",
                            ["title"] = "Snapshot",
                            ["type"] = "`$STRING`",
                            ["short"] = "The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "startedAt",
                            ["title"] = "Started At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When a runner took it; the wait is from createdAt.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "wait",
                            ["title"] = "Wait",
                            ["type"] = "`$STRING`",
                            ["short"] = "What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it…",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "workflow",
                            ["title"] = "Workflow",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "github_job",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/github/jobs",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "github",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "jobs",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "github",
                                        "jobs",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["page"] = new Dictionary<string, object?>
                                        {
                                            ["more"] = "`body.hasMore`",
                                        },
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.jobs`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "from",
                                                ["orig"] = "from",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 50,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "offset",
                                                ["orig"] = "offset",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 0,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "state",
                                                ["orig"] = "state",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "all",
                                                ["field"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "to",
                                                ["orig"] = "to",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/github/jobs/{job}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "github",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "jobs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "github",
                                        "jobs",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["job"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.job`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "job",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "field",
                                    ["via"] = "machineId",
                                },
                            },
                        },
                        ["area"] = "$.main.kit.area.github",
                    },
                },
                ["github_job_stat"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "buckets",
                            ["title"] = "Buckets",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "With step: every step from from, oldest first.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "bySize",
                            ["title"] = "By Size",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["short"] = "Each size with jobs, small to large.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "days",
                            ["title"] = "Days",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "How many days, today included.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "jobs",
                            ["title"] = "Jobs",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Jobs queued.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "passed",
                            ["title"] = "Passed",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Of those, jobs with conclusion `success`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "perDay",
                            ["title"] = "Per Day",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["short"] = "Every day, oldest first.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "ran",
                            ["title"] = "Ran",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Jobs that ran to their end on a CI box, whatever their conclusion.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "run",
                            ["title"] = "Run",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Seconds from a runner taking the job to its end.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "step",
                            ["title"] = "Step",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The step asked for, in seconds.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "wait",
                            ["title"] = "Wait",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Seconds from queued to a runner taking the job.",
                        },
                    },
                    ["name"] = "github_job_stat",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/github/stats",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "github",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "stats",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "github",
                                        "stats",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "from",
                                                ["orig"] = "from",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "step",
                                                ["orig"] = "step",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["field"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "to",
                                                ["orig"] = "to",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "tz",
                                                ["orig"] = "tz",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "UTC",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                        },
                        ["area"] = "$.main.kit.area.github",
                    },
                },
                ["gpu_queue"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cancelling",
                            ["title"] = "Cancelling",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "As in `MachineQueue`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enqueuedAt",
                            ["title"] = "Enqueued At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuType",
                            ["title"] = "Gpu Type",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpus",
                            ["title"] = "Gpus",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "kind",
                            ["title"] = "Kind",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "As in `MachineQueue`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineName",
                            ["title"] = "Machine Name",
                            ["type"] = "`$STRING`",
                            ["short"] = "The sandbox's name; absent once it is deleted.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "position",
                            ["title"] = "Position",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "As in `MachineQueue`; absent unless queued.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "reason",
                            ["title"] = "Reason",
                            ["type"] = "`$STRING`",
                            ["short"] = "Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "resolvedAt",
                            ["title"] = "Resolved At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When the entry ended; absent while live.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends.",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "gpu_queue",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/gpu-queue",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "gpu-queue",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "gpu-queue",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["page"] = new Dictionary<string, object?>
                                        {
                                            ["cursor"] = "`body.nextCursor`",
                                        },
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.entries`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "cursor",
                                                ["orig"] = "cursor",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "orgId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "state",
                                                ["orig"] = "state",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["field"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/gpu-queue/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "gpu-queue",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "gpu-queue",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "field",
                                    ["via"] = "machineId",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "field",
                                    ["via"] = "orgId",
                                },
                            },
                        },
                    },
                },
                ["identity"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "audience",
                            ["title"] = "Audience",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The tokens' aud claim.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "claimMetadata",
                            ["title"] = "Claim Metadata",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["short"] = "Sandbox metadata keys copied into the token's md claim.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "header",
                            ["title"] = "Header",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "The request header that carries the token (default Instabox-Machine-Identity).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "hosts",
                            ["title"] = "Hosts",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["short"] = "Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "A machine identity's name, unique within an org.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "version",
                            ["title"] = "Version",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["format"] = "int64",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "identity",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/identities",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "identities",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "identities",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.items`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/orgs/{id}/identities/{name}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "identities",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "identities",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["name"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "name",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PUT",
                                    ["orig"] = "/v1/orgs/{id}/identities/{name}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "identities",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "identities",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["name"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "name",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["invite"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdBy",
                            ["title"] = "Created By",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "email",
                            ["title"] = "Email",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "Where the invite was emailed, lowercased.",
                            ["format"] = "email",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "redeemedAt",
                            ["title"] = "Redeemed At",
                            ["type"] = "`$STRING`",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "redeemedBy",
                            ["title"] = "Redeemed By",
                            ["type"] = "`$INTEGER`",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "revokedAt",
                            ["title"] = "Revoked At",
                            ["type"] = "`$STRING`",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "role",
                            ["title"] = "Role",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "The role the invitee joins with (default member).",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "invite",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/invites/{inviteId}/resend",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "invites",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "resend",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "invites",
                                        "{id}",
                                        "resend",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["inviteId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "inviteId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "resend",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/invites",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "invites",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "invites",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/invites",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "invites",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "invites",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.invites`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/orgs/{id}/invites/{inviteId}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "invites",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "invites",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["inviteId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "inviteId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["invite_code"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "code",
                            ["title"] = "Code",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The code to hand out.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "maxUses",
                            ["title"] = "Max Uses",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "How many people the workspace's codes let in together.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "redeemers",
                            ["title"] = "Redeemers",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["short"] = "Who joined with any of the workspace's codes and when, oldest first.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`used`: nobody else can join with it.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "useCount",
                            ["title"] = "Use Count",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "How many people joined with any of the workspace's codes.",
                        },
                    },
                    ["name"] = "invite_code",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/invite-code",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "invite-code",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "invite-code",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/invite-code/regenerate",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "invite-code",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "regenerate",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "invite-code",
                                        "regenerate",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "regenerate",
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["mac_queue"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "mac_queue",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/mac-queue/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "mac-queue",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "mac-queue",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>(),
                    },
                },
                ["machine"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "abuseLock",
                            ["title"] = "Abuse Lock",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "With cooldownReason: what the owner is told about the pause behind the lock.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "acceptMinimumLease",
                            ["title"] = "Accept Minimum Lease",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "appServices",
                            ["title"] = "App Services",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Optional services to start for the selected app template.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "appTemplateId",
                            ["title"] = "App Template Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "A released app template from the Dashboard catalog.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "apply",
                            ["title"] = "Apply",
                            ["type"] = "`$STRING`",
                            ["short"] = "`restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "archiveAt",
                            ["title"] = "Archive At",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["short"] = "When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "archiveSeconds",
                            ["title"] = "Archive Seconds",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "autoSuspendAfterSeconds",
                            ["title"] = "Auto Suspend After Seconds",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$INTEGER`",
                                    "`$NULL`",
                                },
                            },
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$INTEGER`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$INTEGER`",
                                },
                            },
                            ["short"] = "The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "autoSuspendedAt",
                            ["title"] = "Auto Suspended At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cancelScheduled",
                            ["title"] = "Cancel Scheduled",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "`true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "ciJob",
                            ["title"] = "Ci Job",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cooldownReason",
                            ["title"] = "Cooldown Reason",
                            ["type"] = "`$STRING`",
                            ["short"] = "`admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cooldownUntil",
                            ["title"] = "Cooldown Until",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["req"] = true,
                            ["short"] = "All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason).",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdByApp",
                            ["title"] = "Created By App",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "deleteAfterSeconds",
                            ["title"] = "Delete After Seconds",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "deleteAt",
                            ["title"] = "Delete At",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["short"] = "When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`).",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "desiredState",
                            ["title"] = "Desired State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "Default: running.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "directSecrets",
                            ["title"] = "Direct Secrets",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Direct (delivery env) Secrets from this org, each as a variable and/or a home file.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "earlyAllowanceEnded",
                            ["title"] = "Early Allowance Ended",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)…",
                            ["readOnly"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "env",
                            ["title"] = "Env",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "envNames",
                            ["title"] = "Env Names",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "The names of the sandbox's create-time `env`, sorted.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "envSecrets",
                            ["title"] = "Env Secrets",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Explicit env Secret names from this org; omitted or [] selects none.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "error",
                            ["title"] = "Error",
                            ["type"] = "`$ANY`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$ANY`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "failFast",
                            ["title"] = "Fail Fast",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation…",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "forkInherited",
                            ["title"] = "Fork Inherited",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "forkMade",
                            ["title"] = "Fork Made",
                            ["type"] = "`$STRING`",
                            ["short"] = "On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "free",
                            ["title"] = "Free",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403).",
                            ["readOnly"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpu",
                            ["title"] = "Gpu",
                            ["type"] = "`$STRING`",
                            ["short"] = "GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuRuntimeExpiredMinutes",
                            ["title"] = "Gpu Runtime Expired Minutes",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The runtime limit that ended the GPU sandbox's run.",
                            ["readOnly"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "guestUser",
                            ["title"] = "Guest User",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user).",
                            ["readOnly"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "identities",
                            ["title"] = "Identities",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Machine identities of this org the sandbox selects (instabox create --identity).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "image",
                            ["title"] = "Image",
                            ["type"] = "`$ANY`",
                            ["short"] = "Deprecated: `snapshot`, under its old name (same value).",
                            ["deprecated"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "imageId",
                            ["title"] = "Image Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "Deprecated: `snapshotId` under its old name (both: they must be equal).",
                            ["deprecated"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "lastError",
                            ["title"] = "Last Error",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "lastOom",
                            ["title"] = "Last Oom",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "The newest OOM kill (absent until one is seen, or when the kernel log no longer held it).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "lease",
                            ["title"] = "Lease",
                            ["type"] = "`$ANY`",
                            ["short"] = "The Mac lease a macOS sandbox runs under.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machine",
                            ["title"] = "Machine",
                            ["type"] = "`$ANY`",
                            ["short"] = "The sandbox as it is when `GET /v1/operations/{id}` is read.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "maxRunMinutes",
                            ["title"] = "Max Run Minutes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$INTEGER`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$INTEGER`",
                                },
                            },
                            ["short"] = "Maximum continuous runtime in minutes.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "memMiB",
                            ["title"] = "Mem Mi B",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "metadata",
                            ["title"] = "Metadata",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$OBJECT`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = new List<object?>
                                    {
                                        "`$ONE`",
                                        new List<object?>
                                        {
                                            "`$OBJECT`",
                                            "`$NULL`",
                                        },
                                    },
                                },
                            },
                            ["short"] = "String labels.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "model",
                            ["title"] = "Model",
                            ["type"] = "`$STRING`",
                            ["short"] = "Ignored: every Mac is the same.",
                            ["deprecated"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "networkPolicy",
                            ["title"] = "Network Policy",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "The sandbox's outbound network policy.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "oomKills",
                            ["title"] = "Oom Kills",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit).",
                            ["readOnly"] = true,
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "operationId",
                            ["title"] = "Operation Id",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["req"] = true,
                            ["short"] = "The active operation, if any.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "The org the sandbox counts against (docs/orgs.md).",
                            ["readOnly"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "persistentDiskGiB",
                            ["title"] = "Persistent Disk Gi B",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "Storage (`/data`) size in GiB.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "phase",
                            ["title"] = "Phase",
                            ["type"] = "`$STRING`",
                            ["short"] = "Free text progress, e.g.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "pool",
                            ["title"] = "Pool",
                            ["type"] = "`$STRING`",
                            ["short"] = "Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), \"default\" included.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "queue",
                            ["title"] = "Queue",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "readyAt",
                            ["title"] = "Ready At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work).",
                            ["readOnly"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "revision",
                            ["title"] = "Revision",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Increases with each accepted change.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "rootDiskGiB",
                            ["title"] = "Root Disk Gi B",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "System files size in GiB.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "runStartedAt",
                            ["title"] = "Run Started At",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["req"] = true,
                            ["short"] = "Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "runtime",
                            ["title"] = "Runtime",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "scheduledAt",
                            ["title"] = "Scheduled At",
                            ["type"] = "`$STRING`",
                            ["short"] = "The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "secrets",
                            ["title"] = "Secrets",
                            ["type"] = "`$ANY`",
                            ["short"] = "Proxy Secrets from this org.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "snapshot",
                            ["title"] = "Snapshot",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "snapshotId",
                            ["title"] = "Snapshot Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "spec",
                            ["title"] = "Spec",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                            ["short"] = "A sandbox's size.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`succeeded` and `failed` are terminal.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "storage",
                            ["title"] = "Storage",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                            ["short"] = "The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "suspendable",
                            ["title"] = "Suspendable",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "template",
                            ["title"] = "Template",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "templateId",
                            ["title"] = "Template Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "templateVersion",
                            ["title"] = "Template Version",
                            ["type"] = "`$STRING`",
                            ["short"] = "Default: the version `GET /v1/templates` marks `latest`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "trigger",
                            ["title"] = "Trigger",
                            ["type"] = "`$STRING`",
                            ["short"] = "Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "twin",
                            ["title"] = "Twin",
                            ["type"] = "`$ANY`",
                            ["short"] = "On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "type",
                            ["title"] = "Type",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "vault",
                            ["title"] = "Vault",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$BOOLEAN`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$BOOLEAN`",
                                },
                            },
                            ["short"] = "Whether legacy Vault delivery is enabled.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "vcpus",
                            ["title"] = "Vcpus",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`).",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "machine",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/connections",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "connections",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "connections",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "connections",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/fork",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "fork",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "fork",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["acceptMinimumLease"] = "`reqdata.accept_minimum_lease`",
                                            ["autoSuspendAfterSeconds"] = "`reqdata.auto_suspend_after_second`",
                                            ["deleteAfterSeconds"] = "`reqdata.delete_after_second`",
                                            ["directSecrets"] = "`reqdata.direct_secret`",
                                            ["elsewhere"] = "`reqdata.elsewhere`",
                                            ["envSecrets"] = "`reqdata.env_secret`",
                                            ["maxRunMinutes"] = "`reqdata.max_run_minute`",
                                            ["memMiB"] = "`reqdata.mem_mi_b`",
                                            ["metadata"] = "`reqdata.metadata`",
                                            ["name"] = "`reqdata.name`",
                                            ["networkPolicy"] = "`reqdata.network_policy`",
                                            ["secrets"] = "`reqdata.secret`",
                                            ["vcpus"] = "`reqdata.vcpus`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "fork",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/restore",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "restore",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "restore",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["acceptMinimumLease"] = "`reqdata.accept_minimum_lease`",
                                            ["desiredState"] = "`reqdata.desired_state`",
                                            ["snapshotId"] = "`reqdata.snapshot_id`",
                                            ["timeoutSeconds"] = "`reqdata.timeout_second`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "restore",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/resume",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "resume",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "resume",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["vault"] = "`reqdata.vault`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "resume",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/start",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "start",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "start",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["acceptMinimumLease"] = "`reqdata.accept_minimum_lease`",
                                            ["host"] = "`reqdata.host`",
                                            ["memMiB"] = "`reqdata.mem_mi_b`",
                                            ["queue"] = "`reqdata.queue`",
                                            ["rescue"] = "`reqdata.rescue`",
                                            ["vault"] = "`reqdata.vault`",
                                            ["vcpus"] = "`reqdata.vcpus`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "start",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/stop",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "stop",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "stop",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["discardMemory"] = "`reqdata.discard_memory`",
                                            ["now"] = "`reqdata.now`",
                                            ["timeoutSeconds"] = "`reqdata.timeout_second`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "now",
                                                ["orig"] = "now",
                                                ["type"] = "`$BOOLEAN`",
                                                ["kind"] = "query",
                                                ["field"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "stop",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/suspend",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "suspend",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "suspend",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "suspend",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["acceptMinimumLease"] = "`reqdata.accept_minimum_lease`",
                                            ["appServices"] = "`reqdata.app_service`",
                                            ["appTemplateId"] = "`reqdata.app_template_id`",
                                            ["archiveSeconds"] = "`reqdata.archive_second`",
                                            ["autoSuspendAfterSeconds"] = "`reqdata.auto_suspend_after_second`",
                                            ["deleteAfterSeconds"] = "`reqdata.delete_after_second`",
                                            ["desiredState"] = "`reqdata.desired_state`",
                                            ["directSecrets"] = "`reqdata.direct_secret`",
                                            ["env"] = "`reqdata.env`",
                                            ["envSecrets"] = "`reqdata.env_secret`",
                                            ["failFast"] = "`reqdata.fail_fast`",
                                            ["gpu"] = "`reqdata.gpu`",
                                            ["guestUser"] = "`reqdata.guest_user`",
                                            ["identities"] = "`reqdata.identity`",
                                            ["imageId"] = "`reqdata.image_id`",
                                            ["maxRunMinutes"] = "`reqdata.max_run_minute`",
                                            ["memMiB"] = "`reqdata.mem_mi_b`",
                                            ["metadata"] = "`reqdata.metadata`",
                                            ["model"] = "`reqdata.model`",
                                            ["name"] = "`reqdata.name`",
                                            ["networkPolicy"] = "`reqdata.network_policy`",
                                            ["orgId"] = "`reqdata.org_id`",
                                            ["persistentDiskGiB"] = "`reqdata.persistent_disk_gi_b`",
                                            ["pool"] = "`reqdata.pool`",
                                            ["queue"] = "`reqdata.queue`",
                                            ["rootDiskGiB"] = "`reqdata.root_disk_gi_b`",
                                            ["secrets"] = "`reqdata.secret`",
                                            ["snapshotId"] = "`reqdata.snapshot_id`",
                                            ["templateId"] = "`reqdata.template_id`",
                                            ["templateVersion"] = "`reqdata.template_version`",
                                            ["vault"] = "`reqdata.vault`",
                                            ["vcpus"] = "`reqdata.vcpus`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/access",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "access",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "access",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "access",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/app/open",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "app",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "open",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "app",
                                        "open",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "app_open",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/app/retry",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "app",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "retry",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "app",
                                        "retry",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "app_retry",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/desktop",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "desktop",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "desktop",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "desktop",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/desktop/stream",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "desktop",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "stream",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "desktop",
                                        "stream",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "desktop_stream",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/exec",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "exec",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "exec",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "exec",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["alternatives"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["kind"] = "raw",
                                                ["media"] = "text/event-stream",
                                            },
                                        },
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/port-agent",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "port-agent",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "port-agent",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "port_agent",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/wake",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "wake",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "wake",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "wake",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["page"] = new Dictionary<string, object?>
                                        {
                                            ["cursor"] = "`body.nextCursor`",
                                        },
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.machines`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "cursor",
                                                ["orig"] = "cursor",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "metadata",
                                                ["orig"] = "metadata",
                                                ["type"] = "`$ARRAY`",
                                                ["kind"] = "query",
                                                ["field"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/connection-info",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "connection-info",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "connection-info",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "connection_info",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/disk",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "disk",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "disk",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "disk",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/usage",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "usage",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "usage",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "from",
                                                ["orig"] = "from",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "to",
                                                ["orig"] = "to",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "usage",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/machines/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "x_confirm_delete",
                                                ["orig"] = "X-Confirm-Delete",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "now",
                                                ["orig"] = "now",
                                                ["type"] = "`$BOOLEAN`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/machines/{id}/desktop/stream",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "desktop",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "stream",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "desktop",
                                        "stream",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "desktop_stream",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/machines/{id}/ssh-tokens",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "ssh-tokens",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                        "ssh-tokens",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "ssh_tokens",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/v1/machines/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["apply"] = "`reqdata.apply`",
                                            ["autoSuspendAfterSeconds"] = "`reqdata.auto_suspend_after_second`",
                                            ["cancelScheduled"] = "`reqdata.cancel_scheduled`",
                                            ["maxRunMinutes"] = "`reqdata.max_run_minute`",
                                            ["memMiB"] = "`reqdata.mem_mi_b`",
                                            ["metadata"] = "`reqdata.metadata`",
                                            ["name"] = "`reqdata.name`",
                                            ["networkPolicy"] = "`reqdata.network_policy`",
                                            ["persistentDiskGiB"] = "`reqdata.persistent_disk_gi_b`",
                                            ["rootDiskGiB"] = "`reqdata.root_disk_gi_b`",
                                            ["vault"] = "`reqdata.vault`",
                                            ["vcpus"] = "`reqdata.vcpus`",
                                        },
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.app_template",
                                    ["kind"] = "field",
                                    ["via"] = "appTemplateId",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.operation",
                                    ["kind"] = "field",
                                    ["via"] = "operationId",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "field",
                                    ["via"] = "orgId",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.template",
                                    ["kind"] = "field",
                                    ["via"] = "templateId",
                                },
                            },
                        },
                    },
                },
                ["machine_identity"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "identities",
                            ["title"] = "Identities",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "items",
                            ["title"] = "Items",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "none: no selection.",
                        },
                    },
                    ["name"] = "machine_identity",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/identities",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "identities",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "identities",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PUT",
                                    ["orig"] = "/v1/machines/{id}/identities",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "identities",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "identities",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["machine_log"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "console",
                            ["title"] = "Console",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "Console output: the last `tail` lines, or with `after`, the output written since that cursor.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "consoleReset",
                            ["title"] = "Console Reset",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "`after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "consoleTruncated",
                            ["title"] = "Console Truncated",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "consoleUnavailable",
                            ["title"] = "Console Unavailable",
                            ["type"] = "`$STRING`",
                            ["short"] = "Why there is no console output, e.g.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cursor",
                            ["title"] = "Cursor",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Where `console` ends; pass it as `after` to read only newer output.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "operations",
                            ["title"] = "Operations",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["short"] = "The last 20 operations, oldest first.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The sandbox's state, as on Machine.",
                        },
                    },
                    ["name"] = "machine_log",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/logs",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "logs",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "logs",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "after",
                                                ["orig"] = "after",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "tail",
                                                ["orig"] = "tail",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["machine_metric"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cpuCount",
                            ["title"] = "Cpu Count",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "vCPUs.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cpuUsedPct",
                            ["title"] = "Cpu Used Pct",
                            ["type"] = "`$NUMBER`",
                            ["req"] = true,
                            ["short"] = "CPU time used over the sandbox's vCPUs, 0-100.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "diskReadBytesPerSec",
                            ["title"] = "Disk Read Bytes Per Sec",
                            ["type"] = "`$NUMBER`",
                            ["short"] = "Storage reads, bytes per second over 90 s.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "diskTotal",
                            ["title"] = "Disk Total",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Disk (`/data`) size; the root filesystem is not counted.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "diskUsed",
                            ["title"] = "Disk Used",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "`/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "diskWriteBytesPerSec",
                            ["title"] = "Disk Write Bytes Per Sec",
                            ["type"] = "`$NUMBER`",
                            ["short"] = "Storage writes, bytes per second over 90 s.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuCount",
                            ["title"] = "Gpu Count",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "GPU sandboxes only: the sandbox's GPUs.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuMemTotal",
                            ["title"] = "Gpu Mem Total",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "GPU sandboxes only: its GPU type's memory times gpuCount, bytes.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuMemUsed",
                            ["title"] = "Gpu Mem Used",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuUsedPct",
                            ["title"] = "Gpu Used Pct",
                            ["type"] = "`$NUMBER`",
                            ["short"] = "GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "memTotal",
                            ["title"] = "Mem Total",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Memory size.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "memUsed",
                            ["title"] = "Mem Used",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "netInBytesPerSec",
                            ["title"] = "Net In Bytes Per Sec",
                            ["type"] = "`$NUMBER`",
                            ["short"] = "Network traffic to the sandbox, bytes per second over 90 s.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "netOutBytesPerSec",
                            ["title"] = "Net Out Bytes Per Sec",
                            ["type"] = "`$NUMBER`",
                            ["short"] = "Network traffic from the sandbox (egress), bytes per second over 90 s.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "timestamp",
                            ["title"] = "Timestamp",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                    },
                    ["name"] = "machine_metric",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/metrics",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "metrics",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "metrics",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.metrics`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "since",
                                                ["orig"] = "since",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["machine_secret"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "directSecrets",
                            ["title"] = "Direct Secrets",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["short"] = "Direct references (names and paths, never values), envSecrets included.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "envSecrets",
                            ["title"] = "Env Secrets",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["short"] = "Direct references that are exactly the same-name shorthand ({secret X, env X}, no file).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "guest",
                            ["title"] = "Guest",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Managed environment and public CA installation.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "items",
                            ["title"] = "Items",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["short"] = "Effective selected Secrets, including proxy all.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "proxy",
                            ["title"] = "Proxy",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Last node acknowledgement, not continuous health.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "secrets",
                            ["title"] = "Secrets",
                            ["type"] = "`$ANY`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ANY`",
                                },
                            },
                            ["short"] = "Proxy selection only.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "usage",
                            ["title"] = "Usage",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Present when the server records proxied request counts: one entry per selected proxy Secret.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "version",
                            ["title"] = "Version",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Version of this sandbox's selection configuration.",
                        },
                    },
                    ["name"] = "machine_secret",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/secrets",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "secrets",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "secrets",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/secrets",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "secrets",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "secrets",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/v1/machines/{id}/secrets",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "secrets",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "secrets",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["machine_vault"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "applied",
                            ["title"] = "Applied",
                            ["type"] = "`$ANY`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["load"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$ANY`",
                                },
                            },
                            ["short"] = "The last write into the machine; null: none yet.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "at",
                            ["title"] = "At",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["title"] = "Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["load"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$BOOLEAN`",
                                },
                            },
                            ["short"] = "The machine takes the Vault.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "env",
                            ["title"] = "Env",
                            ["type"] = "`$ARRAY`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["short"] = "The variables exported.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "error",
                            ["title"] = "Error",
                            ["type"] = "`$STRING`",
                            ["short"] = "Why the write failed, when it did.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "files",
                            ["title"] = "Files",
                            ["type"] = "`$ARRAY`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["short"] = "The files written (or, when the write failed, those of the last write, kept for the next reconciliation).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "items",
                            ["title"] = "Items",
                            ["type"] = "`$ARRAY`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["load"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["short"] = "The items that apply with the machine's current metadata (none when enabled is false).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "kept",
                            ["title"] = "Kept",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Files that no longer apply but were left (changed in the machine since, or not writable).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "removed",
                            ["title"] = "Removed",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Files of an earlier write removed because they no longer apply.",
                        },
                    },
                    ["name"] = "machine_vault",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/vault",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "vault",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "vault",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/vault",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "vault",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "vault",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["me"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "activated",
                            ["title"] = "Activated",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This account passed the invite gate (admins always have).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "admin",
                            ["title"] = "Admin",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "The user is an admin and may use the admin-only endpoints (`/v1/admin`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "adminUrl",
                            ["title"] = "Admin Url",
                            ["type"] = "`$STRING`",
                            ["short"] = "Admins only: the origin of the admin console when it has its own (the server's `adminUrl`).",
                            ["format"] = "uri",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "allowedSpecs",
                            ["title"] = "Allowed Specs",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "alwaysOnAllowed",
                            ["title"] = "Always On Allowed",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "avatarUrl",
                            ["title"] = "Avatar Url",
                            ["type"] = "`$STRING`",
                            ["format"] = "uri",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "billingEnabled",
                            ["title"] = "Billing Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Paid plans can be subscribed: the server has Stripe configured.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "csrfToken",
                            ["title"] = "Csrf Token",
                            ["type"] = "`$STRING`",
                            ["short"] = "Browser sessions only.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "directSecretRefs",
                            ["title"] = "Direct Secret Refs",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "disabled",
                            ["title"] = "Disabled",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "An administrator disabled the account.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "diskResize",
                            ["title"] = "Disk Resize",
                            ["type"] = "`$STRING`",
                            ["short"] = "An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "email",
                            ["title"] = "Email",
                            ["type"] = "`$STRING`",
                            ["short"] = "The account's email, which an org invite must be sent to for it to join.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "emailInvites",
                            ["title"] = "Email Invites",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This server emails workspace invites (server.json `email`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "exportOnly",
                            ["title"] = "Export Only",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This session can only export the account's own data (docs/data-export.md, \"Disabled accounts\"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "fixedAutoSuspendSeconds",
                            ["title"] = "Fixed Auto Suspend Seconds",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "idleChoicesSeconds",
                            ["title"] = "Idle Choices Seconds",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "inviteRequired",
                            ["title"] = "Invite Required",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This server gates new accounts behind an invite code (docs/invites.md).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "liveResize",
                            ["title"] = "Live Resize",
                            ["type"] = "`$STRING`",
                            ["short"] = "The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "login",
                            ["title"] = "Login",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "GitHub login at last sign-in (display only).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "macQueue",
                            ["title"] = "Mac Queue",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineMetrics",
                            ["title"] = "Machine Metrics",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "manualLifecycle",
                            ["title"] = "Manual Lifecycle",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "movePersonal",
                            ["title"] = "Move Personal",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "networkPolicy",
                            ["title"] = "Network Policy",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "oauthPublishing",
                            ["title"] = "Oauth Publishing",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "org",
                            ["title"] = "Org",
                            ["type"] = "`$ANY`",
                            ["short"] = "The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["short"] = "Set for a workspace API key: its workspace.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "paidActivation",
                            ["title"] = "Paid Activation",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "plans",
                            ["title"] = "Plans",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "resizeRestart",
                            ["title"] = "Resize Restart",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This server takes `PATCH /v1/machines/{id}` `apply: \"restart\"` (one stop, resize, start operation).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "termsVersion",
                            ["title"] = "Terms Version",
                            ["type"] = "`$STRING`",
                            ["short"] = "The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "userId",
                            ["title"] = "User Id",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Instabox user ID.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "waitlist",
                            ["title"] = "Waitlist",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "The account's place in the line invite codes go out from and its referral link (docs/invites.md, \"Referrals\").",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "webhooksEnabled",
                            ["title"] = "Webhooks Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This server offers org webhooks (docs/webhooks.md).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "workspaces",
                            ["title"] = "Workspaces",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`).",
                        },
                    },
                    ["name"] = "me",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/me",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "me",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "me",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>(),
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "field",
                                    ["via"] = "orgId",
                                },
                            },
                        },
                    },
                },
                ["member"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "When they joined.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "email",
                            ["title"] = "Email",
                            ["type"] = "`$STRING`",
                            ["short"] = "Verified email, when available.",
                            ["format"] = "email",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "login",
                            ["title"] = "Login",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "role",
                            ["title"] = "Role",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "userId",
                            ["title"] = "User Id",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["format"] = "int64",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "member",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/members",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "members",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "members",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.members`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/orgs/{id}/members/{userId}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "members",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "members",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["userId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "userId",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/v1/orgs/{id}/members/{userId}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "members",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "members",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["userId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "userId",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["oom_claim"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "anonRssBytes",
                            ["title"] = "Anon Rss Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The anonymous part of rssBytes.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "at",
                            ["title"] = "At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "When it was killed (to about a second).",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "bootId",
                            ["title"] = "Boot Id",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cgroup",
                            ["title"] = "Cgroup",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["short"] = "A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "pid",
                            ["title"] = "Pid",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "process",
                            ["title"] = "Process",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "rssBytes",
                            ["title"] = "Rss Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Its resident memory when it was killed (anonymous, file and shared).",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "uid",
                            ["title"] = "Uid",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The killed process's user ID, when the kernel logged it.",
                        },
                    },
                    ["name"] = "oom_claim",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/oom/claim",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "oom",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "claim",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "oom",
                                        "claim",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = new Dictionary<string, object?>
                                        {
                                            ["bootId"] = "`reqdata.boot_id`",
                                            ["cgroup"] = "`reqdata.cgroup`",
                                        },
                                        ["res"] = "`body.oomKill`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                        ["area"] = "$.main.kit.area.oom",
                    },
                },
                ["operation"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "error",
                            ["title"] = "Error",
                            ["type"] = "`$ANY`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "forkInherited",
                            ["title"] = "Fork Inherited",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "forkMade",
                            ["title"] = "Fork Made",
                            ["type"] = "`$STRING`",
                            ["short"] = "On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machine",
                            ["title"] = "Machine",
                            ["type"] = "`$ANY`",
                            ["short"] = "The sandbox as it is when `GET /v1/operations/{id}` is read.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "phase",
                            ["title"] = "Phase",
                            ["type"] = "`$STRING`",
                            ["short"] = "Free text progress, e.g.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "scheduledAt",
                            ["title"] = "Scheduled At",
                            ["type"] = "`$STRING`",
                            ["short"] = "The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "state",
                            ["title"] = "State",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`succeeded` and `failed` are terminal.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "trigger",
                            ["title"] = "Trigger",
                            ["type"] = "`$STRING`",
                            ["short"] = "Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "twin",
                            ["title"] = "Twin",
                            ["type"] = "`$ANY`",
                            ["short"] = "On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "type",
                            ["title"] = "Type",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "operation",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/operations/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "operations",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "operations",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "wait",
                                                ["orig"] = "wait",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "25s",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "field",
                                    ["via"] = "machineId",
                                },
                            },
                        },
                    },
                },
                ["org"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "allowedSpecs",
                            ["title"] = "Allowed Specs",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "billing",
                            ["title"] = "Billing",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "The org's Stripe subscription (docs/pricing.md); absent when it never had one.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cardMissingAt",
                            ["title"] = "Card Missing At",
                            ["type"] = "`$STRING`",
                            ["short"] = "Set while a workspace has no card on file.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "disabledAt",
                            ["title"] = "Disabled At",
                            ["type"] = "`$STRING`",
                            ["short"] = "Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out).",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "kind",
                            ["title"] = "Kind",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "limits",
                            ["title"] = "Limits",
                            ["type"] = "`$OBJECT`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "personal",
                            ["title"] = "Personal",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["short"] = "`kind` is `personal`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "purgeAt",
                            ["title"] = "Purge At",
                            ["type"] = "`$STRING`",
                            ["short"] = "Set on a disabled workspace: when its sandboxes and snapshots are deleted.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "role",
                            ["title"] = "Role",
                            ["type"] = "`$STRING`",
                            ["short"] = "Your role in the org.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "tier",
                            ["title"] = "Tier",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "usage",
                            ["title"] = "Usage",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a…",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "org",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.orgs`",
                                    },
                                    ["args"] = new Dictionary<string, object?>(),
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "period",
                                                ["orig"] = "period",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/v1/orgs/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>(),
                    },
                },
                ["port"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "access",
                            ["title"] = "Access",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "`public`: anyone with the URL.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "address",
                            ["title"] = "Address",
                            ["type"] = "`$STRING`",
                            ["short"] = "`tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$NULL`",
                            ["short"] = "Always null (public ports do not expire); kept for older in-guest instabox-port agents.",
                            ["deprecated"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The publication's ID; a new one after an unpublish, an access change or a token rotation.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "Omitted: the current name, or \"Port N\" for a new port.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "port",
                            ["title"] = "Port",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "protocol",
                            ["title"] = "Protocol",
                            ["type"] = "`$STRING`",
                            ["short"] = "`http`: an HTTPS URL.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "rotateToken",
                            ["title"] = "Rotate Token",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "With a private port: a new token, returned in the response; connections that used the old one close.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "token",
                            ["title"] = "Token",
                            ["type"] = "`$STRING`",
                            ["short"] = "A private port's token (`ibp_...`), only in the publish response that created or rotated it.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "tokenUrl",
                            ["title"] = "Token Url",
                            ["type"] = "`$STRING`",
                            ["short"] = "`url` with `?_token=<token>`: the link to share.",
                            ["format"] = "uri",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "url",
                            ["title"] = "Url",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`.",
                            ["format"] = "uri",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "port",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/ports",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "ports",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "ports",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/ports",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "ports",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "ports",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.ports`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/ports",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "ports",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "ports",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.ports`",
                                    },
                                    ["args"] = new Dictionary<string, object?>(),
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/machines/{id}/ports/{port}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "ports",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "ports",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                            ["port"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "port",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["process"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "command",
                            ["title"] = "Command",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The full command line.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cpuPercent",
                            ["title"] = "Cpu Percent",
                            ["type"] = "`$NUMBER`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "elapsedSeconds",
                            ["title"] = "Elapsed Seconds",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "memPercent",
                            ["title"] = "Mem Percent",
                            ["type"] = "`$NUMBER`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "pid",
                            ["title"] = "Pid",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "ppid",
                            ["title"] = "Ppid",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "user",
                            ["title"] = "User",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                    },
                    ["name"] = "process",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/processes",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "processes",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "processes",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.processes`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "all",
                                                ["orig"] = "all",
                                                ["type"] = "`$BOOLEAN`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["secret"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "delivery",
                            ["title"] = "Delivery",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "hosts",
                            ["title"] = "Hosts",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                            ["short"] = "Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "Stable identity retained by replacements; deletion and recreation makes a new ID.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "A unique environment variable name within an org.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "size",
                            ["title"] = "Size",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Raw value size in bytes.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "value",
                            ["title"] = "Value",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "UTF-8 text without NUL, at most 65536 bytes.",
                            ["writeOnly"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "version",
                            ["title"] = "Version",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "secret",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/secrets",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "secrets",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "secrets",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.items`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/orgs/{id}/secrets/{name}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "secrets",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "secrets",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["name"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "name",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PUT",
                                    ["orig"] = "/v1/orgs/{id}/secrets/{name}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "secrets",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "secrets",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["name"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "name",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["secret_import"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "delivery",
                            ["title"] = "Delivery",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "hosts",
                            ["title"] = "Hosts",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "items",
                            ["title"] = "Items",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "values",
                            ["title"] = "Values",
                            ["type"] = "`$OBJECT`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$OBJECT`",
                                },
                            },
                            ["short"] = "Names and values to replace atomically; omitted names stay unchanged.",
                        },
                    },
                    ["name"] = "secret_import",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/secrets/import",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "secrets",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "import",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "secrets",
                                        "import",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.secret",
                                    ["kind"] = "segment",
                                },
                            },
                        },
                    },
                },
                ["snapshot"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "dataSizeBytes",
                            ["title"] = "Data Size Bytes",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "defaultSpec",
                            ["title"] = "Default Spec",
                            ["type"] = "`$ANY`",
                            ["short"] = "The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the…",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["title"] = "Description",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "error",
                            ["title"] = "Error",
                            ["type"] = "`$STRING`",
                            ["short"] = "Why a `failed` snapshot failed.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "exclusiveBytes",
                            ["title"] = "Exclusive Bytes",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "No longer computed; servers leave it out.",
                            ["deprecated"] = true,
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "forFork",
                            ["title"] = "For Fork",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Saved to fork its source (`instabox fork`, when the native fork cannot run).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "guestUser",
                            ["title"] = "Guest User",
                            ["type"] = "`$STRING`",
                            ["short"] = "The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`sn_...` (`im_...` for older snapshots).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "Unique among the org's live snapshots.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "The org the snapshot belongs to (its source sandbox's).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "publishedAt",
                            ["title"] = "Published At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When the visibility became community or official.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "publisherLogin",
                            ["title"] = "Publisher Login",
                            ["type"] = "`$STRING`",
                            ["short"] = "Who shared or published it.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "rootOnly",
                            ["title"] = "Root Only",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Save the system files only, not the storage (`/data`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "rootSizeBytes",
                            ["title"] = "Root Size Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "sizeLocked",
                            ["title"] = "Size Locked",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "sourceMachineId",
                            ["title"] = "Source Machine Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "sourceSnapshotSeq",
                            ["title"] = "Source Snapshot Seq",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "status",
                            ["title"] = "Status",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "`ready` can be used.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "template",
                            ["title"] = "Template",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "visibility",
                            ["title"] = "Visibility",
                            ["type"] = "`$STRING`",
                            ["short"] = "Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates).",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "snapshot",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/snapshots",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "snapshots",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "snapshots",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "idempotency_key",
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/snapshots",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "snapshots",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "snapshots",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.snapshots`",
                                    },
                                    ["args"] = new Dictionary<string, object?>(),
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/snapshots/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "snapshots",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "snapshots",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/snapshots/{id}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "snapshots",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "snapshots",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["header"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "idempotency_key",
                                                ["orig"] = "Idempotency-Key",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "x_confirm_delete",
                                                ["orig"] = "X-Confirm-Delete",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "header",
                                            },
                                        },
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "idempotency_key",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "field",
                                    ["via"] = "orgId",
                                },
                            },
                        },
                    },
                },
                ["ssh_token"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "background",
                            ["title"] = "Background",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "True for a background token.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "backgroundActive",
                            ["title"] = "Background Active",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "command",
                            ["title"] = "Command",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "`ssh -p <port> <token>@<host>` (without `-p` on port 22).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["list"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$STRING`",
                            ["short"] = "Absent: the token does not expire (`noExpiry`).",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "host",
                            ["title"] = "Host",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "hostKeyFingerprint",
                            ["title"] = "Host Key Fingerprint",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "Connection ID (`cn_…`) of the token's grant.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machineId",
                            ["title"] = "Machine Id",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "moshCommand",
                            ["title"] = "Mosh Command",
                            ["type"] = "`$STRING`",
                            ["short"] = "The same login with mosh: `mosh --ssh=\"ssh -p <port>\" <token>@<host>` (`mosh <token>@<host>` on port 22).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "noExpiry",
                            ["title"] = "No Expiry",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "A token that works until it is revoked: the reply has no `expiresAt`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "port",
                            ["title"] = "Port",
                            ["type"] = "`$INTEGER`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$INTEGER`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "revokedAt",
                            ["title"] = "Revoked At",
                            ["type"] = "`$STRING`",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "token",
                            ["title"] = "Token",
                            ["type"] = "`$STRING`",
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["req"] = true,
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["short"] = "`ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "ttlSeconds",
                            ["title"] = "Ttl Seconds",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "Default 604800 (7 days), max 2592000 (30 days).",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "ssh_token",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/ssh-tokens",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "ssh-tokens",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "ssh-tokens",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/machines/{id}/ssh-tokens",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "ssh-tokens",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "ssh-tokens",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.tokens`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/machines/{id}/ssh-tokens/{tokenID}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "ssh-tokens",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "ssh-tokens",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                            ["tokenID"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "tokenID",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
                ["template"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "arch",
                            ["title"] = "Arch",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "capabilities",
                            ["title"] = "Capabilities",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "`identity-reset`: its sandboxes can be snapshotted.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "creatable",
                            ["title"] = "Creatable",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "default",
                            ["title"] = "Default",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "defaultSpec",
                            ["title"] = "Default Spec",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                            ["short"] = "A sandbox's size.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["title"] = "Description",
                            ["type"] = "`$STRING`",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "digest",
                            ["title"] = "Digest",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "sha256:<rootfs sha>",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpu",
                            ["title"] = "Gpu",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuMode",
                            ["title"] = "Gpu Mode",
                            ["type"] = "`$STRING`",
                            ["short"] = "On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuTypes",
                            ["title"] = "Gpu Types",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "On a GPU template, the GPU types a create from it may ask for.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "hidden",
                            ["title"] = "Hidden",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This template is no longer offered for new sandboxes: a create naming it is refused.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "kernel",
                            ["title"] = "Kernel",
                            ["type"] = "`$STRING`",
                            ["short"] = "The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "latest",
                            ["title"] = "Latest",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "minimumLease",
                            ["title"] = "Minimum Lease",
                            ["type"] = "`$ANY`",
                            ["short"] = "On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "os",
                            ["title"] = "Os",
                            ["type"] = "`$STRING`",
                            ["short"] = "The template's guest OS.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "ownSize",
                            ["title"] = "Own Size",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "pool",
                            ["title"] = "Pool",
                            ["type"] = "`$STRING`",
                            ["short"] = "Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "preboot",
                            ["title"] = "Preboot",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "prebootSpecs",
                            ["title"] = "Preboot Specs",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "The sizes `preboot` applies to.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "restricted",
                            ["title"] = "Restricted",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "runtime",
                            ["title"] = "Runtime",
                            ["type"] = "`$OBJECT`",
                            ["short"] = "Software baked into the template, e.g.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "sizes",
                            ["title"] = "Sizes",
                            ["type"] = "`$ARRAY`",
                            ["short"] = "A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "staged",
                            ["title"] = "Staged",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "A new version on its way to the hosts: a create may name it with `templateVersion`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "version",
                            ["title"] = "Version",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "template",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/templates",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "templates",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "templates",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.templates`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "orgId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>(),
                    },
                },
                ["upload_url"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresAt",
                            ["title"] = "Expires At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "expiresInSeconds",
                            ["title"] = "Expires In Seconds",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "Lifetime; default 900.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "maxBytes",
                            ["title"] = "Max Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "The largest body the URL takes (5 GiB).",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "method",
                            ["title"] = "Method",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "mode",
                            ["title"] = "Mode",
                            ["type"] = "`$STRING`",
                            ["short"] = "Octal permissions, for example 0755 (default an existing file's, else 0644).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "parents",
                            ["title"] = "Parents",
                            ["type"] = "`$BOOLEAN`",
                            ["short"] = "Create missing parent directories.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "path",
                            ["title"] = "Path",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "Absolute path of the file to write.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "url",
                            ["title"] = "Url",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["short"] = "PUT the file's raw bytes here; it carries its own credential.",
                        },
                    },
                    ["name"] = "upload_url",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/machines/{id}/files/upload-url",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "machine_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "files",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "upload-url",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "machines",
                                        "{machine_id}",
                                        "files",
                                        "upload-url",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "machine_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "machine_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "machine_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.machine",
                                    ["kind"] = "param",
                                },
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.file",
                                    ["kind"] = "segment",
                                },
                            },
                        },
                    },
                },
                ["usage"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "allocatedDiskGiB",
                            ["title"] = "Allocated Disk Gi B",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "computedAt",
                            ["title"] = "Computed At",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["req"] = true,
                            ["short"] = "When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "cost",
                            ["title"] = "Cost",
                            ["type"] = "`$ANY`",
                            ["short"] = "This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit…",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "exclusiveBytes",
                            ["title"] = "Exclusive Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "No longer computed: always 0.",
                            ["deprecated"] = true,
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "images",
                            ["title"] = "Images",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Deprecated: `snapshots` (same value).",
                            ["deprecated"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "limits",
                            ["title"] = "Limits",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                            ["short"] = "Your limits.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "logicalBytes",
                            ["title"] = "Logical Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated).",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "machines",
                            ["title"] = "Machines",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Your sandboxes, in any state.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "org",
                            ["title"] = "Org",
                            ["type"] = "`$ANY`",
                            ["short"] = "The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "snapshots",
                            ["title"] = "Snapshots",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Your snapshots.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "storage",
                            ["title"] = "Storage",
                            ["type"] = "`$ANY`",
                            ["short"] = "storedBytes by sandbox, from the same measurement (no longer updated).",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "storedBytes",
                            ["title"] = "Stored Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`.",
                            ["format"] = "int64",
                        },
                    },
                    ["name"] = "usage",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/usage",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "usage",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "usage",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org",
                                                ["orig"] = "org",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["field"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>(),
                    },
                },
                ["usage_machine"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "computeUSD",
                            ["title"] = "Compute Usd",
                            ["type"] = "`$NUMBER`",
                            ["req"] = true,
                            ["short"] = "vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "deletedAt",
                            ["title"] = "Deleted At",
                            ["type"] = "`$STRING`",
                            ["short"] = "When the sandbox was deleted; absent for a live one.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "diskGiBSeconds",
                            ["title"] = "Disk Gi B Seconds",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Disk (`/data`) size times the seconds the sandbox existed at that size in the window.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "diskUSD",
                            ["title"] = "Disk Usd",
                            ["type"] = "`$NUMBER`",
                            ["req"] = true,
                            ["short"] = "That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "egressBytes",
                            ["title"] = "Egress Bytes",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "egressUSD",
                            ["title"] = "Egress Usd",
                            ["type"] = "`$NUMBER`",
                            ["req"] = true,
                            ["short"] = "Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "free",
                            ["title"] = "Free",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["short"] = "A free sandbox; its compute, disk and egress are not billed.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuSeconds",
                            ["title"] = "Gpu Seconds",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "GPUs times running seconds in the window; absent without GPUs.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuType",
                            ["title"] = "Gpu Type",
                            ["type"] = "`$STRING`",
                            ["short"] = "Their GPU type; absent without one.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpuUSD",
                            ["title"] = "Gpu Usd",
                            ["type"] = "`$NUMBER`",
                            ["short"] = "Its GPU time at the type's price per GPU-hour; absent without GPUs.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "gpus",
                            ["title"] = "Gpus",
                            ["type"] = "`$INTEGER`",
                            ["short"] = "The sandbox's GPUs; absent without one.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "memGiBSeconds",
                            ["title"] = "Mem Gi B Seconds",
                            ["type"] = "`$NUMBER`",
                            ["req"] = true,
                            ["short"] = "Memory GiB times running seconds.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "metadata",
                            ["title"] = "Metadata",
                            ["type"] = "`$OBJECT`",
                            ["req"] = true,
                            ["short"] = "The sandbox's metadata; `{}` without any.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "name",
                            ["title"] = "Name",
                            ["type"] = new List<object?>
                            {
                                "`$ONE`",
                                new List<object?>
                                {
                                    "`$STRING`",
                                    "`$NULL`",
                                },
                            },
                            ["req"] = true,
                            ["short"] = "The sandbox's name; null for a sandbox since moved to another workspace.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "runningSeconds",
                            ["title"] = "Running Seconds",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "Seconds the sandbox was running in the window.",
                            ["format"] = "int64",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "vcpuSeconds",
                            ["title"] = "Vcpu Seconds",
                            ["type"] = "`$INTEGER`",
                            ["req"] = true,
                            ["short"] = "vCPUs times running seconds.",
                            ["format"] = "int64",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "usage_machine",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/usage/machines",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "usage",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "machines",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "usage",
                                        "machines",
                                    },
                                    ["rename"] = new Dictionary<string, object?>(),
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["page"] = new Dictionary<string, object?>
                                        {
                                            ["total"] = "`body.total`",
                                        },
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.machines`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["query"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "from",
                                                ["orig"] = "from",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "limit",
                                                ["orig"] = "limit",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 20,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "metadata",
                                                ["orig"] = "metadata",
                                                ["type"] = "`$ARRAY`",
                                                ["kind"] = "query",
                                                ["field"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "offset",
                                                ["orig"] = "offset",
                                                ["type"] = "`$INTEGER`",
                                                ["kind"] = "query",
                                                ["example"] = 0,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "order",
                                                ["orig"] = "order",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "desc",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org",
                                                ["orig"] = "org",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "q",
                                                ["orig"] = "q",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "sort",
                                                ["orig"] = "sort",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                                ["example"] = "computeUSD",
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "to",
                                                ["orig"] = "to",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "query",
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>(),
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.usage",
                                    ["kind"] = "segment",
                                },
                            },
                        },
                    },
                },
                ["webhook"] = new Dictionary<string, object?>
                {
                    ["fields"] = new List<object?>
                    {
                        new Dictionary<string, object?>
                        {
                            ["name"] = "createdAt",
                            ["title"] = "Created At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "description",
                            ["title"] = "Description",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "disabledReason",
                            ["title"] = "Disabled Reason",
                            ["type"] = "`$STRING`",
                            ["short"] = "Why the server disabled it: every attempt failed for 5 days.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "enabled",
                            ["title"] = "Enabled",
                            ["type"] = "`$BOOLEAN`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["create"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$BOOLEAN`",
                                },
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$BOOLEAN`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "events",
                            ["title"] = "Events",
                            ["type"] = "`$ARRAY`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$ARRAY`",
                                },
                            },
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "failingSince",
                            ["title"] = "Failing Since",
                            ["type"] = "`$STRING`",
                            ["short"] = "The first failed attempt since the last success.",
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "id",
                            ["title"] = "Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "orgId",
                            ["title"] = "Org Id",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "secret",
                            ["title"] = "Secret",
                            ["type"] = "`$STRING`",
                            ["short"] = "The signing secret (`whsec_` + base64 key), only in the responses of create and rotate.",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "updatedAt",
                            ["title"] = "Updated At",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["format"] = "date-time",
                        },
                        new Dictionary<string, object?>
                        {
                            ["name"] = "url",
                            ["title"] = "Url",
                            ["type"] = "`$STRING`",
                            ["req"] = true,
                            ["op"] = new Dictionary<string, object?>
                            {
                                ["update"] = new Dictionary<string, object?>
                                {
                                    ["type"] = "`$STRING`",
                                },
                            },
                            ["format"] = "uri",
                        },
                    },
                    ["id"] = new Dictionary<string, object?>
                    {
                        ["field"] = "id",
                        ["name"] = "id",
                    },
                    ["name"] = "webhook",
                    ["op"] = new Dictionary<string, object?>
                    {
                        ["create"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "create",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/webhooks/{webhookId}/rotate",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "rotate",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                        "{id}",
                                        "rotate",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["webhookId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "webhookId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "rotate",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/webhooks/{webhookId}/test",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "test",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                        "{id}",
                                        "test",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["webhookId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "webhookId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["$action"] = "test",
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "POST",
                                    ["orig"] = "/v1/orgs/{id}/webhooks",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["list"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "list",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/webhooks",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body.items`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["load"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "load",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "GET",
                                    ["orig"] = "/v1/orgs/{id}/webhooks/{webhookId}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["webhookId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "webhookId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                        ["remove"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "remove",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "DELETE",
                                    ["orig"] = "/v1/orgs/{id}/webhooks/{webhookId}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["webhookId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "webhookId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                },
                            },
                        },
                        ["update"] = new Dictionary<string, object?>
                        {
                            ["input"] = "data",
                            ["name"] = "update",
                            ["points"] = new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["kind"] = "http",
                                    ["method"] = "PATCH",
                                    ["orig"] = "/v1/orgs/{id}/webhooks/{webhookId}",
                                    ["segments"] = new List<object?>
                                    {
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "v1",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "orgs",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "org_id",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["lit"] = "webhooks",
                                        },
                                        new Dictionary<string, object?>
                                        {
                                            ["var"] = "id",
                                        },
                                    },
                                    ["parts"] = new List<object?>
                                    {
                                        "v1",
                                        "orgs",
                                        "{org_id}",
                                        "webhooks",
                                        "{id}",
                                    },
                                    ["rename"] = new Dictionary<string, object?>
                                    {
                                        ["param"] = new Dictionary<string, object?>
                                        {
                                            ["id"] = "org_id",
                                            ["webhookId"] = "id",
                                        },
                                    },
                                    ["transform"] = new Dictionary<string, object?>
                                    {
                                        ["req"] = "`reqdata`",
                                        ["res"] = "`body`",
                                    },
                                    ["args"] = new Dictionary<string, object?>
                                    {
                                        ["params"] = new List<object?>
                                        {
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "id",
                                                ["orig"] = "webhookId",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                            new Dictionary<string, object?>
                                            {
                                                ["name"] = "org_id",
                                                ["orig"] = "id",
                                                ["type"] = "`$STRING`",
                                                ["kind"] = "param",
                                                ["reqd"] = true,
                                            },
                                        },
                                    },
                                    ["select"] = new Dictionary<string, object?>
                                    {
                                        ["exist"] = new List<object?>
                                        {
                                            "id",
                                            "org_id",
                                        },
                                    },
                                    ["credential"] = "required",
                                    ["response"] = new Dictionary<string, object?>
                                    {
                                        ["kind"] = "json",
                                        ["media"] = "application/json",
                                    },
                                },
                            },
                        },
                    },
                    ["relations"] = new Dictionary<string, object?>
                    {
                        ["ancestors"] = new List<object?>
                        {
                            new List<object?>
                            {
                                new Dictionary<string, object?>
                                {
                                    ["entity"] = "$.main.kit.entity.org",
                                    ["kind"] = "param",
                                },
                            },
                        },
                    },
                },
            },
            ["servers"] = new List<object?>
            {
                new Dictionary<string, object?>
                {
                    ["name"] = "0",
                    ["url"] = "https://api.instabox.sh",
                },
            },
            ["needs"] = new List<object?>
            {
                "apikey",
            },
            ["schemes"] = new List<object?>
            {
                new Dictionary<string, object?>
                {
                    ["name"] = "bearerAuth",
                    ["kind"] = "key",
                    ["credential"] = new List<object?>(),
                    ["needs"] = new List<object?>
                    {
                        "apikey",
                    },
                    ["auth"] = new Dictionary<string, object?>
                    {
                        ["prefix"] = "Bearer",
                    },
                },
                new Dictionary<string, object?>
                {
                    ["name"] = "apiKey",
                    ["kind"] = "key",
                    ["credential"] = new List<object?>(),
                    ["needs"] = new List<object?>
                    {
                        "apikey",
                    },
                    ["auth"] = new Dictionary<string, object?>
                    {
                        ["prefix"] = "",
                        ["in"] = "header",
                        ["name"] = "X-API-Key",
                    },
                },
                new Dictionary<string, object?>
                {
                    ["name"] = "sessionCookie",
                    ["kind"] = "key",
                    ["credential"] = new List<object?>(),
                    ["needs"] = new List<object?>(),
                    ["auth"] = new Dictionary<string, object?>
                    {
                        ["prefix"] = "",
                        ["in"] = "cookie",
                        ["name"] = "instabox_session",
                    },
                },
                new Dictionary<string, object?>
                {
                    ["name"] = "portAgent",
                    ["kind"] = "key",
                    ["credential"] = new List<object?>(),
                    ["needs"] = new List<object?>
                    {
                        "apikey",
                    },
                    ["auth"] = new Dictionary<string, object?>
                    {
                        ["prefix"] = "Bearer",
                        ["in"] = "header",
                        ["name"] = "Authorization",
                    },
                },
            },
        };
    }

    private static readonly Lazy<Dictionary<string, object?>> SharedConfigVal =
        new(MakeConfig);

    // The process-wide config, built once on first use.
    //
    // The returned dictionary is SHARED: treat it as read-only. Callers that
    // need to mutate should use MakeConfig, which always returns a fresh copy.
    public static Dictionary<string, object?> SharedConfig()
    {
        return SharedConfigVal.Value;
    }

    public static List<object?> FeaturePlugins(string name)
    {
        switch (name)
        {
            default:
                return new List<object?>();
        }
    }

    public static Feature.BaseFeature MakeFeature(string name)
    {
        switch (name)
        {
            case "debug":
                return new Feature.DebugFeature();
            case "idempotency":
                return new Feature.IdempotencyFeature();
            case "metrics":
                return new Feature.MetricsFeature();
            case "paging":
                return new Feature.PagingFeature();
            case "ratelimit":
                return new Feature.RatelimitFeature();
            case "retry":
                return new Feature.RetryFeature();
            case "secrets":
                return new Feature.SecretsFeature();
            case "test":
                return new Feature.TestFeature();
            case "timeout":
                return new Feature.TimeoutFeature();
            default:
                return new Feature.BaseFeature();
        }
    }
}
