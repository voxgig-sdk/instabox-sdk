"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.FEATURE_PLUGINS = exports.config = void 0;
const DebugFeature_1 = require("./feature/debug/DebugFeature");
const IdempotencyFeature_1 = require("./feature/idempotency/IdempotencyFeature");
const MetricsFeature_1 = require("./feature/metrics/MetricsFeature");
const PagingFeature_1 = require("./feature/paging/PagingFeature");
const RatelimitFeature_1 = require("./feature/ratelimit/RatelimitFeature");
const RetryFeature_1 = require("./feature/retry/RetryFeature");
const SecretsFeature_1 = require("./feature/secrets/SecretsFeature");
const TestFeature_1 = require("./feature/test/TestFeature");
const TimeoutFeature_1 = require("./feature/timeout/TimeoutFeature");
const FEATURE_CLASS = {
    debug: DebugFeature_1.DebugFeature,
    idempotency: IdempotencyFeature_1.IdempotencyFeature,
    metrics: MetricsFeature_1.MetricsFeature,
    paging: PagingFeature_1.PagingFeature,
    ratelimit: RatelimitFeature_1.RatelimitFeature,
    retry: RetryFeature_1.RetryFeature,
    secrets: SecretsFeature_1.SecretsFeature,
    test: TestFeature_1.TestFeature,
    timeout: TimeoutFeature_1.TimeoutFeature,
};
const FEATURE_PLUGINS = {};
exports.FEATURE_PLUGINS = FEATURE_PLUGINS;
class Config {
    makeFeature(fn) {
        const fc = FEATURE_CLASS[fn];
        const fi = new fc();
        return fi;
    }
    // False for a feature added at runtime via options.extend (station's
    // adopt path) - the constructor uses this to skip makeFeature for names
    // no generated class backs.
    hasFeature(fn) {
        return null != FEATURE_CLASS[fn];
    }
    main = {
        name: 'Instabox',
        slug: "instabox",
        version: "0.0.1",
        target: "ts",
    };
    feature = {
        debug: {
            "options": {
                "active": false,
                "max": 100,
                "redact": [
                    "authorization",
                    "cookie",
                    "set-cookie",
                    "api-key",
                    "apikey",
                    "x-api-key",
                    "idempotency-key"
                ],
                "trace": false
            },
            "optspec": {
                "now": "`$FUNCTION`",
                "onEntry": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "none"
        },
        idempotency: {
            "options": {
                "active": false,
                "header": "Idempotency-Key",
                "methods": [
                    "POST",
                    "PUT",
                    "PATCH",
                    "DELETE"
                ],
                "ops": [
                    "create",
                    "update",
                    "remove"
                ]
            },
            "optspec": {
                "keygen": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "none"
        },
        metrics: {
            "options": {
                "active": false
            },
            "optspec": {
                "now": "`$FUNCTION`",
                "sink": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "none"
        },
        paging: {
            "options": {
                "active": false,
                "afterVar": "after",
                "cursorParam": "cursor",
                "firstVar": "first",
                "limitParam": "limit",
                "next": "auto",
                "pageParam": "page",
                "startPage": 1
            },
            "optspec": {
                "limit": "`$NUMBER`",
                "ops": "`$LIST`"
            },
            "strict": true,
            "transport": "none"
        },
        ratelimit: {
            "options": {
                "active": false,
                "rate": 5
            },
            "optspec": {
                "burst": "`$NUMBER`",
                "now": "`$FUNCTION`",
                "sleep": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "wrap"
        },
        retry: {
            "options": {
                "active": false,
                "factor": 2,
                "maxDelay": 2000,
                "minDelay": 50,
                "retries": 2,
                "statuses": [
                    408,
                    425,
                    429,
                    500,
                    502,
                    503,
                    504
                ]
            },
            "optspec": {
                "jitter": "`$BOOLEAN`",
                "sleep": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "wrap"
        },
        secrets: {
            "options": {
                "active": false,
                "cache": true,
                "exchange": {
                    "active": false,
                    "clientid": "",
                    "clientsecret": "",
                    "grant": "refresh_token",
                    "method": "POST",
                    "path": "oauth/token",
                    "redirect": "refuse",
                    "refresh": "",
                    "request": "refresh_token",
                    "response": "access_token",
                    "retries": 1,
                    "scope": "",
                    "statuses": [
                        401
                    ],
                    "url": ""
                },
                "name": "apikey",
                "providers": []
            },
            "optspec": {
                "exchange": {
                    "`$OPEN`": true,
                    "url": [
                        "`$NOF`",
                        {
                            "min": 1
                        },
                        [
                            "`$EXACT`",
                            ""
                        ],
                        [
                            "`$LIKE`",
                            "^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]"
                        ],
                        "`$NIL`"
                    ]
                }
            },
            "strict": true,
            "transport": "wrap"
        },
        test: {
            "options": {
                "active": false
            },
            "optspec": {
                "binary": "`$MAP`",
                "entity": "`$MAP`",
                "net": "`$MAP`"
            },
            "strict": true,
            "transport": "base"
        },
        timeout: {
            "options": {
                "active": false,
                "ms": 30000
            },
            "optspec": {
                "clearTimer": "`$FUNCTION`",
                "now": "`$FUNCTION`",
                "setTimer": "`$FUNCTION`"
            },
            "strict": true,
            "transport": "wrap"
        },
    };
    options = {
        base: "https://api.instabox.sh",
        auth: {
            prefix: 'Bearer',
        },
        headers: {
            "content-type": "application/json"
        },
        entity: {
            activity_lease: {},
            app: {},
            app_template: {},
            delivery: {},
            exec_history_entry: {},
            export: {},
            export_source: {},
            feedback_report: {},
            file: {},
            github_job: {},
            github_job_stat: {},
            gpu_queue: {},
            identity: {},
            invite: {},
            invite_code: {},
            mac_queue: {},
            machine: {},
            machine_identity: {},
            machine_log: {},
            machine_metric: {},
            machine_secret: {},
            machine_vault: {},
            me: {},
            member: {},
            oom_claim: {},
            operation: {},
            org: {},
            port: {},
            process: {},
            secret: {},
            secret_import: {},
            snapshot: {},
            ssh_token: {},
            template: {},
            upload_url: {},
            usage: {},
            usage_machine: {},
            webhook: {},
        }
    };
    entity = {
        "activity_lease": {
            "fields": [
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "ttlSeconds",
                    "title": "Ttl Seconds",
                    "type": "`$INTEGER`",
                    "short": "30-3600 seconds; 0 or absent uses 300."
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "activity_lease",
            "op": {
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/machines/{id}/activity-leases/{leaseID}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "activity-leases"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "activity-leases",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id",
                                    "leaseID": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "leaseID",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "machine_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PUT",
                            "orig": "/v1/machines/{id}/activity-leases/{leaseID}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "activity-leases"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "activity-leases",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id",
                                    "leaseID": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "leaseID",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "app": {
            "fields": [],
            "name": "app",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/app",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "app"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "app"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "app_template": {
            "fields": [
                {
                    "name": "authorGithub",
                    "title": "Author Github",
                    "type": "`$STRING`",
                    "format": "uri"
                },
                {
                    "name": "authors",
                    "title": "Authors",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "availableGpu",
                    "title": "Available Gpu",
                    "type": "`$STRING`"
                },
                {
                    "name": "extras",
                    "title": "Extras",
                    "type": "`$ARRAY`"
                },
                {
                    "name": "gpus",
                    "title": "Gpus",
                    "type": "`$ARRAY`",
                    "req": true
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "installCount",
                    "title": "Install Count",
                    "type": "`$INTEGER`",
                    "format": "int64"
                },
                {
                    "name": "installScope",
                    "title": "Install Scope",
                    "type": "`$STRING`"
                },
                {
                    "name": "kind",
                    "title": "Kind",
                    "type": "`$STRING`"
                },
                {
                    "name": "recipeUrl",
                    "title": "Recipe Url",
                    "type": "`$STRING`",
                    "format": "uri"
                },
                {
                    "name": "title",
                    "title": "Title",
                    "type": "`$STRING`",
                    "req": true
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "app_template",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/app-templates",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "app-templates"
                                }
                            ],
                            "parts": [
                                "v1",
                                "app-templates"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "query": [
                                    {
                                        "name": "available_for",
                                        "orig": "availableFor",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "org",
                                        "orig": "org",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "delivery": {
            "fields": [
                {
                    "name": "attemptLog",
                    "title": "Attempt Log",
                    "type": "`$ARRAY`",
                    "req": true
                },
                {
                    "name": "attempts",
                    "title": "Attempts",
                    "type": "`$INTEGER`",
                    "req": true
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "eventId",
                    "title": "Event Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "eventType",
                    "title": "Event Type",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "lastAttemptAt",
                    "title": "Last Attempt At",
                    "type": "`$STRING`",
                    "format": "date-time"
                },
                {
                    "name": "lastError",
                    "title": "Last Error",
                    "type": "`$STRING`"
                },
                {
                    "name": "lastStatus",
                    "title": "Last Status",
                    "type": "`$INTEGER`"
                },
                {
                    "name": "nextAttemptAt",
                    "title": "Next Attempt At",
                    "type": "`$STRING`",
                    "short": "Pending only.",
                    "format": "date-time"
                },
                {
                    "name": "payload",
                    "title": "Payload",
                    "type": "`$OBJECT`",
                    "req": true,
                    "short": "The body of every webhook request."
                },
                {
                    "name": "retryable",
                    "title": "Retryable",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "short": "Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise)."
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "req": true
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "delivery",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/webhooks/{webhookId}/deliveries",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "webhook_id"
                                },
                                {
                                    "lit": "deliveries"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks",
                                "{webhook_id}",
                                "deliveries"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "webhookId": "webhook_id"
                                }
                            },
                            "transform": {
                                "page": {
                                    "cursor": "`body.nextCursor`"
                                },
                                "req": "`reqdata`",
                                "res": "`body.items`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "webhook_id",
                                        "orig": "webhookId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "cursor",
                                        "orig": "cursor",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 20
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id",
                                    "webhook_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "webhook_id"
                                },
                                {
                                    "lit": "deliveries"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "retry"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks",
                                "{webhook_id}",
                                "deliveries",
                                "{id}",
                                "retry"
                            ],
                            "rename": {
                                "param": {
                                    "deliveryId": "id",
                                    "id": "org_id",
                                    "webhookId": "webhook_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "deliveryId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "webhook_id",
                                        "orig": "webhookId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "retry",
                                "exist": [
                                    "id",
                                    "org_id",
                                    "webhook_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        },
                        {
                            "entity": "$.main.kit.entity.webhook",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "exec_history_entry": {
            "fields": [
                {
                    "name": "command",
                    "title": "Command",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes."
                },
                {
                    "name": "cwd",
                    "title": "Cwd",
                    "type": "`$STRING`",
                    "short": "The request's `cwd` (absent: HOME)."
                },
                {
                    "name": "durationMs",
                    "title": "Duration Ms",
                    "type": "`$INTEGER`",
                    "req": true,
                    "format": "int64"
                },
                {
                    "name": "endedAt",
                    "title": "Ended At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "exitCode",
                    "title": "Exit Code",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "Command ID (`ex_…`)."
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "outputTruncated",
                    "title": "Output Truncated",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "short": "The stored output is cut: the history keeps the first 64 KiB of each stream."
                },
                {
                    "name": "signal",
                    "title": "Signal",
                    "type": "`$STRING`",
                    "short": "The signal that killed the command, as the sandbox named it (absent otherwise)."
                },
                {
                    "name": "startedAt",
                    "title": "Started At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "status",
                    "title": "Status",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the…"
                },
                {
                    "name": "stderr",
                    "title": "Stderr",
                    "type": "`$STRING`",
                    "short": "The stored stderr (`GET /v1/machines/{id}/history/{execId}` only)."
                },
                {
                    "name": "stderrBytes",
                    "title": "Stderr Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Size of the stored stderr."
                },
                {
                    "name": "stdout",
                    "title": "Stdout",
                    "type": "`$STRING`",
                    "short": "The stored stdout (`GET /v1/machines/{id}/history/{execId}` only)."
                },
                {
                    "name": "stdoutBytes",
                    "title": "Stdout Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Size of the stored stdout."
                },
                {
                    "name": "streamed",
                    "title": "Streamed",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "short": "The client streamed the output (`Accept: text/event-stream`)."
                },
                {
                    "name": "timedOut",
                    "title": "Timed Out",
                    "type": "`$BOOLEAN`",
                    "req": true
                },
                {
                    "name": "truncated",
                    "title": "Truncated",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "short": "The exec's result had its output cut at 1 MiB per stream (never for a streamed exec)."
                },
                {
                    "name": "userId",
                    "title": "User Id",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The account that ran it.",
                    "format": "int64"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "exec_history_entry",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/history",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "history"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "history"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "page": {
                                    "cursor": "`body.nextCursor`"
                                },
                                "req": "`reqdata`",
                                "res": "`body.commands`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "cursor",
                                        "orig": "cursor",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/history/{execId}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "history"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "history",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "execId": "id",
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "execId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "export": {
            "fields": [
                {
                    "name": "bytes",
                    "title": "Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The archive's size, once ready.",
                    "format": "int64"
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "error",
                    "title": "Error",
                    "type": "`$STRING`"
                },
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$STRING`",
                    "short": "When a ready archive is deleted, 7 days after it was built and never after the workspace's data.",
                    "format": "date-time"
                },
                {
                    "name": "fileName",
                    "title": "File Name",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The archive's download name: `<name>-data-<date>.tar.gz`."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`exp_...`"
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`"
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The sandbox's or snapshot's name when the export was asked for."
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "readyAt",
                    "title": "Ready At",
                    "type": "`$STRING`",
                    "format": "date-time"
                },
                {
                    "name": "requestedBy",
                    "title": "Requested By",
                    "type": "`$INTEGER`",
                    "format": "int64"
                },
                {
                    "name": "savedAt",
                    "title": "Saved At",
                    "type": "`$STRING`",
                    "short": "When the disk was saved: the sandbox's last stop or pause, or the snapshot.",
                    "format": "date-time"
                },
                {
                    "name": "sha256",
                    "title": "Sha256",
                    "type": "`$STRING`",
                    "short": "The archive's SHA-256 (hex), once ready; also its download ETag."
                },
                {
                    "name": "snapshotId",
                    "title": "Snapshot Id",
                    "type": "`$STRING`"
                },
                {
                    "name": "status",
                    "title": "Status",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`ready`: download it."
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "export",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/exports",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "exports"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "exports"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/exports/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "exports"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "exports",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/exports/{id}/download",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "exports"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "download"
                                }
                            ],
                            "parts": [
                                "v1",
                                "exports",
                                "{id}",
                                "download"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "download",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "binary": true,
                                "kind": "raw",
                                "media": "application/gzip"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "field",
                            "via": "machineId"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.snapshot",
                            "kind": "field",
                            "via": "snapshotId"
                        }
                    ]
                ]
            }
        },
        "export_source": {
            "fields": [
                {
                    "name": "dataSizeBytes",
                    "title": "Data Size Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The size of its `/data` disk.",
                    "format": "int64"
                },
                {
                    "name": "export",
                    "title": "Export",
                    "type": "`$OBJECT`",
                    "short": "A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled."
                },
                {
                    "name": "exportable",
                    "title": "Exportable",
                    "type": "`$BOOLEAN`",
                    "short": "True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "kind",
                    "title": "Kind",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "export_source",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/exports",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "exports"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "exports"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.sources`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "feedback_report": {
            "fields": [
                {
                    "name": "area",
                    "title": "Area",
                    "type": "`$STRING`"
                },
                {
                    "name": "client_version",
                    "title": "Client Version",
                    "type": "`$STRING`"
                },
                {
                    "name": "command",
                    "title": "Command",
                    "type": "`$STRING`"
                },
                {
                    "name": "component",
                    "title": "Component",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "detail",
                    "title": "Detail",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "doc_ref",
                    "title": "Doc Ref",
                    "type": "`$STRING`"
                },
                {
                    "name": "error",
                    "title": "Error",
                    "type": "`$STRING`"
                },
                {
                    "name": "expected",
                    "title": "Expected",
                    "type": "`$STRING`"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "os",
                    "title": "Os",
                    "type": "`$STRING`"
                },
                {
                    "name": "sandbox",
                    "title": "Sandbox",
                    "type": "`$STRING`"
                },
                {
                    "name": "severity",
                    "title": "Severity",
                    "type": "`$STRING`"
                },
                {
                    "name": "status",
                    "title": "Status",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "ticket",
                    "title": "Ticket",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "title",
                    "title": "Title",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "type",
                    "title": "Type",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "workaround",
                    "title": "Workaround",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "feedback_report",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/feedback",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "feedback"
                                }
                            ],
                            "parts": [
                                "v1",
                                "feedback"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {},
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "file": {
            "fields": [
                {
                    "name": "binary",
                    "title": "Binary",
                    "type": "`$BOOLEAN`",
                    "short": "The file is not UTF-8 text; content is empty."
                },
                {
                    "name": "content",
                    "title": "Content",
                    "type": "`$STRING`",
                    "short": "A text file's content (UTF-8)."
                },
                {
                    "name": "created",
                    "title": "Created",
                    "type": "`$BOOLEAN`",
                    "op": {
                        "update": {
                            "req": true,
                            "type": "`$BOOLEAN`"
                        }
                    },
                    "short": "The file is new (201); false when it replaced one (200)."
                },
                {
                    "name": "entries",
                    "title": "Entries",
                    "type": "`$ARRAY`",
                    "short": "A directory's entries, directories first, then by name."
                },
                {
                    "name": "modTime",
                    "title": "Mod Time",
                    "type": "`$STRING`",
                    "op": {
                        "list": {
                            "req": true,
                            "type": "`$STRING`"
                        },
                        "load": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "format": "date-time"
                },
                {
                    "name": "mode",
                    "title": "Mode",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "As ls -l, for example drwxr-xr-x."
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "op": {
                        "list": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "path",
                    "title": "Path",
                    "type": "`$STRING`",
                    "op": {
                        "load": {
                            "req": true,
                            "type": "`$STRING`"
                        },
                        "update": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "The path read, with symbolic links resolved."
                },
                {
                    "name": "sha256",
                    "title": "Sha256",
                    "type": "`$STRING`",
                    "op": {
                        "update": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "Hex SHA-256 of the bytes the server received and wrote."
                },
                {
                    "name": "size",
                    "title": "Size",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Bytes; 0 for a directory.",
                    "format": "int64"
                },
                {
                    "name": "target",
                    "title": "Target",
                    "type": "`$STRING`",
                    "short": "A symbolic link's target, as stored."
                },
                {
                    "name": "truncated",
                    "title": "Truncated",
                    "type": "`$BOOLEAN`",
                    "short": "The directory has more entries, or the file more bytes, than returned."
                },
                {
                    "name": "type",
                    "title": "Type",
                    "type": "`$STRING`",
                    "op": {
                        "list": {
                            "req": true,
                            "type": "`$STRING`"
                        },
                        "load": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                }
            ],
            "name": "file",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/files",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "files"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "files"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.entries`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "path",
                                        "orig": "path",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "/",
                                        "field": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/snapshots/{id}/files",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "snapshots"
                                },
                                {
                                    "var": "snapshot_id"
                                },
                                {
                                    "lit": "files"
                                }
                            ],
                            "parts": [
                                "v1",
                                "snapshots",
                                "{snapshot_id}",
                                "files"
                            ],
                            "rename": {
                                "param": {
                                    "id": "snapshot_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.entries`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "snapshot_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "path",
                                        "orig": "path",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "/",
                                        "field": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "snapshot_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/files",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "files"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "files"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "path",
                                        "orig": "path",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "/",
                                        "field": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PUT",
                            "orig": "/v1/machines/{id}/files",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "files"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "files"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "mode",
                                        "orig": "mode",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "field": true
                                    },
                                    {
                                        "name": "parent",
                                        "orig": "parents",
                                        "type": "`$BOOLEAN`",
                                        "kind": "query",
                                        "example": false
                                    },
                                    {
                                        "name": "path",
                                        "orig": "path",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "reqd": true,
                                        "field": true
                                    },
                                    {
                                        "name": "token",
                                        "orig": "token",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id",
                                    "path"
                                ]
                            },
                            "credential": "optional",
                            "body": {
                                "binary": true,
                                "kind": "raw",
                                "media": "application/octet-stream"
                            },
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.snapshot",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "github_job": {
            "fields": [
                {
                    "name": "actor",
                    "title": "Actor",
                    "type": "`$STRING`",
                    "short": "The GitHub login that triggered its run; left out for a job recorded before it was."
                },
                {
                    "name": "branch",
                    "title": "Branch",
                    "type": "`$STRING`",
                    "short": "Its run's head branch; left out for a job recorded before it was."
                },
                {
                    "name": "commit",
                    "title": "Commit",
                    "type": "`$STRING`",
                    "short": "Its run's head commit SHA; left out for a job recorded before it was."
                },
                {
                    "name": "completedAt",
                    "title": "Completed At",
                    "type": "`$STRING`",
                    "format": "date-time"
                },
                {
                    "name": "completionSource",
                    "title": "Completion Source",
                    "type": "`$STRING`",
                    "short": "How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox…"
                },
                {
                    "name": "conclusion",
                    "title": "Conclusion",
                    "type": "`$STRING`",
                    "short": "GitHub's conclusion once completed: success, failure, cancelled..."
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "When GitHub queued it.",
                    "format": "date-time"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The GitHub workflow job ID.",
                    "format": "int64"
                },
                {
                    "name": "job",
                    "title": "Job",
                    "type": "`$STRING`"
                },
                {
                    "name": "labels",
                    "title": "Labels",
                    "type": "`$ARRAY`",
                    "req": true,
                    "short": "The job's runs-on labels."
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "short": "The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box."
                },
                {
                    "name": "ranOn",
                    "title": "Ran On",
                    "type": "`$STRING`",
                    "short": "The runner GitHub ran the job on."
                },
                {
                    "name": "readyAt",
                    "title": "Ready At",
                    "type": "`$STRING`",
                    "short": "When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt).",
                    "format": "date-time"
                },
                {
                    "name": "reason",
                    "title": "Reason",
                    "type": "`$STRING`",
                    "short": "Why the job waits, was refused or failed."
                },
                {
                    "name": "repo",
                    "title": "Repo",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "owner/name"
                },
                {
                    "name": "size",
                    "title": "Size",
                    "type": "`$STRING`",
                    "short": "The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them."
                },
                {
                    "name": "snapshot",
                    "title": "Snapshot",
                    "type": "`$STRING`",
                    "short": "The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g."
                },
                {
                    "name": "startedAt",
                    "title": "Started At",
                    "type": "`$STRING`",
                    "short": "When a runner took it; the wait is from createdAt.",
                    "format": "date-time"
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "wait",
                    "title": "Wait",
                    "type": "`$STRING`",
                    "short": "What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it…"
                },
                {
                    "name": "workflow",
                    "title": "Workflow",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "github_job",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/github/jobs",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "github"
                                },
                                {
                                    "lit": "jobs"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "github",
                                "jobs"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "page": {
                                    "more": "`body.hasMore`"
                                },
                                "req": "`reqdata`",
                                "res": "`body.jobs`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "from",
                                        "orig": "from",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 50
                                    },
                                    {
                                        "name": "offset",
                                        "orig": "offset",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 0
                                    },
                                    {
                                        "name": "state",
                                        "orig": "state",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "all",
                                        "field": true
                                    },
                                    {
                                        "name": "to",
                                        "orig": "to",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/github/jobs/{job}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "github"
                                },
                                {
                                    "lit": "jobs"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "github",
                                "jobs",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "job": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.job`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "job",
                                        "type": "`$INTEGER`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "field",
                            "via": "machineId"
                        }
                    ]
                ],
                "area": "$.main.kit.area.github"
            }
        },
        "github_job_stat": {
            "fields": [
                {
                    "name": "buckets",
                    "title": "Buckets",
                    "type": "`$ARRAY`",
                    "short": "With step: every step from from, oldest first."
                },
                {
                    "name": "bySize",
                    "title": "By Size",
                    "type": "`$ARRAY`",
                    "req": true,
                    "short": "Each size with jobs, small to large."
                },
                {
                    "name": "days",
                    "title": "Days",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "How many days, today included."
                },
                {
                    "name": "jobs",
                    "title": "Jobs",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Jobs queued."
                },
                {
                    "name": "passed",
                    "title": "Passed",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Of those, jobs with conclusion `success`."
                },
                {
                    "name": "perDay",
                    "title": "Per Day",
                    "type": "`$ARRAY`",
                    "req": true,
                    "short": "Every day, oldest first."
                },
                {
                    "name": "ran",
                    "title": "Ran",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Jobs that ran to their end on a CI box, whatever their conclusion."
                },
                {
                    "name": "run",
                    "title": "Run",
                    "type": "`$OBJECT`",
                    "short": "Seconds from a runner taking the job to its end."
                },
                {
                    "name": "step",
                    "title": "Step",
                    "type": "`$INTEGER`",
                    "short": "The step asked for, in seconds."
                },
                {
                    "name": "wait",
                    "title": "Wait",
                    "type": "`$OBJECT`",
                    "short": "Seconds from queued to a runner taking the job."
                }
            ],
            "name": "github_job_stat",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/github/stats",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "github"
                                },
                                {
                                    "lit": "stats"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "github",
                                "stats"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "from",
                                        "orig": "from",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "step",
                                        "orig": "step",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "field": true
                                    },
                                    {
                                        "name": "to",
                                        "orig": "to",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "tz",
                                        "orig": "tz",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "UTC"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ]
                ],
                "area": "$.main.kit.area.github"
            }
        },
        "gpu_queue": {
            "fields": [
                {
                    "name": "cancelling",
                    "title": "Cancelling",
                    "type": "`$BOOLEAN`",
                    "short": "As in `MachineQueue`."
                },
                {
                    "name": "enqueuedAt",
                    "title": "Enqueued At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "gpuType",
                    "title": "Gpu Type",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "gpus",
                    "title": "Gpus",
                    "type": "`$INTEGER`",
                    "req": true
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "kind",
                    "title": "Kind",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "As in `MachineQueue`."
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "machineName",
                    "title": "Machine Name",
                    "type": "`$STRING`",
                    "short": "The sandbox's name; absent once it is deleted."
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "position",
                    "title": "Position",
                    "type": "`$INTEGER`",
                    "short": "As in `MachineQueue`; absent unless queued."
                },
                {
                    "name": "reason",
                    "title": "Reason",
                    "type": "`$STRING`",
                    "short": "Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code."
                },
                {
                    "name": "resolvedAt",
                    "title": "Resolved At",
                    "type": "`$STRING`",
                    "short": "When the entry ended; absent while live.",
                    "format": "date-time"
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends."
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "gpu_queue",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/gpu-queue",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "gpu-queue"
                                }
                            ],
                            "parts": [
                                "v1",
                                "gpu-queue"
                            ],
                            "rename": {},
                            "transform": {
                                "page": {
                                    "cursor": "`body.nextCursor`"
                                },
                                "req": "`reqdata`",
                                "res": "`body.entries`"
                            },
                            "args": {
                                "query": [
                                    {
                                        "name": "cursor",
                                        "orig": "cursor",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "orgId",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "state",
                                        "orig": "state",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "field": true
                                    }
                                ]
                            },
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/gpu-queue/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "gpu-queue"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "gpu-queue",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "field",
                            "via": "machineId"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "field",
                            "via": "orgId"
                        }
                    ]
                ]
            }
        },
        "identity": {
            "fields": [
                {
                    "name": "audience",
                    "title": "Audience",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The tokens' aud claim."
                },
                {
                    "name": "claimMetadata",
                    "title": "Claim Metadata",
                    "type": "`$ARRAY`",
                    "req": true,
                    "op": {
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    },
                    "short": "Sandbox metadata keys copied into the token's md claim."
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "header",
                    "title": "Header",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "update": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "The request header that carries the token (default Instabox-Machine-Identity)."
                },
                {
                    "name": "hosts",
                    "title": "Hosts",
                    "type": "`$ARRAY`",
                    "req": true,
                    "short": "Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "A machine identity's name, unique within an org."
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "version",
                    "title": "Version",
                    "type": "`$INTEGER`",
                    "req": true,
                    "format": "int64"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "identity",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/identities",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "identities"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "identities"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.items`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/orgs/{id}/identities/{name}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "identities"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "identities",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "name": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "name",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PUT",
                            "orig": "/v1/orgs/{id}/identities/{name}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "identities"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "identities",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "name": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "name",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "invite": {
            "fields": [
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "createdBy",
                    "title": "Created By",
                    "type": "`$INTEGER`",
                    "req": true,
                    "format": "int64"
                },
                {
                    "name": "email",
                    "title": "Email",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "Where the invite was emailed, lowercased.",
                    "format": "email"
                },
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "redeemedAt",
                    "title": "Redeemed At",
                    "type": "`$STRING`",
                    "format": "date-time"
                },
                {
                    "name": "redeemedBy",
                    "title": "Redeemed By",
                    "type": "`$INTEGER`",
                    "format": "int64"
                },
                {
                    "name": "revokedAt",
                    "title": "Revoked At",
                    "type": "`$STRING`",
                    "format": "date-time"
                },
                {
                    "name": "role",
                    "title": "Role",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "The role the invitee joins with (default member)."
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "invite",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/invites/{inviteId}/resend",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "invites"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "resend"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "invites",
                                "{id}",
                                "resend"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "inviteId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "inviteId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "resend",
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/invites",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "invites"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "invites"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/invites",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "invites"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "invites"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.invites`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/orgs/{id}/invites/{inviteId}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "invites"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "invites",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "inviteId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "inviteId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "invite_code": {
            "fields": [
                {
                    "name": "code",
                    "title": "Code",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The code to hand out."
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "maxUses",
                    "title": "Max Uses",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "How many people the workspace's codes let in together."
                },
                {
                    "name": "redeemers",
                    "title": "Redeemers",
                    "type": "`$ARRAY`",
                    "req": true,
                    "short": "Who joined with any of the workspace's codes and when, oldest first."
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`used`: nobody else can join with it."
                },
                {
                    "name": "useCount",
                    "title": "Use Count",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "How many people joined with any of the workspace's codes."
                }
            ],
            "name": "invite_code",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/invite-code",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "invite-code"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "invite-code"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/invite-code/regenerate",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "invite-code"
                                },
                                {
                                    "lit": "regenerate"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "invite-code",
                                "regenerate"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "regenerate",
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "mac_queue": {
            "fields": [
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "mac_queue",
            "op": {
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/mac-queue/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "mac-queue"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "mac-queue",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "machine": {
            "fields": [
                {
                    "name": "abuseLock",
                    "title": "Abuse Lock",
                    "type": "`$OBJECT`",
                    "short": "With cooldownReason: what the owner is told about the pause behind the lock."
                },
                {
                    "name": "acceptMinimumLease",
                    "title": "Accept Minimum Lease",
                    "type": "`$BOOLEAN`",
                    "short": "Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does."
                },
                {
                    "name": "appServices",
                    "title": "App Services",
                    "type": "`$ARRAY`",
                    "short": "Optional services to start for the selected app template."
                },
                {
                    "name": "appTemplateId",
                    "title": "App Template Id",
                    "type": "`$STRING`",
                    "short": "A released app template from the Dashboard catalog."
                },
                {
                    "name": "apply",
                    "title": "Apply",
                    "type": "`$STRING`",
                    "short": "`restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation."
                },
                {
                    "name": "archiveAt",
                    "title": "Archive At",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "short": "When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back.",
                    "format": "date-time"
                },
                {
                    "name": "archiveSeconds",
                    "title": "Archive Seconds",
                    "type": "`$INTEGER`",
                    "short": "Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running."
                },
                {
                    "name": "autoSuspendAfterSeconds",
                    "title": "Auto Suspend After Seconds",
                    "type": [
                        "`$ONE`",
                        [
                            "`$INTEGER`",
                            "`$NULL`"
                        ]
                    ],
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$INTEGER`"
                        },
                        "update": {
                            "type": "`$INTEGER`"
                        }
                    },
                    "short": "The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off."
                },
                {
                    "name": "autoSuspendedAt",
                    "title": "Auto Suspended At",
                    "type": "`$STRING`",
                    "short": "When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it.",
                    "format": "date-time"
                },
                {
                    "name": "cancelScheduled",
                    "title": "Cancel Scheduled",
                    "type": "`$BOOLEAN`",
                    "short": "`true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`)."
                },
                {
                    "name": "ciJob",
                    "title": "Ci Job",
                    "type": "`$OBJECT`",
                    "short": "Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it."
                },
                {
                    "name": "cooldownReason",
                    "title": "Cooldown Reason",
                    "type": "`$STRING`",
                    "short": "`admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`)."
                },
                {
                    "name": "cooldownUntil",
                    "title": "Cooldown Until",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "req": true,
                    "short": "All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason).",
                    "format": "date-time"
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "createdByApp",
                    "title": "Created By App",
                    "type": "`$OBJECT`",
                    "short": "The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md)."
                },
                {
                    "name": "deleteAfterSeconds",
                    "title": "Delete After Seconds",
                    "type": "`$INTEGER`",
                    "short": "Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it)."
                },
                {
                    "name": "deleteAt",
                    "title": "Delete At",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "short": "When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`).",
                    "format": "date-time"
                },
                {
                    "name": "desiredState",
                    "title": "Desired State",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "Default: running."
                },
                {
                    "name": "directSecrets",
                    "title": "Direct Secrets",
                    "type": "`$ARRAY`",
                    "short": "Direct (delivery env) Secrets from this org, each as a variable and/or a home file."
                },
                {
                    "name": "earlyAllowanceEnded",
                    "title": "Early Allowance Ended",
                    "type": "`$BOOLEAN`",
                    "short": "Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)…",
                    "readOnly": true
                },
                {
                    "name": "env",
                    "title": "Env",
                    "type": "`$OBJECT`",
                    "short": "Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume."
                },
                {
                    "name": "envNames",
                    "title": "Env Names",
                    "type": "`$ARRAY`",
                    "short": "The names of the sandbox's create-time `env`, sorted."
                },
                {
                    "name": "envSecrets",
                    "title": "Env Secrets",
                    "type": "`$ARRAY`",
                    "short": "Explicit env Secret names from this org; omitted or [] selects none."
                },
                {
                    "name": "error",
                    "title": "Error",
                    "type": "`$ANY`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$ANY`"
                        }
                    }
                },
                {
                    "name": "failFast",
                    "title": "Fail Fast",
                    "type": "`$BOOLEAN`",
                    "short": "When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation…"
                },
                {
                    "name": "forkInherited",
                    "title": "Fork Inherited",
                    "type": "`$BOOLEAN`",
                    "short": "On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`."
                },
                {
                    "name": "forkMade",
                    "title": "Fork Made",
                    "type": "`$STRING`",
                    "short": "On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made."
                },
                {
                    "name": "free",
                    "title": "Free",
                    "type": "`$BOOLEAN`",
                    "short": "A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403).",
                    "readOnly": true
                },
                {
                    "name": "gpu",
                    "title": "Gpu",
                    "type": "`$STRING`",
                    "short": "GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`)."
                },
                {
                    "name": "gpuRuntimeExpiredMinutes",
                    "title": "Gpu Runtime Expired Minutes",
                    "type": "`$INTEGER`",
                    "short": "The runtime limit that ended the GPU sandbox's run.",
                    "readOnly": true
                },
                {
                    "name": "guestUser",
                    "title": "Guest User",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user).",
                    "readOnly": true
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "identities",
                    "title": "Identities",
                    "type": "`$ARRAY`",
                    "short": "Machine identities of this org the sandbox selects (instabox create --identity)."
                },
                {
                    "name": "image",
                    "title": "Image",
                    "type": "`$ANY`",
                    "short": "Deprecated: `snapshot`, under its old name (same value).",
                    "deprecated": true
                },
                {
                    "name": "imageId",
                    "title": "Image Id",
                    "type": "`$STRING`",
                    "short": "Deprecated: `snapshotId` under its old name (both: they must be equal).",
                    "deprecated": true
                },
                {
                    "name": "lastError",
                    "title": "Last Error",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "lastOom",
                    "title": "Last Oom",
                    "type": "`$OBJECT`",
                    "short": "The newest OOM kill (absent until one is seen, or when the kernel log no longer held it)."
                },
                {
                    "name": "lease",
                    "title": "Lease",
                    "type": "`$ANY`",
                    "short": "The Mac lease a macOS sandbox runs under."
                },
                {
                    "name": "machine",
                    "title": "Machine",
                    "type": "`$ANY`",
                    "short": "The sandbox as it is when `GET /v1/operations/{id}` is read."
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "maxRunMinutes",
                    "title": "Max Run Minutes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$INTEGER`"
                        },
                        "update": {
                            "type": "`$INTEGER`"
                        }
                    },
                    "short": "Maximum continuous runtime in minutes."
                },
                {
                    "name": "memMiB",
                    "title": "Mem Mi B",
                    "type": "`$INTEGER`",
                    "short": "Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`."
                },
                {
                    "name": "metadata",
                    "title": "Metadata",
                    "type": "`$OBJECT`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$OBJECT`"
                        },
                        "update": {
                            "type": [
                                "`$ONE`",
                                [
                                    "`$OBJECT`",
                                    "`$NULL`"
                                ]
                            ]
                        }
                    },
                    "short": "String labels."
                },
                {
                    "name": "model",
                    "title": "Model",
                    "type": "`$STRING`",
                    "short": "Ignored: every Mac is the same.",
                    "deprecated": true
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        },
                        "update": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes."
                },
                {
                    "name": "networkPolicy",
                    "title": "Network Policy",
                    "type": "`$OBJECT`",
                    "short": "The sandbox's outbound network policy."
                },
                {
                    "name": "oomKills",
                    "title": "Oom Kills",
                    "type": "`$INTEGER`",
                    "short": "Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit).",
                    "readOnly": true,
                    "format": "int64"
                },
                {
                    "name": "operationId",
                    "title": "Operation Id",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "req": true,
                    "short": "The active operation, if any."
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "The org the sandbox counts against (docs/orgs.md).",
                    "readOnly": true
                },
                {
                    "name": "persistentDiskGiB",
                    "title": "Persistent Disk Gi B",
                    "type": "`$INTEGER`",
                    "short": "Storage (`/data`) size in GiB."
                },
                {
                    "name": "phase",
                    "title": "Phase",
                    "type": "`$STRING`",
                    "short": "Free text progress, e.g."
                },
                {
                    "name": "pool",
                    "title": "Pool",
                    "type": "`$STRING`",
                    "short": "Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), \"default\" included."
                },
                {
                    "name": "queue",
                    "title": "Queue",
                    "type": "`$OBJECT`",
                    "short": "The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one."
                },
                {
                    "name": "readyAt",
                    "title": "Ready At",
                    "type": "`$STRING`",
                    "short": "When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work).",
                    "readOnly": true,
                    "format": "date-time"
                },
                {
                    "name": "revision",
                    "title": "Revision",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Increases with each accepted change.",
                    "format": "int64"
                },
                {
                    "name": "rootDiskGiB",
                    "title": "Root Disk Gi B",
                    "type": "`$INTEGER`",
                    "short": "System files size in GiB."
                },
                {
                    "name": "runStartedAt",
                    "title": "Run Started At",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "req": true,
                    "short": "Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep.",
                    "format": "date-time"
                },
                {
                    "name": "runtime",
                    "title": "Runtime",
                    "type": "`$OBJECT`",
                    "req": true
                },
                {
                    "name": "scheduledAt",
                    "title": "Scheduled At",
                    "type": "`$STRING`",
                    "short": "The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.",
                    "format": "date-time"
                },
                {
                    "name": "secrets",
                    "title": "Secrets",
                    "type": "`$ANY`",
                    "short": "Proxy Secrets from this org."
                },
                {
                    "name": "snapshot",
                    "title": "Snapshot",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "snapshotId",
                    "title": "Snapshot Id",
                    "type": "`$STRING`",
                    "short": "Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot)."
                },
                {
                    "name": "spec",
                    "title": "Spec",
                    "type": "`$OBJECT`",
                    "req": true,
                    "short": "A sandbox's size."
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`succeeded` and `failed` are terminal."
                },
                {
                    "name": "storage",
                    "title": "Storage",
                    "type": "`$OBJECT`",
                    "req": true,
                    "short": "The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume)."
                },
                {
                    "name": "suspendable",
                    "title": "Suspendable",
                    "type": "`$BOOLEAN`",
                    "short": "false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS)."
                },
                {
                    "name": "template",
                    "title": "Template",
                    "type": "`$OBJECT`",
                    "req": true
                },
                {
                    "name": "templateId",
                    "title": "Template Id",
                    "type": "`$STRING`",
                    "short": "The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g."
                },
                {
                    "name": "templateVersion",
                    "title": "Template Version",
                    "type": "`$STRING`",
                    "short": "Default: the version `GET /v1/templates` marks `latest`."
                },
                {
                    "name": "trigger",
                    "title": "Trigger",
                    "type": "`$STRING`",
                    "short": "Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…"
                },
                {
                    "name": "twin",
                    "title": "Twin",
                    "type": "`$ANY`",
                    "short": "On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size)."
                },
                {
                    "name": "type",
                    "title": "Type",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "vault",
                    "title": "Vault",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$BOOLEAN`"
                        },
                        "update": {
                            "type": "`$BOOLEAN`"
                        }
                    },
                    "short": "Whether legacy Vault delivery is enabled."
                },
                {
                    "name": "vcpus",
                    "title": "Vcpus",
                    "type": "`$INTEGER`",
                    "short": "Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`)."
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "machine",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/connections",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "connections"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "connections"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "connections",
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/fork",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "fork"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "fork"
                            ],
                            "rename": {},
                            "transform": {
                                "req": {
                                    "acceptMinimumLease": "`reqdata.accept_minimum_lease`",
                                    "autoSuspendAfterSeconds": "`reqdata.auto_suspend_after_second`",
                                    "deleteAfterSeconds": "`reqdata.delete_after_second`",
                                    "directSecrets": "`reqdata.direct_secret`",
                                    "elsewhere": "`reqdata.elsewhere`",
                                    "envSecrets": "`reqdata.env_secret`",
                                    "maxRunMinutes": "`reqdata.max_run_minute`",
                                    "memMiB": "`reqdata.mem_mi_b`",
                                    "metadata": "`reqdata.metadata`",
                                    "name": "`reqdata.name`",
                                    "networkPolicy": "`reqdata.network_policy`",
                                    "secrets": "`reqdata.secret`",
                                    "vcpus": "`reqdata.vcpus`"
                                },
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "fork",
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/restore",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "restore"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "restore"
                            ],
                            "rename": {},
                            "transform": {
                                "req": {
                                    "acceptMinimumLease": "`reqdata.accept_minimum_lease`",
                                    "desiredState": "`reqdata.desired_state`",
                                    "snapshotId": "`reqdata.snapshot_id`",
                                    "timeoutSeconds": "`reqdata.timeout_second`"
                                },
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "restore",
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/resume",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "resume"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "resume"
                            ],
                            "rename": {},
                            "transform": {
                                "req": {
                                    "vault": "`reqdata.vault`"
                                },
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "resume",
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/start",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "start"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "start"
                            ],
                            "rename": {},
                            "transform": {
                                "req": {
                                    "acceptMinimumLease": "`reqdata.accept_minimum_lease`",
                                    "host": "`reqdata.host`",
                                    "memMiB": "`reqdata.mem_mi_b`",
                                    "queue": "`reqdata.queue`",
                                    "rescue": "`reqdata.rescue`",
                                    "vault": "`reqdata.vault`",
                                    "vcpus": "`reqdata.vcpus`"
                                },
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "start",
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/stop",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "stop"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "stop"
                            ],
                            "rename": {},
                            "transform": {
                                "req": {
                                    "discardMemory": "`reqdata.discard_memory`",
                                    "now": "`reqdata.now`",
                                    "timeoutSeconds": "`reqdata.timeout_second`"
                                },
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "now",
                                        "orig": "now",
                                        "type": "`$BOOLEAN`",
                                        "kind": "query",
                                        "field": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "stop",
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/suspend",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "suspend"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "suspend"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "suspend",
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines"
                            ],
                            "rename": {},
                            "transform": {
                                "req": {
                                    "acceptMinimumLease": "`reqdata.accept_minimum_lease`",
                                    "appServices": "`reqdata.app_service`",
                                    "appTemplateId": "`reqdata.app_template_id`",
                                    "archiveSeconds": "`reqdata.archive_second`",
                                    "autoSuspendAfterSeconds": "`reqdata.auto_suspend_after_second`",
                                    "deleteAfterSeconds": "`reqdata.delete_after_second`",
                                    "desiredState": "`reqdata.desired_state`",
                                    "directSecrets": "`reqdata.direct_secret`",
                                    "env": "`reqdata.env`",
                                    "envSecrets": "`reqdata.env_secret`",
                                    "failFast": "`reqdata.fail_fast`",
                                    "gpu": "`reqdata.gpu`",
                                    "guestUser": "`reqdata.guest_user`",
                                    "identities": "`reqdata.identity`",
                                    "imageId": "`reqdata.image_id`",
                                    "maxRunMinutes": "`reqdata.max_run_minute`",
                                    "memMiB": "`reqdata.mem_mi_b`",
                                    "metadata": "`reqdata.metadata`",
                                    "model": "`reqdata.model`",
                                    "name": "`reqdata.name`",
                                    "networkPolicy": "`reqdata.network_policy`",
                                    "orgId": "`reqdata.org_id`",
                                    "persistentDiskGiB": "`reqdata.persistent_disk_gi_b`",
                                    "pool": "`reqdata.pool`",
                                    "queue": "`reqdata.queue`",
                                    "rootDiskGiB": "`reqdata.root_disk_gi_b`",
                                    "secrets": "`reqdata.secret`",
                                    "snapshotId": "`reqdata.snapshot_id`",
                                    "templateId": "`reqdata.template_id`",
                                    "templateVersion": "`reqdata.template_version`",
                                    "vault": "`reqdata.vault`",
                                    "vcpus": "`reqdata.vcpus`"
                                },
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/access",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "access"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "access"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "access",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/app/open",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "app"
                                },
                                {
                                    "lit": "open"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "app",
                                "open"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "app_open",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required"
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/app/retry",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "app"
                                },
                                {
                                    "lit": "retry"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "app",
                                "retry"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "app_retry",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required"
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/desktop",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "desktop"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "desktop"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "desktop",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/desktop/stream",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "desktop"
                                },
                                {
                                    "lit": "stream"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "desktop",
                                "stream"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "desktop_stream",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/exec",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "exec"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "exec"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "exec",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "alternatives": [
                                    {
                                        "kind": "raw",
                                        "media": "text/event-stream"
                                    }
                                ],
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/port-agent",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "port-agent"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "port-agent"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "port_agent",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required"
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/wake",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "wake"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "wake"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "wake",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines"
                            ],
                            "rename": {},
                            "transform": {
                                "page": {
                                    "cursor": "`body.nextCursor`"
                                },
                                "req": "`reqdata`",
                                "res": "`body.machines`"
                            },
                            "args": {
                                "query": [
                                    {
                                        "name": "cursor",
                                        "orig": "cursor",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "metadata",
                                        "orig": "metadata",
                                        "type": "`$ARRAY`",
                                        "kind": "query",
                                        "field": true
                                    }
                                ]
                            },
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/connection-info",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "connection-info"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "connection-info"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "connection_info",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/disk",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "disk"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "disk"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "disk",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/usage",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "usage"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "usage"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "from",
                                        "orig": "from",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "to",
                                        "orig": "to",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "$action": "usage",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/machines/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    },
                                    {
                                        "name": "x_confirm_delete",
                                        "orig": "X-Confirm-Delete",
                                        "type": "`$STRING`",
                                        "kind": "header"
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "now",
                                        "orig": "now",
                                        "type": "`$BOOLEAN`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/machines/{id}/desktop/stream",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "desktop"
                                },
                                {
                                    "lit": "stream"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "desktop",
                                "stream"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "desktop_stream",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required"
                        },
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/machines/{id}/ssh-tokens",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "ssh-tokens"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}",
                                "ssh-tokens"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "ssh_tokens",
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/v1/machines/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": {
                                    "apply": "`reqdata.apply`",
                                    "autoSuspendAfterSeconds": "`reqdata.auto_suspend_after_second`",
                                    "cancelScheduled": "`reqdata.cancel_scheduled`",
                                    "maxRunMinutes": "`reqdata.max_run_minute`",
                                    "memMiB": "`reqdata.mem_mi_b`",
                                    "metadata": "`reqdata.metadata`",
                                    "name": "`reqdata.name`",
                                    "networkPolicy": "`reqdata.network_policy`",
                                    "persistentDiskGiB": "`reqdata.persistent_disk_gi_b`",
                                    "rootDiskGiB": "`reqdata.root_disk_gi_b`",
                                    "vault": "`reqdata.vault`",
                                    "vcpus": "`reqdata.vcpus`"
                                },
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.app_template",
                            "kind": "field",
                            "via": "appTemplateId"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.operation",
                            "kind": "field",
                            "via": "operationId"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "field",
                            "via": "orgId"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.template",
                            "kind": "field",
                            "via": "templateId"
                        }
                    ]
                ]
            }
        },
        "machine_identity": {
            "fields": [
                {
                    "name": "identities",
                    "title": "Identities",
                    "type": "`$ARRAY`",
                    "req": true
                },
                {
                    "name": "items",
                    "title": "Items",
                    "type": "`$ARRAY`",
                    "req": true
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "none: no selection."
                }
            ],
            "name": "machine_identity",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/identities",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "identities"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "identities"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PUT",
                            "orig": "/v1/machines/{id}/identities",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "identities"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "identities"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "machine_log": {
            "fields": [
                {
                    "name": "console",
                    "title": "Console",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "Console output: the last `tail` lines, or with `after`, the output written since that cursor."
                },
                {
                    "name": "consoleReset",
                    "title": "Console Reset",
                    "type": "`$BOOLEAN`",
                    "short": "`after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing."
                },
                {
                    "name": "consoleTruncated",
                    "title": "Console Truncated",
                    "type": "`$BOOLEAN`",
                    "short": "There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`."
                },
                {
                    "name": "consoleUnavailable",
                    "title": "Console Unavailable",
                    "type": "`$STRING`",
                    "short": "Why there is no console output, e.g."
                },
                {
                    "name": "cursor",
                    "title": "Cursor",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Where `console` ends; pass it as `after` to read only newer output.",
                    "format": "int64"
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "operations",
                    "title": "Operations",
                    "type": "`$ARRAY`",
                    "req": true,
                    "short": "The last 20 operations, oldest first."
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The sandbox's state, as on Machine."
                }
            ],
            "name": "machine_log",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/logs",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "logs"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "logs"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "after",
                                        "orig": "after",
                                        "type": "`$INTEGER`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "tail",
                                        "orig": "tail",
                                        "type": "`$INTEGER`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "machine_metric": {
            "fields": [
                {
                    "name": "cpuCount",
                    "title": "Cpu Count",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "vCPUs."
                },
                {
                    "name": "cpuUsedPct",
                    "title": "Cpu Used Pct",
                    "type": "`$NUMBER`",
                    "req": true,
                    "short": "CPU time used over the sandbox's vCPUs, 0-100."
                },
                {
                    "name": "diskReadBytesPerSec",
                    "title": "Disk Read Bytes Per Sec",
                    "type": "`$NUMBER`",
                    "short": "Storage reads, bytes per second over 90 s."
                },
                {
                    "name": "diskTotal",
                    "title": "Disk Total",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Disk (`/data`) size; the root filesystem is not counted.",
                    "format": "int64"
                },
                {
                    "name": "diskUsed",
                    "title": "Disk Used",
                    "type": "`$INTEGER`",
                    "short": "`/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise.",
                    "format": "int64"
                },
                {
                    "name": "diskWriteBytesPerSec",
                    "title": "Disk Write Bytes Per Sec",
                    "type": "`$NUMBER`",
                    "short": "Storage writes, bytes per second over 90 s."
                },
                {
                    "name": "gpuCount",
                    "title": "Gpu Count",
                    "type": "`$INTEGER`",
                    "short": "GPU sandboxes only: the sandbox's GPUs."
                },
                {
                    "name": "gpuMemTotal",
                    "title": "Gpu Mem Total",
                    "type": "`$INTEGER`",
                    "short": "GPU sandboxes only: its GPU type's memory times gpuCount, bytes.",
                    "format": "int64"
                },
                {
                    "name": "gpuMemUsed",
                    "title": "Gpu Mem Used",
                    "type": "`$INTEGER`",
                    "short": "GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs.",
                    "format": "int64"
                },
                {
                    "name": "gpuUsedPct",
                    "title": "Gpu Used Pct",
                    "type": "`$NUMBER`",
                    "short": "GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100)."
                },
                {
                    "name": "memTotal",
                    "title": "Mem Total",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Memory size.",
                    "format": "int64"
                },
                {
                    "name": "memUsed",
                    "title": "Mem Used",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted.",
                    "format": "int64"
                },
                {
                    "name": "netInBytesPerSec",
                    "title": "Net In Bytes Per Sec",
                    "type": "`$NUMBER`",
                    "short": "Network traffic to the sandbox, bytes per second over 90 s."
                },
                {
                    "name": "netOutBytesPerSec",
                    "title": "Net Out Bytes Per Sec",
                    "type": "`$NUMBER`",
                    "short": "Network traffic from the sandbox (egress), bytes per second over 90 s."
                },
                {
                    "name": "timestamp",
                    "title": "Timestamp",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                }
            ],
            "name": "machine_metric",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/metrics",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "metrics"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "metrics"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.metrics`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "since",
                                        "orig": "since",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "machine_secret": {
            "fields": [
                {
                    "name": "directSecrets",
                    "title": "Direct Secrets",
                    "type": "`$ARRAY`",
                    "req": true,
                    "op": {
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    },
                    "short": "Direct references (names and paths, never values), envSecrets included."
                },
                {
                    "name": "envSecrets",
                    "title": "Env Secrets",
                    "type": "`$ARRAY`",
                    "req": true,
                    "op": {
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    },
                    "short": "Direct references that are exactly the same-name shorthand ({secret X, env X}, no file)."
                },
                {
                    "name": "guest",
                    "title": "Guest",
                    "type": "`$OBJECT`",
                    "short": "Managed environment and public CA installation."
                },
                {
                    "name": "items",
                    "title": "Items",
                    "type": "`$ARRAY`",
                    "req": true,
                    "short": "Effective selected Secrets, including proxy all."
                },
                {
                    "name": "proxy",
                    "title": "Proxy",
                    "type": "`$OBJECT`",
                    "short": "Last node acknowledgement, not continuous health."
                },
                {
                    "name": "secrets",
                    "title": "Secrets",
                    "type": "`$ANY`",
                    "req": true,
                    "op": {
                        "update": {
                            "type": "`$ANY`"
                        }
                    },
                    "short": "Proxy selection only."
                },
                {
                    "name": "usage",
                    "title": "Usage",
                    "type": "`$ARRAY`",
                    "short": "Present when the server records proxied request counts: one entry per selected proxy Secret."
                },
                {
                    "name": "version",
                    "title": "Version",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Version of this sandbox's selection configuration."
                }
            ],
            "name": "machine_secret",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/secrets",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "secrets"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "secrets"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/secrets",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "secrets"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "secrets"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/v1/machines/{id}/secrets",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "secrets"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "secrets"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "machine_vault": {
            "fields": [
                {
                    "name": "applied",
                    "title": "Applied",
                    "type": "`$ANY`",
                    "op": {
                        "load": {
                            "req": true,
                            "type": "`$ANY`"
                        }
                    },
                    "short": "The last write into the machine; null: none yet."
                },
                {
                    "name": "at",
                    "title": "At",
                    "type": "`$STRING`",
                    "op": {
                        "update": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "format": "date-time"
                },
                {
                    "name": "enabled",
                    "title": "Enabled",
                    "type": "`$BOOLEAN`",
                    "op": {
                        "load": {
                            "req": true,
                            "type": "`$BOOLEAN`"
                        }
                    },
                    "short": "The machine takes the Vault."
                },
                {
                    "name": "env",
                    "title": "Env",
                    "type": "`$ARRAY`",
                    "op": {
                        "update": {
                            "req": true,
                            "type": "`$ARRAY`"
                        }
                    },
                    "short": "The variables exported."
                },
                {
                    "name": "error",
                    "title": "Error",
                    "type": "`$STRING`",
                    "short": "Why the write failed, when it did."
                },
                {
                    "name": "files",
                    "title": "Files",
                    "type": "`$ARRAY`",
                    "op": {
                        "update": {
                            "req": true,
                            "type": "`$ARRAY`"
                        }
                    },
                    "short": "The files written (or, when the write failed, those of the last write, kept for the next reconciliation)."
                },
                {
                    "name": "items",
                    "title": "Items",
                    "type": "`$ARRAY`",
                    "op": {
                        "load": {
                            "req": true,
                            "type": "`$ARRAY`"
                        }
                    },
                    "short": "The items that apply with the machine's current metadata (none when enabled is false)."
                },
                {
                    "name": "kept",
                    "title": "Kept",
                    "type": "`$ARRAY`",
                    "short": "Files that no longer apply but were left (changed in the machine since, or not writable)."
                },
                {
                    "name": "removed",
                    "title": "Removed",
                    "type": "`$ARRAY`",
                    "short": "Files of an earlier write removed because they no longer apply."
                }
            ],
            "name": "machine_vault",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/vault",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "vault"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "vault"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/vault",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "vault"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "vault"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "me": {
            "fields": [
                {
                    "name": "activated",
                    "title": "Activated",
                    "type": "`$BOOLEAN`",
                    "short": "This account passed the invite gate (admins always have)."
                },
                {
                    "name": "admin",
                    "title": "Admin",
                    "type": "`$BOOLEAN`",
                    "short": "The user is an admin and may use the admin-only endpoints (`/v1/admin`)."
                },
                {
                    "name": "adminUrl",
                    "title": "Admin Url",
                    "type": "`$STRING`",
                    "short": "Admins only: the origin of the admin console when it has its own (the server's `adminUrl`).",
                    "format": "uri"
                },
                {
                    "name": "allowedSpecs",
                    "title": "Allowed Specs",
                    "type": "`$ARRAY`",
                    "short": "The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's)."
                },
                {
                    "name": "alwaysOnAllowed",
                    "title": "Always On Allowed",
                    "type": "`$BOOLEAN`",
                    "short": "Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session)."
                },
                {
                    "name": "avatarUrl",
                    "title": "Avatar Url",
                    "type": "`$STRING`",
                    "format": "uri"
                },
                {
                    "name": "billingEnabled",
                    "title": "Billing Enabled",
                    "type": "`$BOOLEAN`",
                    "short": "Paid plans can be subscribed: the server has Stripe configured."
                },
                {
                    "name": "csrfToken",
                    "title": "Csrf Token",
                    "type": "`$STRING`",
                    "short": "Browser sessions only."
                },
                {
                    "name": "directSecretRefs",
                    "title": "Direct Secret Refs",
                    "type": "`$BOOLEAN`",
                    "short": "This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`."
                },
                {
                    "name": "disabled",
                    "title": "Disabled",
                    "type": "`$BOOLEAN`",
                    "short": "An administrator disabled the account."
                },
                {
                    "name": "diskResize",
                    "title": "Disk Resize",
                    "type": "`$STRING`",
                    "short": "An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none."
                },
                {
                    "name": "email",
                    "title": "Email",
                    "type": "`$STRING`",
                    "short": "The account's email, which an org invite must be sent to for it to join."
                },
                {
                    "name": "emailInvites",
                    "title": "Email Invites",
                    "type": "`$BOOLEAN`",
                    "short": "This server emails workspace invites (server.json `email`)."
                },
                {
                    "name": "exportOnly",
                    "title": "Export Only",
                    "type": "`$BOOLEAN`",
                    "short": "This session can only export the account's own data (docs/data-export.md, \"Disabled accounts\"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download."
                },
                {
                    "name": "fixedAutoSuspendSeconds",
                    "title": "Fixed Auto Suspend Seconds",
                    "type": "`$INTEGER`",
                    "short": "The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`)."
                },
                {
                    "name": "idleChoicesSeconds",
                    "title": "Idle Choices Seconds",
                    "type": "`$ARRAY`",
                    "short": "The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last."
                },
                {
                    "name": "inviteRequired",
                    "title": "Invite Required",
                    "type": "`$BOOLEAN`",
                    "short": "This server gates new accounts behind an invite code (docs/invites.md)."
                },
                {
                    "name": "liveResize",
                    "title": "Live Resize",
                    "type": "`$STRING`",
                    "short": "The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`."
                },
                {
                    "name": "login",
                    "title": "Login",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "GitHub login at last sign-in (display only)."
                },
                {
                    "name": "macQueue",
                    "title": "Mac Queue",
                    "type": "`$BOOLEAN`",
                    "short": "The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free."
                },
                {
                    "name": "machineMetrics",
                    "title": "Machine Metrics",
                    "type": "`$BOOLEAN`",
                    "short": "Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`."
                },
                {
                    "name": "manualLifecycle",
                    "title": "Manual Lifecycle",
                    "type": "`$BOOLEAN`",
                    "short": "An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off)."
                },
                {
                    "name": "movePersonal",
                    "title": "Move Personal",
                    "type": "`$BOOLEAN`",
                    "short": "This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`."
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`"
                },
                {
                    "name": "networkPolicy",
                    "title": "Network Policy",
                    "type": "`$BOOLEAN`",
                    "short": "The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature."
                },
                {
                    "name": "oauthPublishing",
                    "title": "Oauth Publishing",
                    "type": "`$BOOLEAN`",
                    "short": "This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace."
                },
                {
                    "name": "org",
                    "title": "Org",
                    "type": "`$ANY`",
                    "short": "The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace."
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "short": "Set for a workspace API key: its workspace."
                },
                {
                    "name": "paidActivation",
                    "title": "Paid Activation",
                    "type": "`$BOOLEAN`",
                    "short": "An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md)."
                },
                {
                    "name": "plans",
                    "title": "Plans",
                    "type": "`$ARRAY`",
                    "short": "The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers."
                },
                {
                    "name": "resizeRestart",
                    "title": "Resize Restart",
                    "type": "`$BOOLEAN`",
                    "short": "This server takes `PATCH /v1/machines/{id}` `apply: \"restart\"` (one stop, resize, start operation)."
                },
                {
                    "name": "termsVersion",
                    "title": "Terms Version",
                    "type": "`$STRING`",
                    "short": "The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`)."
                },
                {
                    "name": "userId",
                    "title": "User Id",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Instabox user ID.",
                    "format": "int64"
                },
                {
                    "name": "waitlist",
                    "title": "Waitlist",
                    "type": "`$OBJECT`",
                    "short": "The account's place in the line invite codes go out from and its referral link (docs/invites.md, \"Referrals\")."
                },
                {
                    "name": "webhooksEnabled",
                    "title": "Webhooks Enabled",
                    "type": "`$BOOLEAN`",
                    "short": "This server offers org webhooks (docs/webhooks.md)."
                },
                {
                    "name": "workspaces",
                    "title": "Workspaces",
                    "type": "`$ARRAY`",
                    "short": "Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`)."
                }
            ],
            "name": "me",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/me",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "me"
                                }
                            ],
                            "parts": [
                                "v1",
                                "me"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {},
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "field",
                            "via": "orgId"
                        }
                    ]
                ]
            }
        },
        "member": {
            "fields": [
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "When they joined.",
                    "format": "date-time"
                },
                {
                    "name": "email",
                    "title": "Email",
                    "type": "`$STRING`",
                    "short": "Verified email, when available.",
                    "format": "email"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`"
                },
                {
                    "name": "login",
                    "title": "Login",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "role",
                    "title": "Role",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "userId",
                    "title": "User Id",
                    "type": "`$INTEGER`",
                    "req": true,
                    "format": "int64"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "member",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/members",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "members"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "members"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.members`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/orgs/{id}/members/{userId}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "members"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "members",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "userId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "userId",
                                        "type": "`$INTEGER`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/v1/orgs/{id}/members/{userId}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "members"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "members",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "userId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "userId",
                                        "type": "`$INTEGER`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "oom_claim": {
            "fields": [
                {
                    "name": "anonRssBytes",
                    "title": "Anon Rss Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The anonymous part of rssBytes.",
                    "format": "int64"
                },
                {
                    "name": "at",
                    "title": "At",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "When it was killed (to about a second).",
                    "format": "date-time"
                },
                {
                    "name": "bootId",
                    "title": "Boot Id",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart."
                },
                {
                    "name": "cgroup",
                    "title": "Cgroup",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "short": "A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory."
                },
                {
                    "name": "pid",
                    "title": "Pid",
                    "type": "`$INTEGER`",
                    "req": true
                },
                {
                    "name": "process",
                    "title": "Process",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes."
                },
                {
                    "name": "rssBytes",
                    "title": "Rss Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Its resident memory when it was killed (anonymous, file and shared).",
                    "format": "int64"
                },
                {
                    "name": "uid",
                    "title": "Uid",
                    "type": "`$INTEGER`",
                    "short": "The killed process's user ID, when the kernel logged it."
                }
            ],
            "name": "oom_claim",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/oom/claim",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "oom"
                                },
                                {
                                    "lit": "claim"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "oom",
                                "claim"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": {
                                    "bootId": "`reqdata.boot_id`",
                                    "cgroup": "`reqdata.cgroup`"
                                },
                                "res": "`body.oomKill`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ],
                "area": "$.main.kit.area.oom"
            }
        },
        "operation": {
            "fields": [
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "error",
                    "title": "Error",
                    "type": "`$ANY`",
                    "req": true
                },
                {
                    "name": "forkInherited",
                    "title": "Fork Inherited",
                    "type": "`$BOOLEAN`",
                    "short": "On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`."
                },
                {
                    "name": "forkMade",
                    "title": "Fork Made",
                    "type": "`$STRING`",
                    "short": "On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "machine",
                    "title": "Machine",
                    "type": "`$ANY`",
                    "short": "The sandbox as it is when `GET /v1/operations/{id}` is read."
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "phase",
                    "title": "Phase",
                    "type": "`$STRING`",
                    "short": "Free text progress, e.g."
                },
                {
                    "name": "scheduledAt",
                    "title": "Scheduled At",
                    "type": "`$STRING`",
                    "short": "The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.",
                    "format": "date-time"
                },
                {
                    "name": "state",
                    "title": "State",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`succeeded` and `failed` are terminal."
                },
                {
                    "name": "trigger",
                    "title": "Trigger",
                    "type": "`$STRING`",
                    "short": "Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…"
                },
                {
                    "name": "twin",
                    "title": "Twin",
                    "type": "`$ANY`",
                    "short": "On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size)."
                },
                {
                    "name": "type",
                    "title": "Type",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "operation",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/operations/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "operations"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "operations",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "wait",
                                        "orig": "wait",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "25s"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "field",
                            "via": "machineId"
                        }
                    ]
                ]
            }
        },
        "org": {
            "fields": [
                {
                    "name": "allowedSpecs",
                    "title": "Allowed Specs",
                    "type": "`$ARRAY`",
                    "short": "The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org)."
                },
                {
                    "name": "billing",
                    "title": "Billing",
                    "type": "`$OBJECT`",
                    "short": "The org's Stripe subscription (docs/pricing.md); absent when it never had one."
                },
                {
                    "name": "cardMissingAt",
                    "title": "Card Missing At",
                    "type": "`$STRING`",
                    "short": "Set while a workspace has no card on file.",
                    "format": "date-time"
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "disabledAt",
                    "title": "Disabled At",
                    "type": "`$STRING`",
                    "short": "Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out).",
                    "format": "date-time"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "kind",
                    "title": "Kind",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites."
                },
                {
                    "name": "limits",
                    "title": "Limits",
                    "type": "`$OBJECT`"
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "personal",
                    "title": "Personal",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "short": "`kind` is `personal`."
                },
                {
                    "name": "purgeAt",
                    "title": "Purge At",
                    "type": "`$STRING`",
                    "short": "Set on a disabled workspace: when its sandboxes and snapshots are deleted.",
                    "format": "date-time"
                },
                {
                    "name": "role",
                    "title": "Role",
                    "type": "`$STRING`",
                    "short": "Your role in the org."
                },
                {
                    "name": "tier",
                    "title": "Tier",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "usage",
                    "title": "Usage",
                    "type": "`$OBJECT`",
                    "short": "The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a…"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "org",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.orgs`"
                            },
                            "args": {},
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "period",
                                        "orig": "period",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/v1/orgs/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "port": {
            "fields": [
                {
                    "name": "access",
                    "title": "Access",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "`public`: anyone with the URL."
                },
                {
                    "name": "address",
                    "title": "Address",
                    "type": "`$STRING`",
                    "short": "`tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI."
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$NULL`",
                    "short": "Always null (public ports do not expire); kept for older in-guest instabox-port agents.",
                    "deprecated": true
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The publication's ID; a new one after an unpublish, an access change or a token rotation."
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "Omitted: the current name, or \"Port N\" for a new port."
                },
                {
                    "name": "port",
                    "title": "Port",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved."
                },
                {
                    "name": "protocol",
                    "title": "Protocol",
                    "type": "`$STRING`",
                    "short": "`http`: an HTTPS URL."
                },
                {
                    "name": "rotateToken",
                    "title": "Rotate Token",
                    "type": "`$BOOLEAN`",
                    "short": "With a private port: a new token, returned in the response; connections that used the old one close."
                },
                {
                    "name": "token",
                    "title": "Token",
                    "type": "`$STRING`",
                    "short": "A private port's token (`ibp_...`), only in the publish response that created or rotated it."
                },
                {
                    "name": "tokenUrl",
                    "title": "Token Url",
                    "type": "`$STRING`",
                    "short": "`url` with `?_token=<token>`: the link to share.",
                    "format": "uri"
                },
                {
                    "name": "url",
                    "title": "Url",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`.",
                    "format": "uri"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "port",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/ports",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "ports"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "ports"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/ports",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "ports"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "ports"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.ports`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/ports",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "ports"
                                }
                            ],
                            "parts": [
                                "v1",
                                "ports"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.ports`"
                            },
                            "args": {},
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/machines/{id}/ports/{port}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "ports"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "ports",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id",
                                    "port": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "port",
                                        "type": "`$INTEGER`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "machine_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "process": {
            "fields": [
                {
                    "name": "command",
                    "title": "Command",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The full command line."
                },
                {
                    "name": "cpuPercent",
                    "title": "Cpu Percent",
                    "type": "`$NUMBER`",
                    "req": true
                },
                {
                    "name": "elapsedSeconds",
                    "title": "Elapsed Seconds",
                    "type": "`$INTEGER`",
                    "req": true,
                    "format": "int64"
                },
                {
                    "name": "memPercent",
                    "title": "Mem Percent",
                    "type": "`$NUMBER`",
                    "req": true
                },
                {
                    "name": "pid",
                    "title": "Pid",
                    "type": "`$INTEGER`",
                    "req": true
                },
                {
                    "name": "ppid",
                    "title": "Ppid",
                    "type": "`$INTEGER`",
                    "req": true
                },
                {
                    "name": "user",
                    "title": "User",
                    "type": "`$STRING`",
                    "req": true
                }
            ],
            "name": "process",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/processes",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "processes"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "processes"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.processes`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ],
                                "query": [
                                    {
                                        "name": "all",
                                        "orig": "all",
                                        "type": "`$BOOLEAN`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "secret": {
            "fields": [
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "delivery",
                    "title": "Delivery",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443)."
                },
                {
                    "name": "hosts",
                    "title": "Hosts",
                    "type": "`$ARRAY`",
                    "req": true,
                    "op": {
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    },
                    "short": "Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "Stable identity retained by replacements; deletion and recreation makes a new ID."
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "A unique environment variable name within an org."
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "size",
                    "title": "Size",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Raw value size in bytes."
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "value",
                    "title": "Value",
                    "type": "`$STRING`",
                    "op": {
                        "update": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "UTF-8 text without NUL, at most 65536 bytes.",
                    "writeOnly": true
                },
                {
                    "name": "version",
                    "title": "Version",
                    "type": "`$INTEGER`",
                    "req": true
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "secret",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/secrets",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "secrets"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "secrets"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.items`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/orgs/{id}/secrets/{name}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "secrets"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "secrets",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "name": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "name",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PUT",
                            "orig": "/v1/orgs/{id}/secrets/{name}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "secrets"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "secrets",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "name": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "name",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "secret_import": {
            "fields": [
                {
                    "name": "delivery",
                    "title": "Delivery",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443)."
                },
                {
                    "name": "hosts",
                    "title": "Hosts",
                    "type": "`$ARRAY`",
                    "short": "Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination."
                },
                {
                    "name": "items",
                    "title": "Items",
                    "type": "`$ARRAY`",
                    "req": true
                },
                {
                    "name": "values",
                    "title": "Values",
                    "type": "`$OBJECT`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$OBJECT`"
                        }
                    },
                    "short": "Names and values to replace atomically; omitted names stay unchanged."
                }
            ],
            "name": "secret_import",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/secrets/import",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "secrets"
                                },
                                {
                                    "lit": "import"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "secrets",
                                "import"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        },
                        {
                            "entity": "$.main.kit.entity.secret",
                            "kind": "segment"
                        }
                    ]
                ]
            }
        },
        "snapshot": {
            "fields": [
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "dataSizeBytes",
                    "title": "Data Size Bytes",
                    "type": "`$INTEGER`",
                    "short": "The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots.",
                    "format": "int64"
                },
                {
                    "name": "defaultSpec",
                    "title": "Default Spec",
                    "type": "`$ANY`",
                    "short": "The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the…"
                },
                {
                    "name": "description",
                    "title": "Description",
                    "type": "`$STRING`"
                },
                {
                    "name": "error",
                    "title": "Error",
                    "type": "`$STRING`",
                    "short": "Why a `failed` snapshot failed."
                },
                {
                    "name": "exclusiveBytes",
                    "title": "Exclusive Bytes",
                    "type": "`$INTEGER`",
                    "short": "No longer computed; servers leave it out.",
                    "deprecated": true,
                    "format": "int64"
                },
                {
                    "name": "forFork",
                    "title": "For Fork",
                    "type": "`$BOOLEAN`",
                    "short": "Saved to fork its source (`instabox fork`, when the native fork cannot run)."
                },
                {
                    "name": "guestUser",
                    "title": "Guest User",
                    "type": "`$STRING`",
                    "short": "The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`sn_...` (`im_...` for older snapshots)."
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "Unique among the org's live snapshots."
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "The org the snapshot belongs to (its source sandbox's)."
                },
                {
                    "name": "publishedAt",
                    "title": "Published At",
                    "type": "`$STRING`",
                    "short": "When the visibility became community or official.",
                    "format": "date-time"
                },
                {
                    "name": "publisherLogin",
                    "title": "Publisher Login",
                    "type": "`$STRING`",
                    "short": "Who shared or published it."
                },
                {
                    "name": "rootOnly",
                    "title": "Root Only",
                    "type": "`$BOOLEAN`",
                    "short": "Save the system files only, not the storage (`/data`)."
                },
                {
                    "name": "rootSizeBytes",
                    "title": "Root Size Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed.",
                    "format": "int64"
                },
                {
                    "name": "sizeLocked",
                    "title": "Size Locked",
                    "type": "`$BOOLEAN`",
                    "short": "True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`)."
                },
                {
                    "name": "sourceMachineId",
                    "title": "Source Machine Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "sourceSnapshotSeq",
                    "title": "Source Snapshot Seq",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped.",
                    "format": "int64"
                },
                {
                    "name": "status",
                    "title": "Status",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "`ready` can be used."
                },
                {
                    "name": "template",
                    "title": "Template",
                    "type": "`$OBJECT`",
                    "req": true
                },
                {
                    "name": "visibility",
                    "title": "Visibility",
                    "type": "`$STRING`",
                    "short": "Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates)."
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "snapshot",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/snapshots",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "snapshots"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "snapshots"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "idempotency_key",
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/snapshots",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "snapshots"
                                }
                            ],
                            "parts": [
                                "v1",
                                "snapshots"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.snapshots`"
                            },
                            "args": {},
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/snapshots/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "snapshots"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "snapshots",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/snapshots/{id}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "snapshots"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "snapshots",
                                "{id}"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "header": [
                                    {
                                        "name": "idempotency_key",
                                        "orig": "Idempotency-Key",
                                        "type": "`$STRING`",
                                        "kind": "header",
                                        "reqd": true
                                    },
                                    {
                                        "name": "x_confirm_delete",
                                        "orig": "X-Confirm-Delete",
                                        "type": "`$STRING`",
                                        "kind": "header"
                                    }
                                ],
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "idempotency_key"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ],
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "field",
                            "via": "orgId"
                        }
                    ]
                ]
            }
        },
        "ssh_token": {
            "fields": [
                {
                    "name": "background",
                    "title": "Background",
                    "type": "`$BOOLEAN`",
                    "short": "True for a background token."
                },
                {
                    "name": "backgroundActive",
                    "title": "Background Active",
                    "type": "`$BOOLEAN`",
                    "short": "True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake."
                },
                {
                    "name": "command",
                    "title": "Command",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "`ssh -p <port> <token>@<host>` (without `-p` on port 22)."
                },
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "op": {
                        "list": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "format": "date-time"
                },
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$STRING`",
                    "short": "Absent: the token does not expire (`noExpiry`).",
                    "format": "date-time"
                },
                {
                    "name": "host",
                    "title": "Host",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured)."
                },
                {
                    "name": "hostKeyFingerprint",
                    "title": "Host Key Fingerprint",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "Connection ID (`cn_…`) of the token's grant."
                },
                {
                    "name": "machineId",
                    "title": "Machine Id",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "moshCommand",
                    "title": "Mosh Command",
                    "type": "`$STRING`",
                    "short": "The same login with mosh: `mosh --ssh=\"ssh -p <port>\" <token>@<host>` (`mosh <token>@<host>` on port 22)."
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        }
                    },
                    "short": "Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes."
                },
                {
                    "name": "noExpiry",
                    "title": "No Expiry",
                    "type": "`$BOOLEAN`",
                    "short": "A token that works until it is revoked: the reply has no `expiresAt`."
                },
                {
                    "name": "port",
                    "title": "Port",
                    "type": "`$INTEGER`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$INTEGER`"
                        }
                    }
                },
                {
                    "name": "revokedAt",
                    "title": "Revoked At",
                    "type": "`$STRING`",
                    "format": "date-time"
                },
                {
                    "name": "token",
                    "title": "Token",
                    "type": "`$STRING`",
                    "op": {
                        "create": {
                            "req": true,
                            "type": "`$STRING`"
                        }
                    },
                    "short": "`ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name."
                },
                {
                    "name": "ttlSeconds",
                    "title": "Ttl Seconds",
                    "type": "`$INTEGER`",
                    "short": "Default 604800 (7 days), max 2592000 (30 days)."
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "ssh_token",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/ssh-tokens",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "ssh-tokens"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "ssh-tokens"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/machines/{id}/ssh-tokens",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "ssh-tokens"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "ssh-tokens"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.tokens`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/machines/{id}/ssh-tokens/{tokenID}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "ssh-tokens"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "ssh-tokens",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id",
                                    "tokenID": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "tokenID",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "machine_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        }
                    ]
                ]
            }
        },
        "template": {
            "fields": [
                {
                    "name": "arch",
                    "title": "Arch",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "capabilities",
                    "title": "Capabilities",
                    "type": "`$ARRAY`",
                    "short": "`identity-reset`: its sandboxes can be snapshotted."
                },
                {
                    "name": "creatable",
                    "title": "Creatable",
                    "type": "`$BOOLEAN`",
                    "short": "Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`."
                },
                {
                    "name": "default",
                    "title": "Default",
                    "type": "`$BOOLEAN`",
                    "short": "This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser)."
                },
                {
                    "name": "defaultSpec",
                    "title": "Default Spec",
                    "type": "`$OBJECT`",
                    "req": true,
                    "short": "A sandbox's size."
                },
                {
                    "name": "description",
                    "title": "Description",
                    "type": "`$STRING`"
                },
                {
                    "name": "digest",
                    "title": "Digest",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "sha256:<rootfs sha>"
                },
                {
                    "name": "gpu",
                    "title": "Gpu",
                    "type": "`$BOOLEAN`",
                    "short": "A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template."
                },
                {
                    "name": "gpuMode",
                    "title": "Gpu Mode",
                    "type": "`$STRING`",
                    "short": "On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal)."
                },
                {
                    "name": "gpuTypes",
                    "title": "Gpu Types",
                    "type": "`$ARRAY`",
                    "short": "On a GPU template, the GPU types a create from it may ask for."
                },
                {
                    "name": "hidden",
                    "title": "Hidden",
                    "type": "`$BOOLEAN`",
                    "short": "This template is no longer offered for new sandboxes: a create naming it is refused."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "kernel",
                    "title": "Kernel",
                    "type": "`$STRING`",
                    "short": "The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it."
                },
                {
                    "name": "latest",
                    "title": "Latest",
                    "type": "`$BOOLEAN`",
                    "short": "This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id."
                },
                {
                    "name": "minimumLease",
                    "title": "Minimum Lease",
                    "type": "`$ANY`",
                    "short": "On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest)."
                },
                {
                    "name": "os",
                    "title": "Os",
                    "type": "`$STRING`",
                    "short": "The template's guest OS."
                },
                {
                    "name": "ownSize",
                    "title": "Own Size",
                    "type": "`$BOOLEAN`",
                    "short": "This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes."
                },
                {
                    "name": "pool",
                    "title": "Pool",
                    "type": "`$STRING`",
                    "short": "Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit."
                },
                {
                    "name": "preboot",
                    "title": "Preboot",
                    "type": "`$BOOLEAN`",
                    "short": "New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`)."
                },
                {
                    "name": "prebootSpecs",
                    "title": "Preboot Specs",
                    "type": "`$ARRAY`",
                    "short": "The sizes `preboot` applies to."
                },
                {
                    "name": "restricted",
                    "title": "Restricted",
                    "type": "`$BOOLEAN`",
                    "short": "An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template)."
                },
                {
                    "name": "runtime",
                    "title": "Runtime",
                    "type": "`$OBJECT`",
                    "short": "Software baked into the template, e.g."
                },
                {
                    "name": "sizes",
                    "title": "Sizes",
                    "type": "`$ARRAY`",
                    "short": "A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s)."
                },
                {
                    "name": "staged",
                    "title": "Staged",
                    "type": "`$BOOLEAN`",
                    "short": "A new version on its way to the hosts: a create may name it with `templateVersion`."
                },
                {
                    "name": "version",
                    "title": "Version",
                    "type": "`$STRING`",
                    "req": true
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "template",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/templates",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "templates"
                                }
                            ],
                            "parts": [
                                "v1",
                                "templates"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.templates`"
                            },
                            "args": {
                                "query": [
                                    {
                                        "name": "org_id",
                                        "orig": "orgId",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "upload_url": {
            "fields": [
                {
                    "name": "expiresAt",
                    "title": "Expires At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "expiresInSeconds",
                    "title": "Expires In Seconds",
                    "type": "`$INTEGER`",
                    "short": "Lifetime; default 900."
                },
                {
                    "name": "maxBytes",
                    "title": "Max Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "The largest body the URL takes (5 GiB).",
                    "format": "int64"
                },
                {
                    "name": "method",
                    "title": "Method",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "mode",
                    "title": "Mode",
                    "type": "`$STRING`",
                    "short": "Octal permissions, for example 0755 (default an existing file's, else 0644)."
                },
                {
                    "name": "parents",
                    "title": "Parents",
                    "type": "`$BOOLEAN`",
                    "short": "Create missing parent directories."
                },
                {
                    "name": "path",
                    "title": "Path",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "Absolute path of the file to write."
                },
                {
                    "name": "url",
                    "title": "Url",
                    "type": "`$STRING`",
                    "req": true,
                    "short": "PUT the file's raw bytes here; it carries its own credential."
                }
            ],
            "name": "upload_url",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/machines/{id}/files/upload-url",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "machines"
                                },
                                {
                                    "var": "machine_id"
                                },
                                {
                                    "lit": "files"
                                },
                                {
                                    "lit": "upload-url"
                                }
                            ],
                            "parts": [
                                "v1",
                                "machines",
                                "{machine_id}",
                                "files",
                                "upload-url"
                            ],
                            "rename": {
                                "param": {
                                    "id": "machine_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "machine_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "machine_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.machine",
                            "kind": "param"
                        },
                        {
                            "entity": "$.main.kit.entity.file",
                            "kind": "segment"
                        }
                    ]
                ]
            }
        },
        "usage": {
            "fields": [
                {
                    "name": "allocatedDiskGiB",
                    "title": "Allocated Disk Gi B",
                    "type": "`$INTEGER`",
                    "short": "The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on."
                },
                {
                    "name": "computedAt",
                    "title": "Computed At",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "req": true,
                    "short": "When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed.",
                    "format": "date-time"
                },
                {
                    "name": "cost",
                    "title": "Cost",
                    "type": "`$ANY`",
                    "short": "This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit…"
                },
                {
                    "name": "exclusiveBytes",
                    "title": "Exclusive Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "No longer computed: always 0.",
                    "deprecated": true,
                    "format": "int64"
                },
                {
                    "name": "images",
                    "title": "Images",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Deprecated: `snapshots` (same value).",
                    "deprecated": true
                },
                {
                    "name": "limits",
                    "title": "Limits",
                    "type": "`$OBJECT`",
                    "req": true,
                    "short": "Your limits."
                },
                {
                    "name": "logicalBytes",
                    "title": "Logical Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated).",
                    "format": "int64"
                },
                {
                    "name": "machines",
                    "title": "Machines",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Your sandboxes, in any state."
                },
                {
                    "name": "org",
                    "title": "Org",
                    "type": "`$ANY`",
                    "short": "The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`."
                },
                {
                    "name": "snapshots",
                    "title": "Snapshots",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Your snapshots."
                },
                {
                    "name": "storage",
                    "title": "Storage",
                    "type": "`$ANY`",
                    "short": "storedBytes by sandbox, from the same measurement (no longer updated)."
                },
                {
                    "name": "storedBytes",
                    "title": "Stored Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`.",
                    "format": "int64"
                }
            ],
            "name": "usage",
            "op": {
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/usage",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "usage"
                                }
                            ],
                            "parts": [
                                "v1",
                                "usage"
                            ],
                            "rename": {},
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "query": [
                                    {
                                        "name": "org",
                                        "orig": "org",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "field": true
                                    }
                                ]
                            },
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": []
            }
        },
        "usage_machine": {
            "fields": [
                {
                    "name": "computeUSD",
                    "title": "Compute Usd",
                    "type": "`$NUMBER`",
                    "req": true,
                    "short": "vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox."
                },
                {
                    "name": "deletedAt",
                    "title": "Deleted At",
                    "type": "`$STRING`",
                    "short": "When the sandbox was deleted; absent for a live one.",
                    "format": "date-time"
                },
                {
                    "name": "diskGiBSeconds",
                    "title": "Disk Gi B Seconds",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Disk (`/data`) size times the seconds the sandbox existed at that size in the window.",
                    "format": "int64"
                },
                {
                    "name": "diskUSD",
                    "title": "Disk Usd",
                    "type": "`$NUMBER`",
                    "req": true,
                    "short": "That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan."
                },
                {
                    "name": "egressBytes",
                    "title": "Egress Bytes",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`.",
                    "format": "int64"
                },
                {
                    "name": "egressUSD",
                    "title": "Egress Usd",
                    "type": "`$NUMBER`",
                    "req": true,
                    "short": "Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox."
                },
                {
                    "name": "free",
                    "title": "Free",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "short": "A free sandbox; its compute, disk and egress are not billed."
                },
                {
                    "name": "gpuSeconds",
                    "title": "Gpu Seconds",
                    "type": "`$INTEGER`",
                    "short": "GPUs times running seconds in the window; absent without GPUs.",
                    "format": "int64"
                },
                {
                    "name": "gpuType",
                    "title": "Gpu Type",
                    "type": "`$STRING`",
                    "short": "Their GPU type; absent without one."
                },
                {
                    "name": "gpuUSD",
                    "title": "Gpu Usd",
                    "type": "`$NUMBER`",
                    "short": "Its GPU time at the type's price per GPU-hour; absent without GPUs."
                },
                {
                    "name": "gpus",
                    "title": "Gpus",
                    "type": "`$INTEGER`",
                    "short": "The sandbox's GPUs; absent without one."
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "memGiBSeconds",
                    "title": "Mem Gi B Seconds",
                    "type": "`$NUMBER`",
                    "req": true,
                    "short": "Memory GiB times running seconds."
                },
                {
                    "name": "metadata",
                    "title": "Metadata",
                    "type": "`$OBJECT`",
                    "req": true,
                    "short": "The sandbox's metadata; `{}` without any."
                },
                {
                    "name": "name",
                    "title": "Name",
                    "type": [
                        "`$ONE`",
                        [
                            "`$STRING`",
                            "`$NULL`"
                        ]
                    ],
                    "req": true,
                    "short": "The sandbox's name; null for a sandbox since moved to another workspace."
                },
                {
                    "name": "runningSeconds",
                    "title": "Running Seconds",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "Seconds the sandbox was running in the window.",
                    "format": "int64"
                },
                {
                    "name": "vcpuSeconds",
                    "title": "Vcpu Seconds",
                    "type": "`$INTEGER`",
                    "req": true,
                    "short": "vCPUs times running seconds.",
                    "format": "int64"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "usage_machine",
            "op": {
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/usage/machines",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "usage"
                                },
                                {
                                    "lit": "machines"
                                }
                            ],
                            "parts": [
                                "v1",
                                "usage",
                                "machines"
                            ],
                            "rename": {},
                            "transform": {
                                "page": {
                                    "total": "`body.total`"
                                },
                                "req": "`reqdata`",
                                "res": "`body.machines`"
                            },
                            "args": {
                                "query": [
                                    {
                                        "name": "from",
                                        "orig": "from",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "limit",
                                        "orig": "limit",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 20
                                    },
                                    {
                                        "name": "metadata",
                                        "orig": "metadata",
                                        "type": "`$ARRAY`",
                                        "kind": "query",
                                        "field": true
                                    },
                                    {
                                        "name": "offset",
                                        "orig": "offset",
                                        "type": "`$INTEGER`",
                                        "kind": "query",
                                        "example": 0
                                    },
                                    {
                                        "name": "order",
                                        "orig": "order",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "desc"
                                    },
                                    {
                                        "name": "org",
                                        "orig": "org",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "q",
                                        "orig": "q",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    },
                                    {
                                        "name": "sort",
                                        "orig": "sort",
                                        "type": "`$STRING`",
                                        "kind": "query",
                                        "example": "computeUSD"
                                    },
                                    {
                                        "name": "to",
                                        "orig": "to",
                                        "type": "`$STRING`",
                                        "kind": "query"
                                    }
                                ]
                            },
                            "select": {},
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.usage",
                            "kind": "segment"
                        }
                    ]
                ]
            }
        },
        "webhook": {
            "fields": [
                {
                    "name": "createdAt",
                    "title": "Created At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "description",
                    "title": "Description",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$STRING`"
                        },
                        "update": {
                            "type": "`$STRING`"
                        }
                    }
                },
                {
                    "name": "disabledReason",
                    "title": "Disabled Reason",
                    "type": "`$STRING`",
                    "short": "Why the server disabled it: every attempt failed for 5 days."
                },
                {
                    "name": "enabled",
                    "title": "Enabled",
                    "type": "`$BOOLEAN`",
                    "req": true,
                    "op": {
                        "create": {
                            "type": "`$BOOLEAN`"
                        },
                        "update": {
                            "type": "`$BOOLEAN`"
                        }
                    }
                },
                {
                    "name": "events",
                    "title": "Events",
                    "type": "`$ARRAY`",
                    "req": true,
                    "op": {
                        "update": {
                            "type": "`$ARRAY`"
                        }
                    }
                },
                {
                    "name": "failingSince",
                    "title": "Failing Since",
                    "type": "`$STRING`",
                    "short": "The first failed attempt since the last success.",
                    "format": "date-time"
                },
                {
                    "name": "id",
                    "title": "Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "orgId",
                    "title": "Org Id",
                    "type": "`$STRING`",
                    "req": true
                },
                {
                    "name": "secret",
                    "title": "Secret",
                    "type": "`$STRING`",
                    "short": "The signing secret (`whsec_` + base64 key), only in the responses of create and rotate."
                },
                {
                    "name": "updatedAt",
                    "title": "Updated At",
                    "type": "`$STRING`",
                    "req": true,
                    "format": "date-time"
                },
                {
                    "name": "url",
                    "title": "Url",
                    "type": "`$STRING`",
                    "req": true,
                    "op": {
                        "update": {
                            "type": "`$STRING`"
                        }
                    },
                    "format": "uri"
                }
            ],
            "id": {
                "field": "id",
                "name": "id"
            },
            "name": "webhook",
            "op": {
                "create": {
                    "input": "data",
                    "name": "create",
                    "points": [
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/webhooks/{webhookId}/rotate",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "rotate"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks",
                                "{id}",
                                "rotate"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "webhookId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "webhookId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "rotate",
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/webhooks/{webhookId}/test",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "id"
                                },
                                {
                                    "lit": "test"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks",
                                "{id}",
                                "test"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "webhookId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "webhookId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "$action": "test",
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        },
                        {
                            "kind": "http",
                            "method": "POST",
                            "orig": "/v1/orgs/{id}/webhooks",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "list": {
                    "input": "data",
                    "name": "list",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/webhooks",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body.items`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "load": {
                    "input": "data",
                    "name": "load",
                    "points": [
                        {
                            "kind": "http",
                            "method": "GET",
                            "orig": "/v1/orgs/{id}/webhooks/{webhookId}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "webhookId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "webhookId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                },
                "remove": {
                    "input": "data",
                    "name": "remove",
                    "points": [
                        {
                            "kind": "http",
                            "method": "DELETE",
                            "orig": "/v1/orgs/{id}/webhooks/{webhookId}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "webhookId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "webhookId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required"
                        }
                    ]
                },
                "update": {
                    "input": "data",
                    "name": "update",
                    "points": [
                        {
                            "kind": "http",
                            "method": "PATCH",
                            "orig": "/v1/orgs/{id}/webhooks/{webhookId}",
                            "segments": [
                                {
                                    "lit": "v1"
                                },
                                {
                                    "lit": "orgs"
                                },
                                {
                                    "var": "org_id"
                                },
                                {
                                    "lit": "webhooks"
                                },
                                {
                                    "var": "id"
                                }
                            ],
                            "parts": [
                                "v1",
                                "orgs",
                                "{org_id}",
                                "webhooks",
                                "{id}"
                            ],
                            "rename": {
                                "param": {
                                    "id": "org_id",
                                    "webhookId": "id"
                                }
                            },
                            "transform": {
                                "req": "`reqdata`",
                                "res": "`body`"
                            },
                            "args": {
                                "params": [
                                    {
                                        "name": "id",
                                        "orig": "webhookId",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    },
                                    {
                                        "name": "org_id",
                                        "orig": "id",
                                        "type": "`$STRING`",
                                        "kind": "param",
                                        "reqd": true
                                    }
                                ]
                            },
                            "select": {
                                "exist": [
                                    "id",
                                    "org_id"
                                ]
                            },
                            "credential": "required",
                            "response": {
                                "kind": "json",
                                "media": "application/json"
                            }
                        }
                    ]
                }
            },
            "relations": {
                "ancestors": [
                    [
                        {
                            "entity": "$.main.kit.entity.org",
                            "kind": "param"
                        }
                    ]
                ]
            }
        }
    };
    servers = [
        {
            "name": "0",
            "url": "https://api.instabox.sh"
        }
    ];
    needs = ["apikey"];
    schemes = [
        {
            "name": "bearerAuth",
            "kind": "key",
            "credential": [],
            "needs": [
                "apikey"
            ],
            "auth": {
                "prefix": "Bearer"
            }
        },
        {
            "name": "apiKey",
            "kind": "key",
            "credential": [],
            "needs": [
                "apikey"
            ],
            "auth": {
                "prefix": "",
                "in": "header",
                "name": "X-API-Key"
            }
        },
        {
            "name": "sessionCookie",
            "kind": "key",
            "credential": [],
            "needs": [],
            "auth": {
                "prefix": "",
                "in": "cookie",
                "name": "instabox_session"
            }
        },
        {
            "name": "portAgent",
            "kind": "key",
            "credential": [],
            "needs": [
                "apikey"
            ],
            "auth": {
                "prefix": "Bearer",
                "in": "header",
                "name": "Authorization"
            }
        }
    ];
}
const config = new Config();
exports.config = config;
//# sourceMappingURL=Config.js.map