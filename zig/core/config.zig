// Generated API configuration (mirrors go/rust core/config).

const std = @import("std");
const h = @import("helpers.zig");
const types = @import("types.zig");
const Value = h.Value;
const Feature = types.Feature;

pub fn make_config() Value {
    return h.jo(&.{
        .{ "main", h.jo(&.{
            .{ "name", h.vstr("Instabox") },
            .{ "slug", h.vstr("instabox") },
            .{ "version", h.vstr("0.0.1") },
            .{ "target", h.vstr("zig") },
        }) },
        .{ "feature", h.jo(&.{
            .{ "debug", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "max", h.vnum(100) },
                    .{ "redact", h.ja(&.{
                        h.vstr("authorization"),
                        h.vstr("cookie"),
                        h.vstr("set-cookie"),
                        h.vstr("api-key"),
                        h.vstr("apikey"),
                        h.vstr("x-api-key"),
                        h.vstr("idempotency-key"),
                    }) },
                    .{ "trace", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "onEntry", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "idempotency", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "header", h.vstr("Idempotency-Key") },
                    .{ "methods", h.ja(&.{
                        h.vstr("POST"),
                        h.vstr("PUT"),
                        h.vstr("PATCH"),
                        h.vstr("DELETE"),
                    }) },
                    .{ "ops", h.ja(&.{
                        h.vstr("create"),
                        h.vstr("update"),
                        h.vstr("remove"),
                    }) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "keygen", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "metrics", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "sink", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "paging", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "afterVar", h.vstr("after") },
                    .{ "cursorParam", h.vstr("cursor") },
                    .{ "firstVar", h.vstr("first") },
                    .{ "limitParam", h.vstr("limit") },
                    .{ "next", h.vstr("auto") },
                    .{ "pageParam", h.vstr("page") },
                    .{ "startPage", h.vnum(1) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "limit", h.vstr("`$NUMBER`") },
                    .{ "ops", h.vstr("`$LIST`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("none") },
            }) },
            .{ "ratelimit", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "rate", h.vnum(5) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "burst", h.vstr("`$NUMBER`") },
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "sleep", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("wrap") },
            }) },
            .{ "retry", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "factor", h.vnum(2) },
                    .{ "maxDelay", h.vnum(2000) },
                    .{ "minDelay", h.vnum(50) },
                    .{ "retries", h.vnum(2) },
                    .{ "statuses", h.ja(&.{
                        h.vnum(408),
                        h.vnum(425),
                        h.vnum(429),
                        h.vnum(500),
                        h.vnum(502),
                        h.vnum(503),
                        h.vnum(504),
                    }) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "jitter", h.vstr("`$BOOLEAN`") },
                    .{ "sleep", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("wrap") },
            }) },
            .{ "secrets", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "cache", h.vbool(true) },
                    .{ "exchange", h.jo(&.{
                        .{ "active", h.vbool(false) },
                        .{ "clientid", h.vstr("") },
                        .{ "clientsecret", h.vstr("") },
                        .{ "grant", h.vstr("refresh_token") },
                        .{ "method", h.vstr("POST") },
                        .{ "path", h.vstr("oauth/token") },
                        .{ "redirect", h.vstr("refuse") },
                        .{ "refresh", h.vstr("") },
                        .{ "request", h.vstr("refresh_token") },
                        .{ "response", h.vstr("access_token") },
                        .{ "retries", h.vnum(1) },
                        .{ "scope", h.vstr("") },
                        .{ "statuses", h.ja(&.{
                            h.vnum(401),
                        }) },
                        .{ "url", h.vstr("") },
                    }) },
                    .{ "name", h.vstr("apikey") },
                    .{ "providers", h.olist() },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "exchange", h.jo(&.{
                        .{ "`$OPEN`", h.vbool(true) },
                        .{ "url", h.ja(&.{
                            h.vstr("`$NOF`"),
                            h.jo(&.{
                                .{ "min", h.vnum(1) },
                            }),
                            h.ja(&.{
                                h.vstr("`$EXACT`"),
                                h.vstr(""),
                            }),
                            h.ja(&.{
                                h.vstr("`$LIKE`"),
                                h.vstr("^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]"),
                            }),
                            h.vstr("`$NIL`"),
                        }) },
                    }) },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("wrap") },
            }) },
            .{ "test", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "binary", h.vstr("`$MAP`") },
                    .{ "entity", h.vstr("`$MAP`") },
                    .{ "net", h.vstr("`$MAP`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("base") },
            }) },
            .{ "timeout", h.jo(&.{
                .{ "options", h.jo(&.{
                    .{ "active", h.vbool(false) },
                    .{ "ms", h.vnum(30000) },
                }) },
                .{ "optspec", h.jo(&.{
                    .{ "clearTimer", h.vstr("`$FUNCTION`") },
                    .{ "now", h.vstr("`$FUNCTION`") },
                    .{ "setTimer", h.vstr("`$FUNCTION`") },
                }) },
                .{ "strict", h.vbool(true) },
                .{ "transport", h.vstr("wrap") },
            }) },
        }) },
        .{ "options", h.jo(&.{
            .{ "base", h.vstr("https://api.instabox.sh") },
            .{ "auth", h.jo(&.{
                .{ "prefix", h.vstr("Bearer") },
            }) },
            .{ "headers", h.jo(&.{
                .{ "content-type", h.vstr("application/json") },
            }) },
            .{ "entity", h.jo(&.{
                .{ "activity_lease", h.omap() },
                .{ "app", h.omap() },
                .{ "app_template", h.omap() },
                .{ "delivery", h.omap() },
                .{ "exec_history_entry", h.omap() },
                .{ "export", h.omap() },
                .{ "export_source", h.omap() },
                .{ "feedback_report", h.omap() },
                .{ "file", h.omap() },
                .{ "github_job", h.omap() },
                .{ "github_job_stat", h.omap() },
                .{ "gpu_queue", h.omap() },
                .{ "identity", h.omap() },
                .{ "invite", h.omap() },
                .{ "invite_code", h.omap() },
                .{ "mac_queue", h.omap() },
                .{ "machine", h.omap() },
                .{ "machine_identity", h.omap() },
                .{ "machine_log", h.omap() },
                .{ "machine_metric", h.omap() },
                .{ "machine_secret", h.omap() },
                .{ "machine_vault", h.omap() },
                .{ "me", h.omap() },
                .{ "member", h.omap() },
                .{ "oom_claim", h.omap() },
                .{ "operation", h.omap() },
                .{ "org", h.omap() },
                .{ "port", h.omap() },
                .{ "process", h.omap() },
                .{ "secret", h.omap() },
                .{ "secret_import", h.omap() },
                .{ "snapshot", h.omap() },
                .{ "ssh_token", h.omap() },
                .{ "template", h.omap() },
                .{ "upload_url", h.omap() },
                .{ "usage", h.omap() },
                .{ "usage_machine", h.omap() },
                .{ "webhook", h.omap() },
            }) },
        }) },
        .{ "entity", h.jo(&.{
            .{ "activity_lease", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("ttlSeconds") },
                        .{ "title", h.vstr("Ttl Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("30-3600 seconds; 0 or absent uses 300.") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("activity_lease") },
                .{ "op", h.jo(&.{
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/machines/{id}/activity-leases/{leaseID}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("activity-leases") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("activity-leases"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                        .{ "leaseID", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("leaseID") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PUT") },
                                .{ "orig", h.vstr("/v1/machines/{id}/activity-leases/{leaseID}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("activity-leases") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("activity-leases"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                        .{ "leaseID", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("leaseID") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "app", h.jo(&.{
                .{ "fields", h.olist() },
                .{ "name", h.vstr("app") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/app") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("app") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("app"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "app_template", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("authorGithub") },
                        .{ "title", h.vstr("Author Github") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("uri") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("authors") },
                        .{ "title", h.vstr("Authors") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("availableGpu") },
                        .{ "title", h.vstr("Available Gpu") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("extras") },
                        .{ "title", h.vstr("Extras") },
                        .{ "type", h.vstr("`$ARRAY`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpus") },
                        .{ "title", h.vstr("Gpus") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("installCount") },
                        .{ "title", h.vstr("Install Count") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("installScope") },
                        .{ "title", h.vstr("Install Scope") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("kind") },
                        .{ "title", h.vstr("Kind") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("recipeUrl") },
                        .{ "title", h.vstr("Recipe Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("uri") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("title") },
                        .{ "title", h.vstr("Title") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("app_template") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/app-templates") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("app-templates") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("app-templates"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("available_for") },
                                            .{ "orig", h.vstr("availableFor") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org") },
                                            .{ "orig", h.vstr("org") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "delivery", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("attemptLog") },
                        .{ "title", h.vstr("Attempt Log") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("attempts") },
                        .{ "title", h.vstr("Attempts") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("eventId") },
                        .{ "title", h.vstr("Event Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("eventType") },
                        .{ "title", h.vstr("Event Type") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("lastAttemptAt") },
                        .{ "title", h.vstr("Last Attempt At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("lastError") },
                        .{ "title", h.vstr("Last Error") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("lastStatus") },
                        .{ "title", h.vstr("Last Status") },
                        .{ "type", h.vstr("`$INTEGER`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("nextAttemptAt") },
                        .{ "title", h.vstr("Next Attempt At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Pending only.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("payload") },
                        .{ "title", h.vstr("Payload") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The body of every webhook request.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("retryable") },
                        .{ "title", h.vstr("Retryable") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("delivery") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks/{webhookId}/deliveries") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("webhook_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("deliveries") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{webhook_id}"),
                                    h.vstr("deliveries"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "webhookId", h.vstr("webhook_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "page", h.jo(&.{
                                        .{ "cursor", h.vstr("`body.nextCursor`") },
                                    }) },
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.items`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("webhook_id") },
                                            .{ "orig", h.vstr("webhookId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("cursor") },
                                            .{ "orig", h.vstr("cursor") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(20) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                        h.vstr("webhook_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("webhook_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("deliveries") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("retry") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{webhook_id}"),
                                    h.vstr("deliveries"),
                                    h.vstr("{id}"),
                                    h.vstr("retry"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "deliveryId", h.vstr("id") },
                                        .{ "id", h.vstr("org_id") },
                                        .{ "webhookId", h.vstr("webhook_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("deliveryId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("webhook_id") },
                                            .{ "orig", h.vstr("webhookId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("retry") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                        h.vstr("webhook_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.webhook") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "exec_history_entry", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("command") },
                        .{ "title", h.vstr("Command") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cwd") },
                        .{ "title", h.vstr("Cwd") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The request's `cwd` (absent: HOME).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("durationMs") },
                        .{ "title", h.vstr("Duration Ms") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("endedAt") },
                        .{ "title", h.vstr("Ended At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("exitCode") },
                        .{ "title", h.vstr("Exit Code") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Command ID (`ex_…`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("outputTruncated") },
                        .{ "title", h.vstr("Output Truncated") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The stored output is cut: the history keeps the first 64 KiB of each stream.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("signal") },
                        .{ "title", h.vstr("Signal") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The signal that killed the command, as the sandbox named it (absent otherwise).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("startedAt") },
                        .{ "title", h.vstr("Started At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "title", h.vstr("Status") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the…") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("stderr") },
                        .{ "title", h.vstr("Stderr") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The stored stderr (`GET /v1/machines/{id}/history/{execId}` only).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("stderrBytes") },
                        .{ "title", h.vstr("Stderr Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Size of the stored stderr.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("stdout") },
                        .{ "title", h.vstr("Stdout") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The stored stdout (`GET /v1/machines/{id}/history/{execId}` only).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("stdoutBytes") },
                        .{ "title", h.vstr("Stdout Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Size of the stored stdout.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("streamed") },
                        .{ "title", h.vstr("Streamed") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The client streamed the output (`Accept: text/event-stream`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("timedOut") },
                        .{ "title", h.vstr("Timed Out") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("truncated") },
                        .{ "title", h.vstr("Truncated") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The exec's result had its output cut at 1 MiB per stream (never for a streamed exec).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("userId") },
                        .{ "title", h.vstr("User Id") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The account that ran it.") },
                        .{ "format", h.vstr("int64") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("exec_history_entry") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/history") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("history") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("history"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "page", h.jo(&.{
                                        .{ "cursor", h.vstr("`body.nextCursor`") },
                                    }) },
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.commands`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("cursor") },
                                            .{ "orig", h.vstr("cursor") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/history/{execId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("history") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("history"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "execId", h.vstr("id") },
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("execId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "export", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("bytes") },
                        .{ "title", h.vstr("Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The archive's size, once ready.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("error") },
                        .{ "title", h.vstr("Error") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When a ready archive is deleted, 7 days after it was built and never after the workspace's data.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("fileName") },
                        .{ "title", h.vstr("File Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The archive's download name: `<name>-data-<date>.tar.gz`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`exp_...`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The sandbox's or snapshot's name when the export was asked for.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("readyAt") },
                        .{ "title", h.vstr("Ready At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("requestedBy") },
                        .{ "title", h.vstr("Requested By") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("savedAt") },
                        .{ "title", h.vstr("Saved At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When the disk was saved: the sandbox's last stop or pause, or the snapshot.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("sha256") },
                        .{ "title", h.vstr("Sha256") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The archive's SHA-256 (hex), once ready; also its download ETag.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("snapshotId") },
                        .{ "title", h.vstr("Snapshot Id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "title", h.vstr("Status") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`ready`: download it.") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("export") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/exports") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("exports") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("exports"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/exports/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("exports") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("exports"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/exports/{id}/download") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("exports") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("download") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("exports"),
                                    h.vstr("{id}"),
                                    h.vstr("download"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("download") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "binary", h.vbool(true) },
                                    .{ "kind", h.vstr("raw") },
                                    .{ "media", h.vstr("application/gzip") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("machineId") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.snapshot") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("snapshotId") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "export_source", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("dataSizeBytes") },
                        .{ "title", h.vstr("Data Size Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The size of its `/data` disk.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("export") },
                        .{ "title", h.vstr("Export") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("exportable") },
                        .{ "title", h.vstr("Exportable") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("kind") },
                        .{ "title", h.vstr("Kind") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("export_source") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/exports") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("exports") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("exports"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.sources`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "feedback_report", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("area") },
                        .{ "title", h.vstr("Area") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("client_version") },
                        .{ "title", h.vstr("Client Version") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("command") },
                        .{ "title", h.vstr("Command") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("component") },
                        .{ "title", h.vstr("Component") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("detail") },
                        .{ "title", h.vstr("Detail") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("doc_ref") },
                        .{ "title", h.vstr("Doc Ref") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("error") },
                        .{ "title", h.vstr("Error") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expected") },
                        .{ "title", h.vstr("Expected") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("os") },
                        .{ "title", h.vstr("Os") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("sandbox") },
                        .{ "title", h.vstr("Sandbox") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("severity") },
                        .{ "title", h.vstr("Severity") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "title", h.vstr("Status") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("ticket") },
                        .{ "title", h.vstr("Ticket") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("title") },
                        .{ "title", h.vstr("Title") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("type") },
                        .{ "title", h.vstr("Type") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("workaround") },
                        .{ "title", h.vstr("Workaround") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("feedback_report") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/feedback") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("feedback") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("feedback"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.omap() },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "file", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("binary") },
                        .{ "title", h.vstr("Binary") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("The file is not UTF-8 text; content is empty.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("content") },
                        .{ "title", h.vstr("Content") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("A text file's content (UTF-8).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("created") },
                        .{ "title", h.vstr("Created") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$BOOLEAN`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The file is new (201); false when it replaced one (200).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("entries") },
                        .{ "title", h.vstr("Entries") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("A directory's entries, directories first, then by name.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("modTime") },
                        .{ "title", h.vstr("Mod Time") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                            .{ "load", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("mode") },
                        .{ "title", h.vstr("Mode") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("As ls -l, for example drwxr-xr-x.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("path") },
                        .{ "title", h.vstr("Path") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "load", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The path read, with symbolic links resolved.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("sha256") },
                        .{ "title", h.vstr("Sha256") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Hex SHA-256 of the bytes the server received and wrote.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("size") },
                        .{ "title", h.vstr("Size") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Bytes; 0 for a directory.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("target") },
                        .{ "title", h.vstr("Target") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("A symbolic link's target, as stored.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("truncated") },
                        .{ "title", h.vstr("Truncated") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("The directory has more entries, or the file more bytes, than returned.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("type") },
                        .{ "title", h.vstr("Type") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                            .{ "load", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                }) },
                .{ "name", h.vstr("file") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/files") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("files") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("files"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.entries`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("path") },
                                            .{ "orig", h.vstr("path") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("/") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/snapshots/{id}/files") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("snapshots") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("snapshot_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("files") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("snapshots"),
                                    h.vstr("{snapshot_id}"),
                                    h.vstr("files"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("snapshot_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.entries`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("snapshot_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("path") },
                                            .{ "orig", h.vstr("path") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("/") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("snapshot_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/files") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("files") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("files"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("path") },
                                            .{ "orig", h.vstr("path") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("/") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PUT") },
                                .{ "orig", h.vstr("/v1/machines/{id}/files") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("files") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("files"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("mode") },
                                            .{ "orig", h.vstr("mode") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("parent") },
                                            .{ "orig", h.vstr("parents") },
                                            .{ "type", h.vstr("`$BOOLEAN`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vbool(false) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("path") },
                                            .{ "orig", h.vstr("path") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "reqd", h.vbool(true) },
                                            .{ "field", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("token") },
                                            .{ "orig", h.vstr("token") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                        h.vstr("path"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("optional") },
                                .{ "body", h.jo(&.{
                                    .{ "binary", h.vbool(true) },
                                    .{ "kind", h.vstr("raw") },
                                    .{ "media", h.vstr("application/octet-stream") },
                                }) },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.snapshot") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "github_job", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("actor") },
                        .{ "title", h.vstr("Actor") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The GitHub login that triggered its run; left out for a job recorded before it was.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("branch") },
                        .{ "title", h.vstr("Branch") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Its run's head branch; left out for a job recorded before it was.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("commit") },
                        .{ "title", h.vstr("Commit") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Its run's head commit SHA; left out for a job recorded before it was.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("completedAt") },
                        .{ "title", h.vstr("Completed At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("completionSource") },
                        .{ "title", h.vstr("Completion Source") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox…") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("conclusion") },
                        .{ "title", h.vstr("Conclusion") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("GitHub's conclusion once completed: success, failure, cancelled...") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("When GitHub queued it.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The GitHub workflow job ID.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("job") },
                        .{ "title", h.vstr("Job") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("labels") },
                        .{ "title", h.vstr("Labels") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The job's runs-on labels.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("ranOn") },
                        .{ "title", h.vstr("Ran On") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The runner GitHub ran the job on.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("readyAt") },
                        .{ "title", h.vstr("Ready At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt).") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("reason") },
                        .{ "title", h.vstr("Reason") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Why the job waits, was refused or failed.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("repo") },
                        .{ "title", h.vstr("Repo") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("owner/name") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("size") },
                        .{ "title", h.vstr("Size") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("snapshot") },
                        .{ "title", h.vstr("Snapshot") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("startedAt") },
                        .{ "title", h.vstr("Started At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When a runner took it; the wait is from createdAt.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("wait") },
                        .{ "title", h.vstr("Wait") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it…") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("workflow") },
                        .{ "title", h.vstr("Workflow") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("github_job") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/github/jobs") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("github") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("jobs") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("github"),
                                    h.vstr("jobs"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "page", h.jo(&.{
                                        .{ "more", h.vstr("`body.hasMore`") },
                                    }) },
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.jobs`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("from") },
                                            .{ "orig", h.vstr("from") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(50) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("offset") },
                                            .{ "orig", h.vstr("offset") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(0) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("state") },
                                            .{ "orig", h.vstr("state") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("all") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("to") },
                                            .{ "orig", h.vstr("to") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/github/jobs/{job}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("github") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("jobs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("github"),
                                    h.vstr("jobs"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "job", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.job`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("job") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("machineId") },
                            }),
                        }),
                    }) },
                    .{ "area", h.vstr("$.main.kit.area.github") },
                }) },
            }) },
            .{ "github_job_stat", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("buckets") },
                        .{ "title", h.vstr("Buckets") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("With step: every step from from, oldest first.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("bySize") },
                        .{ "title", h.vstr("By Size") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Each size with jobs, small to large.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("days") },
                        .{ "title", h.vstr("Days") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("How many days, today included.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("jobs") },
                        .{ "title", h.vstr("Jobs") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Jobs queued.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("passed") },
                        .{ "title", h.vstr("Passed") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Of those, jobs with conclusion `success`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("perDay") },
                        .{ "title", h.vstr("Per Day") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Every day, oldest first.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("ran") },
                        .{ "title", h.vstr("Ran") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Jobs that ran to their end on a CI box, whatever their conclusion.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("run") },
                        .{ "title", h.vstr("Run") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Seconds from a runner taking the job to its end.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("step") },
                        .{ "title", h.vstr("Step") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The step asked for, in seconds.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("wait") },
                        .{ "title", h.vstr("Wait") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Seconds from queued to a runner taking the job.") },
                    }),
                }) },
                .{ "name", h.vstr("github_job_stat") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/github/stats") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("github") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("stats") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("github"),
                                    h.vstr("stats"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("from") },
                                            .{ "orig", h.vstr("from") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("step") },
                                            .{ "orig", h.vstr("step") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("to") },
                                            .{ "orig", h.vstr("to") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("tz") },
                                            .{ "orig", h.vstr("tz") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("UTC") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                    .{ "area", h.vstr("$.main.kit.area.github") },
                }) },
            }) },
            .{ "gpu_queue", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("cancelling") },
                        .{ "title", h.vstr("Cancelling") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("As in `MachineQueue`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enqueuedAt") },
                        .{ "title", h.vstr("Enqueued At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuType") },
                        .{ "title", h.vstr("Gpu Type") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpus") },
                        .{ "title", h.vstr("Gpus") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("kind") },
                        .{ "title", h.vstr("Kind") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("As in `MachineQueue`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineName") },
                        .{ "title", h.vstr("Machine Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The sandbox's name; absent once it is deleted.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("position") },
                        .{ "title", h.vstr("Position") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("As in `MachineQueue`; absent unless queued.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("reason") },
                        .{ "title", h.vstr("Reason") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("resolvedAt") },
                        .{ "title", h.vstr("Resolved At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When the entry ended; absent while live.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends.") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("gpu_queue") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/gpu-queue") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("gpu-queue") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("gpu-queue"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "page", h.jo(&.{
                                        .{ "cursor", h.vstr("`body.nextCursor`") },
                                    }) },
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.entries`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("cursor") },
                                            .{ "orig", h.vstr("cursor") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("orgId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("state") },
                                            .{ "orig", h.vstr("state") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/gpu-queue/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("gpu-queue") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("gpu-queue"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("machineId") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("orgId") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "identity", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("audience") },
                        .{ "title", h.vstr("Audience") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The tokens' aud claim.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("claimMetadata") },
                        .{ "title", h.vstr("Claim Metadata") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Sandbox metadata keys copied into the token's md claim.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("header") },
                        .{ "title", h.vstr("Header") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The request header that carries the token (default Instabox-Machine-Identity).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("hosts") },
                        .{ "title", h.vstr("Hosts") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A machine identity's name, unique within an org.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("version") },
                        .{ "title", h.vstr("Version") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("int64") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("identity") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/identities") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("identities") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("identities"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.items`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/identities/{name}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("identities") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("identities"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "name", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("name") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PUT") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/identities/{name}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("identities") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("identities"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "name", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("name") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "invite", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdBy") },
                        .{ "title", h.vstr("Created By") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("email") },
                        .{ "title", h.vstr("Email") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Where the invite was emailed, lowercased.") },
                        .{ "format", h.vstr("email") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("redeemedAt") },
                        .{ "title", h.vstr("Redeemed At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("redeemedBy") },
                        .{ "title", h.vstr("Redeemed By") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("revokedAt") },
                        .{ "title", h.vstr("Revoked At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("role") },
                        .{ "title", h.vstr("Role") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The role the invitee joins with (default member).") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("invite") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/invites/{inviteId}/resend") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("invites") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("resend") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("invites"),
                                    h.vstr("{id}"),
                                    h.vstr("resend"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "inviteId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("inviteId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("resend") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/invites") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("invites") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("invites"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/invites") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("invites") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("invites"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.invites`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/invites/{inviteId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("invites") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("invites"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "inviteId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("inviteId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "invite_code", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("code") },
                        .{ "title", h.vstr("Code") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The code to hand out.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("maxUses") },
                        .{ "title", h.vstr("Max Uses") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("How many people the workspace's codes let in together.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("redeemers") },
                        .{ "title", h.vstr("Redeemers") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Who joined with any of the workspace's codes and when, oldest first.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`used`: nobody else can join with it.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("useCount") },
                        .{ "title", h.vstr("Use Count") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("How many people joined with any of the workspace's codes.") },
                    }),
                }) },
                .{ "name", h.vstr("invite_code") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/invite-code") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("invite-code") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("invite-code"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/invite-code/regenerate") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("invite-code") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("regenerate") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("invite-code"),
                                    h.vstr("regenerate"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("regenerate") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "mac_queue", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("mac_queue") },
                .{ "op", h.jo(&.{
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/mac-queue/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("mac-queue") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("mac-queue"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "machine", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("abuseLock") },
                        .{ "title", h.vstr("Abuse Lock") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("With cooldownReason: what the owner is told about the pause behind the lock.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("acceptMinimumLease") },
                        .{ "title", h.vstr("Accept Minimum Lease") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("appServices") },
                        .{ "title", h.vstr("App Services") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Optional services to start for the selected app template.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("appTemplateId") },
                        .{ "title", h.vstr("App Template Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("A released app template from the Dashboard catalog.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("apply") },
                        .{ "title", h.vstr("Apply") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("`restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("archiveAt") },
                        .{ "title", h.vstr("Archive At") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "short", h.vstr("When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("archiveSeconds") },
                        .{ "title", h.vstr("Archive Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("autoSuspendAfterSeconds") },
                        .{ "title", h.vstr("Auto Suspend After Seconds") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$INTEGER`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$INTEGER`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$INTEGER`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("autoSuspendedAt") },
                        .{ "title", h.vstr("Auto Suspended At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cancelScheduled") },
                        .{ "title", h.vstr("Cancel Scheduled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("`true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("ciJob") },
                        .{ "title", h.vstr("Ci Job") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cooldownReason") },
                        .{ "title", h.vstr("Cooldown Reason") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("`admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cooldownUntil") },
                        .{ "title", h.vstr("Cooldown Until") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason).") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdByApp") },
                        .{ "title", h.vstr("Created By App") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("deleteAfterSeconds") },
                        .{ "title", h.vstr("Delete After Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("deleteAt") },
                        .{ "title", h.vstr("Delete At") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "short", h.vstr("When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`).") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("desiredState") },
                        .{ "title", h.vstr("Desired State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Default: running.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("directSecrets") },
                        .{ "title", h.vstr("Direct Secrets") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Direct (delivery env) Secrets from this org, each as a variable and/or a home file.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("earlyAllowanceEnded") },
                        .{ "title", h.vstr("Early Allowance Ended") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)…") },
                        .{ "readOnly", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("env") },
                        .{ "title", h.vstr("Env") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("envNames") },
                        .{ "title", h.vstr("Env Names") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("The names of the sandbox's create-time `env`, sorted.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("envSecrets") },
                        .{ "title", h.vstr("Env Secrets") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Explicit env Secret names from this org; omitted or [] selects none.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("error") },
                        .{ "title", h.vstr("Error") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$ANY`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("failFast") },
                        .{ "title", h.vstr("Fail Fast") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation…") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("forkInherited") },
                        .{ "title", h.vstr("Fork Inherited") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("forkMade") },
                        .{ "title", h.vstr("Fork Made") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("free") },
                        .{ "title", h.vstr("Free") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403).") },
                        .{ "readOnly", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpu") },
                        .{ "title", h.vstr("Gpu") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuRuntimeExpiredMinutes") },
                        .{ "title", h.vstr("Gpu Runtime Expired Minutes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The runtime limit that ended the GPU sandbox's run.") },
                        .{ "readOnly", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("guestUser") },
                        .{ "title", h.vstr("Guest User") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user).") },
                        .{ "readOnly", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("identities") },
                        .{ "title", h.vstr("Identities") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Machine identities of this org the sandbox selects (instabox create --identity).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("image") },
                        .{ "title", h.vstr("Image") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("Deprecated: `snapshot`, under its old name (same value).") },
                        .{ "deprecated", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("imageId") },
                        .{ "title", h.vstr("Image Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Deprecated: `snapshotId` under its old name (both: they must be equal).") },
                        .{ "deprecated", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("lastError") },
                        .{ "title", h.vstr("Last Error") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("lastOom") },
                        .{ "title", h.vstr("Last Oom") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("The newest OOM kill (absent until one is seen, or when the kernel log no longer held it).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("lease") },
                        .{ "title", h.vstr("Lease") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("The Mac lease a macOS sandbox runs under.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machine") },
                        .{ "title", h.vstr("Machine") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("The sandbox as it is when `GET /v1/operations/{id}` is read.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("maxRunMinutes") },
                        .{ "title", h.vstr("Max Run Minutes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$INTEGER`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$INTEGER`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Maximum continuous runtime in minutes.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("memMiB") },
                        .{ "title", h.vstr("Mem Mi B") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("metadata") },
                        .{ "title", h.vstr("Metadata") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$OBJECT`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.ja(&.{
                                    h.vstr("`$ONE`"),
                                    h.ja(&.{
                                        h.vstr("`$OBJECT`"),
                                        h.vstr("`$NULL`"),
                                    }),
                                }) },
                            }) },
                        }) },
                        .{ "short", h.vstr("String labels.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("model") },
                        .{ "title", h.vstr("Model") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Ignored: every Mac is the same.") },
                        .{ "deprecated", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("networkPolicy") },
                        .{ "title", h.vstr("Network Policy") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("The sandbox's outbound network policy.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("oomKills") },
                        .{ "title", h.vstr("Oom Kills") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit).") },
                        .{ "readOnly", h.vbool(true) },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("operationId") },
                        .{ "title", h.vstr("Operation Id") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The active operation, if any.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The org the sandbox counts against (docs/orgs.md).") },
                        .{ "readOnly", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("persistentDiskGiB") },
                        .{ "title", h.vstr("Persistent Disk Gi B") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("Storage (`/data`) size in GiB.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("phase") },
                        .{ "title", h.vstr("Phase") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Free text progress, e.g.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("pool") },
                        .{ "title", h.vstr("Pool") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), \"default\" included.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("queue") },
                        .{ "title", h.vstr("Queue") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("readyAt") },
                        .{ "title", h.vstr("Ready At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work).") },
                        .{ "readOnly", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("revision") },
                        .{ "title", h.vstr("Revision") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Increases with each accepted change.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("rootDiskGiB") },
                        .{ "title", h.vstr("Root Disk Gi B") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("System files size in GiB.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("runStartedAt") },
                        .{ "title", h.vstr("Run Started At") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("runtime") },
                        .{ "title", h.vstr("Runtime") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("scheduledAt") },
                        .{ "title", h.vstr("Scheduled At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("secrets") },
                        .{ "title", h.vstr("Secrets") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("Proxy Secrets from this org.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("snapshot") },
                        .{ "title", h.vstr("Snapshot") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("snapshotId") },
                        .{ "title", h.vstr("Snapshot Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("spec") },
                        .{ "title", h.vstr("Spec") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A sandbox's size.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`succeeded` and `failed` are terminal.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("storage") },
                        .{ "title", h.vstr("Storage") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("suspendable") },
                        .{ "title", h.vstr("Suspendable") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("template") },
                        .{ "title", h.vstr("Template") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("templateId") },
                        .{ "title", h.vstr("Template Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("templateVersion") },
                        .{ "title", h.vstr("Template Version") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Default: the version `GET /v1/templates` marks `latest`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("trigger") },
                        .{ "title", h.vstr("Trigger") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("twin") },
                        .{ "title", h.vstr("Twin") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("type") },
                        .{ "title", h.vstr("Type") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("vault") },
                        .{ "title", h.vstr("Vault") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$BOOLEAN`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$BOOLEAN`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Whether legacy Vault delivery is enabled.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("vcpus") },
                        .{ "title", h.vstr("Vcpus") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`).") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("machine") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/connections") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("connections") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("connections"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("connections") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/fork") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("fork") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("fork"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "acceptMinimumLease", h.vstr("`reqdata.accept_minimum_lease`") },
                                        .{ "autoSuspendAfterSeconds", h.vstr("`reqdata.auto_suspend_after_second`") },
                                        .{ "deleteAfterSeconds", h.vstr("`reqdata.delete_after_second`") },
                                        .{ "directSecrets", h.vstr("`reqdata.direct_secret`") },
                                        .{ "elsewhere", h.vstr("`reqdata.elsewhere`") },
                                        .{ "envSecrets", h.vstr("`reqdata.env_secret`") },
                                        .{ "maxRunMinutes", h.vstr("`reqdata.max_run_minute`") },
                                        .{ "memMiB", h.vstr("`reqdata.mem_mi_b`") },
                                        .{ "metadata", h.vstr("`reqdata.metadata`") },
                                        .{ "name", h.vstr("`reqdata.name`") },
                                        .{ "networkPolicy", h.vstr("`reqdata.network_policy`") },
                                        .{ "secrets", h.vstr("`reqdata.secret`") },
                                        .{ "vcpus", h.vstr("`reqdata.vcpus`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("fork") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/restore") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("restore") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("restore"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "acceptMinimumLease", h.vstr("`reqdata.accept_minimum_lease`") },
                                        .{ "desiredState", h.vstr("`reqdata.desired_state`") },
                                        .{ "snapshotId", h.vstr("`reqdata.snapshot_id`") },
                                        .{ "timeoutSeconds", h.vstr("`reqdata.timeout_second`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("restore") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/resume") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("resume") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("resume"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "vault", h.vstr("`reqdata.vault`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("resume") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/start") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("start") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("start"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "acceptMinimumLease", h.vstr("`reqdata.accept_minimum_lease`") },
                                        .{ "host", h.vstr("`reqdata.host`") },
                                        .{ "memMiB", h.vstr("`reqdata.mem_mi_b`") },
                                        .{ "queue", h.vstr("`reqdata.queue`") },
                                        .{ "rescue", h.vstr("`reqdata.rescue`") },
                                        .{ "vault", h.vstr("`reqdata.vault`") },
                                        .{ "vcpus", h.vstr("`reqdata.vcpus`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("start") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/stop") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("stop") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("stop"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "discardMemory", h.vstr("`reqdata.discard_memory`") },
                                        .{ "now", h.vstr("`reqdata.now`") },
                                        .{ "timeoutSeconds", h.vstr("`reqdata.timeout_second`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("now") },
                                            .{ "orig", h.vstr("now") },
                                            .{ "type", h.vstr("`$BOOLEAN`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("stop") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/suspend") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("suspend") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("suspend"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("suspend") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "acceptMinimumLease", h.vstr("`reqdata.accept_minimum_lease`") },
                                        .{ "appServices", h.vstr("`reqdata.app_service`") },
                                        .{ "appTemplateId", h.vstr("`reqdata.app_template_id`") },
                                        .{ "archiveSeconds", h.vstr("`reqdata.archive_second`") },
                                        .{ "autoSuspendAfterSeconds", h.vstr("`reqdata.auto_suspend_after_second`") },
                                        .{ "deleteAfterSeconds", h.vstr("`reqdata.delete_after_second`") },
                                        .{ "desiredState", h.vstr("`reqdata.desired_state`") },
                                        .{ "directSecrets", h.vstr("`reqdata.direct_secret`") },
                                        .{ "env", h.vstr("`reqdata.env`") },
                                        .{ "envSecrets", h.vstr("`reqdata.env_secret`") },
                                        .{ "failFast", h.vstr("`reqdata.fail_fast`") },
                                        .{ "gpu", h.vstr("`reqdata.gpu`") },
                                        .{ "guestUser", h.vstr("`reqdata.guest_user`") },
                                        .{ "identities", h.vstr("`reqdata.identity`") },
                                        .{ "imageId", h.vstr("`reqdata.image_id`") },
                                        .{ "maxRunMinutes", h.vstr("`reqdata.max_run_minute`") },
                                        .{ "memMiB", h.vstr("`reqdata.mem_mi_b`") },
                                        .{ "metadata", h.vstr("`reqdata.metadata`") },
                                        .{ "model", h.vstr("`reqdata.model`") },
                                        .{ "name", h.vstr("`reqdata.name`") },
                                        .{ "networkPolicy", h.vstr("`reqdata.network_policy`") },
                                        .{ "orgId", h.vstr("`reqdata.org_id`") },
                                        .{ "persistentDiskGiB", h.vstr("`reqdata.persistent_disk_gi_b`") },
                                        .{ "pool", h.vstr("`reqdata.pool`") },
                                        .{ "queue", h.vstr("`reqdata.queue`") },
                                        .{ "rootDiskGiB", h.vstr("`reqdata.root_disk_gi_b`") },
                                        .{ "secrets", h.vstr("`reqdata.secret`") },
                                        .{ "snapshotId", h.vstr("`reqdata.snapshot_id`") },
                                        .{ "templateId", h.vstr("`reqdata.template_id`") },
                                        .{ "templateVersion", h.vstr("`reqdata.template_version`") },
                                        .{ "vault", h.vstr("`reqdata.vault`") },
                                        .{ "vcpus", h.vstr("`reqdata.vcpus`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/access") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("access") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("access"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("access") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/app/open") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("app") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("open") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("app"),
                                    h.vstr("open"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("app_open") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/app/retry") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("app") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("retry") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("app"),
                                    h.vstr("retry"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("app_retry") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/desktop") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("desktop") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("desktop"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("desktop") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/desktop/stream") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("desktop") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("stream") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("desktop"),
                                    h.vstr("stream"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("desktop_stream") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/exec") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("exec") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("exec"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("exec") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "alternatives", h.ja(&.{
                                        h.jo(&.{
                                            .{ "kind", h.vstr("raw") },
                                            .{ "media", h.vstr("text/event-stream") },
                                        }),
                                    }) },
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/port-agent") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("port-agent") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("port-agent"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("port_agent") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/wake") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("wake") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("wake"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("wake") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "page", h.jo(&.{
                                        .{ "cursor", h.vstr("`body.nextCursor`") },
                                    }) },
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.machines`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("cursor") },
                                            .{ "orig", h.vstr("cursor") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("metadata") },
                                            .{ "orig", h.vstr("metadata") },
                                            .{ "type", h.vstr("`$ARRAY`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/connection-info") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("connection-info") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("connection-info"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("connection_info") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/disk") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("disk") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("disk"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("disk") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/usage") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("usage") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("usage"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("from") },
                                            .{ "orig", h.vstr("from") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("to") },
                                            .{ "orig", h.vstr("to") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("usage") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/machines/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("x_confirm_delete") },
                                            .{ "orig", h.vstr("X-Confirm-Delete") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("now") },
                                            .{ "orig", h.vstr("now") },
                                            .{ "type", h.vstr("`$BOOLEAN`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/machines/{id}/desktop/stream") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("desktop") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("stream") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("desktop"),
                                    h.vstr("stream"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("desktop_stream") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/machines/{id}/ssh-tokens") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("ssh-tokens") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                    h.vstr("ssh-tokens"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("ssh_tokens") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/v1/machines/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "apply", h.vstr("`reqdata.apply`") },
                                        .{ "autoSuspendAfterSeconds", h.vstr("`reqdata.auto_suspend_after_second`") },
                                        .{ "cancelScheduled", h.vstr("`reqdata.cancel_scheduled`") },
                                        .{ "maxRunMinutes", h.vstr("`reqdata.max_run_minute`") },
                                        .{ "memMiB", h.vstr("`reqdata.mem_mi_b`") },
                                        .{ "metadata", h.vstr("`reqdata.metadata`") },
                                        .{ "name", h.vstr("`reqdata.name`") },
                                        .{ "networkPolicy", h.vstr("`reqdata.network_policy`") },
                                        .{ "persistentDiskGiB", h.vstr("`reqdata.persistent_disk_gi_b`") },
                                        .{ "rootDiskGiB", h.vstr("`reqdata.root_disk_gi_b`") },
                                        .{ "vault", h.vstr("`reqdata.vault`") },
                                        .{ "vcpus", h.vstr("`reqdata.vcpus`") },
                                    }) },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.app_template") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("appTemplateId") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.operation") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("operationId") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("orgId") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.template") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("templateId") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "machine_identity", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("identities") },
                        .{ "title", h.vstr("Identities") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("items") },
                        .{ "title", h.vstr("Items") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("none: no selection.") },
                    }),
                }) },
                .{ "name", h.vstr("machine_identity") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/identities") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("identities") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("identities"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PUT") },
                                .{ "orig", h.vstr("/v1/machines/{id}/identities") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("identities") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("identities"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "machine_log", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("console") },
                        .{ "title", h.vstr("Console") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Console output: the last `tail` lines, or with `after`, the output written since that cursor.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("consoleReset") },
                        .{ "title", h.vstr("Console Reset") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("`after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("consoleTruncated") },
                        .{ "title", h.vstr("Console Truncated") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("consoleUnavailable") },
                        .{ "title", h.vstr("Console Unavailable") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Why there is no console output, e.g.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cursor") },
                        .{ "title", h.vstr("Cursor") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Where `console` ends; pass it as `after` to read only newer output.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("operations") },
                        .{ "title", h.vstr("Operations") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The last 20 operations, oldest first.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The sandbox's state, as on Machine.") },
                    }),
                }) },
                .{ "name", h.vstr("machine_log") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/logs") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("logs") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("logs"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("after") },
                                            .{ "orig", h.vstr("after") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("tail") },
                                            .{ "orig", h.vstr("tail") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "machine_metric", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("cpuCount") },
                        .{ "title", h.vstr("Cpu Count") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("vCPUs.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cpuUsedPct") },
                        .{ "title", h.vstr("Cpu Used Pct") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("CPU time used over the sandbox's vCPUs, 0-100.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("diskReadBytesPerSec") },
                        .{ "title", h.vstr("Disk Read Bytes Per Sec") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "short", h.vstr("Storage reads, bytes per second over 90 s.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("diskTotal") },
                        .{ "title", h.vstr("Disk Total") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Disk (`/data`) size; the root filesystem is not counted.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("diskUsed") },
                        .{ "title", h.vstr("Disk Used") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("`/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("diskWriteBytesPerSec") },
                        .{ "title", h.vstr("Disk Write Bytes Per Sec") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "short", h.vstr("Storage writes, bytes per second over 90 s.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuCount") },
                        .{ "title", h.vstr("Gpu Count") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("GPU sandboxes only: the sandbox's GPUs.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuMemTotal") },
                        .{ "title", h.vstr("Gpu Mem Total") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("GPU sandboxes only: its GPU type's memory times gpuCount, bytes.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuMemUsed") },
                        .{ "title", h.vstr("Gpu Mem Used") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuUsedPct") },
                        .{ "title", h.vstr("Gpu Used Pct") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "short", h.vstr("GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("memTotal") },
                        .{ "title", h.vstr("Mem Total") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Memory size.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("memUsed") },
                        .{ "title", h.vstr("Mem Used") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("netInBytesPerSec") },
                        .{ "title", h.vstr("Net In Bytes Per Sec") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "short", h.vstr("Network traffic to the sandbox, bytes per second over 90 s.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("netOutBytesPerSec") },
                        .{ "title", h.vstr("Net Out Bytes Per Sec") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "short", h.vstr("Network traffic from the sandbox (egress), bytes per second over 90 s.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("timestamp") },
                        .{ "title", h.vstr("Timestamp") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                }) },
                .{ "name", h.vstr("machine_metric") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/metrics") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("metrics") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("metrics"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.metrics`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("since") },
                                            .{ "orig", h.vstr("since") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "machine_secret", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("directSecrets") },
                        .{ "title", h.vstr("Direct Secrets") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Direct references (names and paths, never values), envSecrets included.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("envSecrets") },
                        .{ "title", h.vstr("Env Secrets") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Direct references that are exactly the same-name shorthand ({secret X, env X}, no file).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("guest") },
                        .{ "title", h.vstr("Guest") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Managed environment and public CA installation.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("items") },
                        .{ "title", h.vstr("Items") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Effective selected Secrets, including proxy all.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("proxy") },
                        .{ "title", h.vstr("Proxy") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Last node acknowledgement, not continuous health.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("secrets") },
                        .{ "title", h.vstr("Secrets") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ANY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Proxy selection only.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("usage") },
                        .{ "title", h.vstr("Usage") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Present when the server records proxied request counts: one entry per selected proxy Secret.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("version") },
                        .{ "title", h.vstr("Version") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Version of this sandbox's selection configuration.") },
                    }),
                }) },
                .{ "name", h.vstr("machine_secret") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/secrets") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("secrets") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("secrets"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/secrets") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("secrets") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("secrets"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/v1/machines/{id}/secrets") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("secrets") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("secrets"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "machine_vault", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("applied") },
                        .{ "title", h.vstr("Applied") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "op", h.jo(&.{
                            .{ "load", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$ANY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The last write into the machine; null: none yet.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("at") },
                        .{ "title", h.vstr("At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "title", h.vstr("Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "op", h.jo(&.{
                            .{ "load", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$BOOLEAN`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The machine takes the Vault.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("env") },
                        .{ "title", h.vstr("Env") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The variables exported.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("error") },
                        .{ "title", h.vstr("Error") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Why the write failed, when it did.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("files") },
                        .{ "title", h.vstr("Files") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The files written (or, when the write failed, those of the last write, kept for the next reconciliation).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("items") },
                        .{ "title", h.vstr("Items") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "op", h.jo(&.{
                            .{ "load", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The items that apply with the machine's current metadata (none when enabled is false).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("kept") },
                        .{ "title", h.vstr("Kept") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Files that no longer apply but were left (changed in the machine since, or not writable).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("removed") },
                        .{ "title", h.vstr("Removed") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Files of an earlier write removed because they no longer apply.") },
                    }),
                }) },
                .{ "name", h.vstr("machine_vault") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/vault") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("vault") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("vault"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/vault") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("vault") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("vault"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "me", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("activated") },
                        .{ "title", h.vstr("Activated") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This account passed the invite gate (admins always have).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("admin") },
                        .{ "title", h.vstr("Admin") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("The user is an admin and may use the admin-only endpoints (`/v1/admin`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("adminUrl") },
                        .{ "title", h.vstr("Admin Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Admins only: the origin of the admin console when it has its own (the server's `adminUrl`).") },
                        .{ "format", h.vstr("uri") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("allowedSpecs") },
                        .{ "title", h.vstr("Allowed Specs") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("alwaysOnAllowed") },
                        .{ "title", h.vstr("Always On Allowed") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("avatarUrl") },
                        .{ "title", h.vstr("Avatar Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("uri") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("billingEnabled") },
                        .{ "title", h.vstr("Billing Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Paid plans can be subscribed: the server has Stripe configured.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("csrfToken") },
                        .{ "title", h.vstr("Csrf Token") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Browser sessions only.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("directSecretRefs") },
                        .{ "title", h.vstr("Direct Secret Refs") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("disabled") },
                        .{ "title", h.vstr("Disabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("An administrator disabled the account.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("diskResize") },
                        .{ "title", h.vstr("Disk Resize") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("email") },
                        .{ "title", h.vstr("Email") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The account's email, which an org invite must be sent to for it to join.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("emailInvites") },
                        .{ "title", h.vstr("Email Invites") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This server emails workspace invites (server.json `email`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("exportOnly") },
                        .{ "title", h.vstr("Export Only") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This session can only export the account's own data (docs/data-export.md, \"Disabled accounts\"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("fixedAutoSuspendSeconds") },
                        .{ "title", h.vstr("Fixed Auto Suspend Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("idleChoicesSeconds") },
                        .{ "title", h.vstr("Idle Choices Seconds") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("inviteRequired") },
                        .{ "title", h.vstr("Invite Required") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This server gates new accounts behind an invite code (docs/invites.md).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("liveResize") },
                        .{ "title", h.vstr("Live Resize") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("login") },
                        .{ "title", h.vstr("Login") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("GitHub login at last sign-in (display only).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("macQueue") },
                        .{ "title", h.vstr("Mac Queue") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineMetrics") },
                        .{ "title", h.vstr("Machine Metrics") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("manualLifecycle") },
                        .{ "title", h.vstr("Manual Lifecycle") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("movePersonal") },
                        .{ "title", h.vstr("Move Personal") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("networkPolicy") },
                        .{ "title", h.vstr("Network Policy") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("oauthPublishing") },
                        .{ "title", h.vstr("Oauth Publishing") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("org") },
                        .{ "title", h.vstr("Org") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Set for a workspace API key: its workspace.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("paidActivation") },
                        .{ "title", h.vstr("Paid Activation") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("plans") },
                        .{ "title", h.vstr("Plans") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("resizeRestart") },
                        .{ "title", h.vstr("Resize Restart") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This server takes `PATCH /v1/machines/{id}` `apply: \"restart\"` (one stop, resize, start operation).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("termsVersion") },
                        .{ "title", h.vstr("Terms Version") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("userId") },
                        .{ "title", h.vstr("User Id") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Instabox user ID.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("waitlist") },
                        .{ "title", h.vstr("Waitlist") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("The account's place in the line invite codes go out from and its referral link (docs/invites.md, \"Referrals\").") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("webhooksEnabled") },
                        .{ "title", h.vstr("Webhooks Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This server offers org webhooks (docs/webhooks.md).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("workspaces") },
                        .{ "title", h.vstr("Workspaces") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`).") },
                    }),
                }) },
                .{ "name", h.vstr("me") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/me") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("me") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("me"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.omap() },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("orgId") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "member", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("When they joined.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("email") },
                        .{ "title", h.vstr("Email") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Verified email, when available.") },
                        .{ "format", h.vstr("email") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("login") },
                        .{ "title", h.vstr("Login") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("role") },
                        .{ "title", h.vstr("Role") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("userId") },
                        .{ "title", h.vstr("User Id") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("int64") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("member") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/members") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("members") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("members"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.members`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/members/{userId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("members") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("members"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "userId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("userId") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/members/{userId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("members") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("members"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "userId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("userId") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "oom_claim", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("anonRssBytes") },
                        .{ "title", h.vstr("Anon Rss Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The anonymous part of rssBytes.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("at") },
                        .{ "title", h.vstr("At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("When it was killed (to about a second).") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("bootId") },
                        .{ "title", h.vstr("Boot Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cgroup") },
                        .{ "title", h.vstr("Cgroup") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("pid") },
                        .{ "title", h.vstr("Pid") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("process") },
                        .{ "title", h.vstr("Process") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("rssBytes") },
                        .{ "title", h.vstr("Rss Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Its resident memory when it was killed (anonymous, file and shared).") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("uid") },
                        .{ "title", h.vstr("Uid") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The killed process's user ID, when the kernel logged it.") },
                    }),
                }) },
                .{ "name", h.vstr("oom_claim") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/oom/claim") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("oom") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("claim") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("oom"),
                                    h.vstr("claim"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.jo(&.{
                                        .{ "bootId", h.vstr("`reqdata.boot_id`") },
                                        .{ "cgroup", h.vstr("`reqdata.cgroup`") },
                                    }) },
                                    .{ "res", h.vstr("`body.oomKill`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                    .{ "area", h.vstr("$.main.kit.area.oom") },
                }) },
            }) },
            .{ "operation", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("error") },
                        .{ "title", h.vstr("Error") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("forkInherited") },
                        .{ "title", h.vstr("Fork Inherited") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("forkMade") },
                        .{ "title", h.vstr("Fork Made") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machine") },
                        .{ "title", h.vstr("Machine") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("The sandbox as it is when `GET /v1/operations/{id}` is read.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("phase") },
                        .{ "title", h.vstr("Phase") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Free text progress, e.g.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("scheduledAt") },
                        .{ "title", h.vstr("Scheduled At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("state") },
                        .{ "title", h.vstr("State") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`succeeded` and `failed` are terminal.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("trigger") },
                        .{ "title", h.vstr("Trigger") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("twin") },
                        .{ "title", h.vstr("Twin") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("type") },
                        .{ "title", h.vstr("Type") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("operation") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/operations/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("operations") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("operations"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("wait") },
                                            .{ "orig", h.vstr("wait") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("25s") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("machineId") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "org", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("allowedSpecs") },
                        .{ "title", h.vstr("Allowed Specs") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("billing") },
                        .{ "title", h.vstr("Billing") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("The org's Stripe subscription (docs/pricing.md); absent when it never had one.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cardMissingAt") },
                        .{ "title", h.vstr("Card Missing At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Set while a workspace has no card on file.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("disabledAt") },
                        .{ "title", h.vstr("Disabled At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out).") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("kind") },
                        .{ "title", h.vstr("Kind") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("limits") },
                        .{ "title", h.vstr("Limits") },
                        .{ "type", h.vstr("`$OBJECT`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("personal") },
                        .{ "title", h.vstr("Personal") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`kind` is `personal`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("purgeAt") },
                        .{ "title", h.vstr("Purge At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Set on a disabled workspace: when its sandboxes and snapshots are deleted.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("role") },
                        .{ "title", h.vstr("Role") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Your role in the org.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("tier") },
                        .{ "title", h.vstr("Tier") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("usage") },
                        .{ "title", h.vstr("Usage") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a…") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("org") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.orgs`") },
                                }) },
                                .{ "args", h.omap() },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("period") },
                                            .{ "orig", h.vstr("period") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/v1/orgs/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "port", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("access") },
                        .{ "title", h.vstr("Access") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("`public`: anyone with the URL.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("address") },
                        .{ "title", h.vstr("Address") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("`tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$NULL`") },
                        .{ "short", h.vstr("Always null (public ports do not expire); kept for older in-guest instabox-port agents.") },
                        .{ "deprecated", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The publication's ID; a new one after an unpublish, an access change or a token rotation.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Omitted: the current name, or \"Port N\" for a new port.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("port") },
                        .{ "title", h.vstr("Port") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("protocol") },
                        .{ "title", h.vstr("Protocol") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("`http`: an HTTPS URL.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("rotateToken") },
                        .{ "title", h.vstr("Rotate Token") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("With a private port: a new token, returned in the response; connections that used the old one close.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("token") },
                        .{ "title", h.vstr("Token") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("A private port's token (`ibp_...`), only in the publish response that created or rotated it.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("tokenUrl") },
                        .{ "title", h.vstr("Token Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("`url` with `?_token=<token>`: the link to share.") },
                        .{ "format", h.vstr("uri") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("url") },
                        .{ "title", h.vstr("Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`.") },
                        .{ "format", h.vstr("uri") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("port") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/ports") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("ports") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("ports"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/ports") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("ports") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("ports"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.ports`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/ports") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("ports") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("ports"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.ports`") },
                                }) },
                                .{ "args", h.omap() },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/machines/{id}/ports/{port}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("ports") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("ports"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                        .{ "port", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("port") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "process", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("command") },
                        .{ "title", h.vstr("Command") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The full command line.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cpuPercent") },
                        .{ "title", h.vstr("Cpu Percent") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("elapsedSeconds") },
                        .{ "title", h.vstr("Elapsed Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("memPercent") },
                        .{ "title", h.vstr("Mem Percent") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("pid") },
                        .{ "title", h.vstr("Pid") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("ppid") },
                        .{ "title", h.vstr("Ppid") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("user") },
                        .{ "title", h.vstr("User") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                }) },
                .{ "name", h.vstr("process") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/processes") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("processes") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("processes"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.processes`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("all") },
                                            .{ "orig", h.vstr("all") },
                                            .{ "type", h.vstr("`$BOOLEAN`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "secret", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("delivery") },
                        .{ "title", h.vstr("Delivery") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("hosts") },
                        .{ "title", h.vstr("Hosts") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Stable identity retained by replacements; deletion and recreation makes a new ID.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A unique environment variable name within an org.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("size") },
                        .{ "title", h.vstr("Size") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Raw value size in bytes.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("value") },
                        .{ "title", h.vstr("Value") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("UTF-8 text without NUL, at most 65536 bytes.") },
                        .{ "writeOnly", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("version") },
                        .{ "title", h.vstr("Version") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("secret") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/secrets") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("secrets") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("secrets"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.items`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/secrets/{name}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("secrets") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("secrets"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "name", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("name") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PUT") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/secrets/{name}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("secrets") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("secrets"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "name", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("name") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "secret_import", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("delivery") },
                        .{ "title", h.vstr("Delivery") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("hosts") },
                        .{ "title", h.vstr("Hosts") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("items") },
                        .{ "title", h.vstr("Items") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("values") },
                        .{ "title", h.vstr("Values") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$OBJECT`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Names and values to replace atomically; omitted names stay unchanged.") },
                    }),
                }) },
                .{ "name", h.vstr("secret_import") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/secrets/import") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("secrets") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("import") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("secrets"),
                                    h.vstr("import"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.secret") },
                                .{ "kind", h.vstr("segment") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "snapshot", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("dataSizeBytes") },
                        .{ "title", h.vstr("Data Size Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("defaultSpec") },
                        .{ "title", h.vstr("Default Spec") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the…") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "title", h.vstr("Description") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("error") },
                        .{ "title", h.vstr("Error") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Why a `failed` snapshot failed.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("exclusiveBytes") },
                        .{ "title", h.vstr("Exclusive Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("No longer computed; servers leave it out.") },
                        .{ "deprecated", h.vbool(true) },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("forFork") },
                        .{ "title", h.vstr("For Fork") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Saved to fork its source (`instabox fork`, when the native fork cannot run).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("guestUser") },
                        .{ "title", h.vstr("Guest User") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`sn_...` (`im_...` for older snapshots).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Unique among the org's live snapshots.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The org the snapshot belongs to (its source sandbox's).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("publishedAt") },
                        .{ "title", h.vstr("Published At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When the visibility became community or official.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("publisherLogin") },
                        .{ "title", h.vstr("Publisher Login") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Who shared or published it.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("rootOnly") },
                        .{ "title", h.vstr("Root Only") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Save the system files only, not the storage (`/data`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("rootSizeBytes") },
                        .{ "title", h.vstr("Root Size Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("sizeLocked") },
                        .{ "title", h.vstr("Size Locked") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("sourceMachineId") },
                        .{ "title", h.vstr("Source Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("sourceSnapshotSeq") },
                        .{ "title", h.vstr("Source Snapshot Seq") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("status") },
                        .{ "title", h.vstr("Status") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("`ready` can be used.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("template") },
                        .{ "title", h.vstr("Template") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("visibility") },
                        .{ "title", h.vstr("Visibility") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates).") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("snapshot") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/snapshots") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("snapshots") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("snapshots"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("idempotency_key"),
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/snapshots") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("snapshots") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("snapshots"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.snapshots`") },
                                }) },
                                .{ "args", h.omap() },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/snapshots/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("snapshots") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("snapshots"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/snapshots/{id}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("snapshots") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("snapshots"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "header", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("idempotency_key") },
                                            .{ "orig", h.vstr("Idempotency-Key") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("x_confirm_delete") },
                                            .{ "orig", h.vstr("X-Confirm-Delete") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("header") },
                                        }),
                                    }) },
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("idempotency_key"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("field") },
                                .{ "via", h.vstr("orgId") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "ssh_token", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("background") },
                        .{ "title", h.vstr("Background") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("True for a background token.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("backgroundActive") },
                        .{ "title", h.vstr("Background Active") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("command") },
                        .{ "title", h.vstr("Command") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("`ssh -p <port> <token>@<host>` (without `-p` on port 22).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "list", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Absent: the token does not expire (`noExpiry`).") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("host") },
                        .{ "title", h.vstr("Host") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("hostKeyFingerprint") },
                        .{ "title", h.vstr("Host Key Fingerprint") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Connection ID (`cn_…`) of the token's grant.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machineId") },
                        .{ "title", h.vstr("Machine Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("moshCommand") },
                        .{ "title", h.vstr("Mosh Command") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The same login with mosh: `mosh --ssh=\"ssh -p <port>\" <token>@<host>` (`mosh <token>@<host>` on port 22).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("noExpiry") },
                        .{ "title", h.vstr("No Expiry") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("A token that works until it is revoked: the reply has no `expiresAt`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("port") },
                        .{ "title", h.vstr("Port") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$INTEGER`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("revokedAt") },
                        .{ "title", h.vstr("Revoked At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("token") },
                        .{ "title", h.vstr("Token") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "req", h.vbool(true) },
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "short", h.vstr("`ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("ttlSeconds") },
                        .{ "title", h.vstr("Ttl Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("Default 604800 (7 days), max 2592000 (30 days).") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("ssh_token") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/ssh-tokens") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("ssh-tokens") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("ssh-tokens"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/machines/{id}/ssh-tokens") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("ssh-tokens") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("ssh-tokens"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.tokens`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/machines/{id}/ssh-tokens/{tokenID}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("ssh-tokens") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("ssh-tokens"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                        .{ "tokenID", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("tokenID") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "template", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("arch") },
                        .{ "title", h.vstr("Arch") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("capabilities") },
                        .{ "title", h.vstr("Capabilities") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("`identity-reset`: its sandboxes can be snapshotted.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("creatable") },
                        .{ "title", h.vstr("Creatable") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("default") },
                        .{ "title", h.vstr("Default") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("defaultSpec") },
                        .{ "title", h.vstr("Default Spec") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A sandbox's size.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "title", h.vstr("Description") },
                        .{ "type", h.vstr("`$STRING`") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("digest") },
                        .{ "title", h.vstr("Digest") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("sha256:<rootfs sha>") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpu") },
                        .{ "title", h.vstr("Gpu") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuMode") },
                        .{ "title", h.vstr("Gpu Mode") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuTypes") },
                        .{ "title", h.vstr("Gpu Types") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("On a GPU template, the GPU types a create from it may ask for.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("hidden") },
                        .{ "title", h.vstr("Hidden") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This template is no longer offered for new sandboxes: a create naming it is refused.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("kernel") },
                        .{ "title", h.vstr("Kernel") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("latest") },
                        .{ "title", h.vstr("Latest") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("minimumLease") },
                        .{ "title", h.vstr("Minimum Lease") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("os") },
                        .{ "title", h.vstr("Os") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The template's guest OS.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("ownSize") },
                        .{ "title", h.vstr("Own Size") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("pool") },
                        .{ "title", h.vstr("Pool") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("preboot") },
                        .{ "title", h.vstr("Preboot") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("prebootSpecs") },
                        .{ "title", h.vstr("Preboot Specs") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("The sizes `preboot` applies to.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("restricted") },
                        .{ "title", h.vstr("Restricted") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("runtime") },
                        .{ "title", h.vstr("Runtime") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "short", h.vstr("Software baked into the template, e.g.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("sizes") },
                        .{ "title", h.vstr("Sizes") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "short", h.vstr("A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("staged") },
                        .{ "title", h.vstr("Staged") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("A new version on its way to the hosts: a create may name it with `templateVersion`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("version") },
                        .{ "title", h.vstr("Version") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("template") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/templates") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("templates") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("templates"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.templates`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("orgId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "upload_url", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("expiresAt") },
                        .{ "title", h.vstr("Expires At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("expiresInSeconds") },
                        .{ "title", h.vstr("Expires In Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("Lifetime; default 900.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("maxBytes") },
                        .{ "title", h.vstr("Max Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The largest body the URL takes (5 GiB).") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("method") },
                        .{ "title", h.vstr("Method") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("mode") },
                        .{ "title", h.vstr("Mode") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Octal permissions, for example 0755 (default an existing file's, else 0644).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("parents") },
                        .{ "title", h.vstr("Parents") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "short", h.vstr("Create missing parent directories.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("path") },
                        .{ "title", h.vstr("Path") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Absolute path of the file to write.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("url") },
                        .{ "title", h.vstr("Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("PUT the file's raw bytes here; it carries its own credential.") },
                    }),
                }) },
                .{ "name", h.vstr("upload_url") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/machines/{id}/files/upload-url") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("machine_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("files") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("upload-url") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("machines"),
                                    h.vstr("{machine_id}"),
                                    h.vstr("files"),
                                    h.vstr("upload-url"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("machine_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("machine_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("machine_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.machine") },
                                .{ "kind", h.vstr("param") },
                            }),
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.file") },
                                .{ "kind", h.vstr("segment") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "usage", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("allocatedDiskGiB") },
                        .{ "title", h.vstr("Allocated Disk Gi B") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("computedAt") },
                        .{ "title", h.vstr("Computed At") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("cost") },
                        .{ "title", h.vstr("Cost") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit…") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("exclusiveBytes") },
                        .{ "title", h.vstr("Exclusive Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("No longer computed: always 0.") },
                        .{ "deprecated", h.vbool(true) },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("images") },
                        .{ "title", h.vstr("Images") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Deprecated: `snapshots` (same value).") },
                        .{ "deprecated", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("limits") },
                        .{ "title", h.vstr("Limits") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Your limits.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("logicalBytes") },
                        .{ "title", h.vstr("Logical Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated).") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("machines") },
                        .{ "title", h.vstr("Machines") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Your sandboxes, in any state.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("org") },
                        .{ "title", h.vstr("Org") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("snapshots") },
                        .{ "title", h.vstr("Snapshots") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Your snapshots.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("storage") },
                        .{ "title", h.vstr("Storage") },
                        .{ "type", h.vstr("`$ANY`") },
                        .{ "short", h.vstr("storedBytes by sandbox, from the same measurement (no longer updated).") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("storedBytes") },
                        .{ "title", h.vstr("Stored Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`.") },
                        .{ "format", h.vstr("int64") },
                    }),
                }) },
                .{ "name", h.vstr("usage") },
                .{ "op", h.jo(&.{
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/usage") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("usage") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("usage"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org") },
                                            .{ "orig", h.vstr("org") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.olist() },
                }) },
            }) },
            .{ "usage_machine", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("computeUSD") },
                        .{ "title", h.vstr("Compute Usd") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("deletedAt") },
                        .{ "title", h.vstr("Deleted At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("When the sandbox was deleted; absent for a live one.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("diskGiBSeconds") },
                        .{ "title", h.vstr("Disk Gi B Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Disk (`/data`) size times the seconds the sandbox existed at that size in the window.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("diskUSD") },
                        .{ "title", h.vstr("Disk Usd") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("egressBytes") },
                        .{ "title", h.vstr("Egress Bytes") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("egressUSD") },
                        .{ "title", h.vstr("Egress Usd") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("free") },
                        .{ "title", h.vstr("Free") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("A free sandbox; its compute, disk and egress are not billed.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuSeconds") },
                        .{ "title", h.vstr("Gpu Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("GPUs times running seconds in the window; absent without GPUs.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuType") },
                        .{ "title", h.vstr("Gpu Type") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Their GPU type; absent without one.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpuUSD") },
                        .{ "title", h.vstr("Gpu Usd") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "short", h.vstr("Its GPU time at the type's price per GPU-hour; absent without GPUs.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("gpus") },
                        .{ "title", h.vstr("Gpus") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "short", h.vstr("The sandbox's GPUs; absent without one.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("memGiBSeconds") },
                        .{ "title", h.vstr("Mem Gi B Seconds") },
                        .{ "type", h.vstr("`$NUMBER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Memory GiB times running seconds.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("metadata") },
                        .{ "title", h.vstr("Metadata") },
                        .{ "type", h.vstr("`$OBJECT`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The sandbox's metadata; `{}` without any.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("name") },
                        .{ "title", h.vstr("Name") },
                        .{ "type", h.ja(&.{
                            h.vstr("`$ONE`"),
                            h.ja(&.{
                                h.vstr("`$STRING`"),
                                h.vstr("`$NULL`"),
                            }),
                        }) },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("The sandbox's name; null for a sandbox since moved to another workspace.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("runningSeconds") },
                        .{ "title", h.vstr("Running Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("Seconds the sandbox was running in the window.") },
                        .{ "format", h.vstr("int64") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("vcpuSeconds") },
                        .{ "title", h.vstr("Vcpu Seconds") },
                        .{ "type", h.vstr("`$INTEGER`") },
                        .{ "req", h.vbool(true) },
                        .{ "short", h.vstr("vCPUs times running seconds.") },
                        .{ "format", h.vstr("int64") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("usage_machine") },
                .{ "op", h.jo(&.{
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/usage/machines") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("usage") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("machines") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("usage"),
                                    h.vstr("machines"),
                                }) },
                                .{ "rename", h.omap() },
                                .{ "transform", h.jo(&.{
                                    .{ "page", h.jo(&.{
                                        .{ "total", h.vstr("`body.total`") },
                                    }) },
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.machines`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "query", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("from") },
                                            .{ "orig", h.vstr("from") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("limit") },
                                            .{ "orig", h.vstr("limit") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(20) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("metadata") },
                                            .{ "orig", h.vstr("metadata") },
                                            .{ "type", h.vstr("`$ARRAY`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "field", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("offset") },
                                            .{ "orig", h.vstr("offset") },
                                            .{ "type", h.vstr("`$INTEGER`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vnum(0) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("order") },
                                            .{ "orig", h.vstr("order") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("desc") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org") },
                                            .{ "orig", h.vstr("org") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("q") },
                                            .{ "orig", h.vstr("q") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("sort") },
                                            .{ "orig", h.vstr("sort") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                            .{ "example", h.vstr("computeUSD") },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("to") },
                                            .{ "orig", h.vstr("to") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("query") },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.omap() },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.usage") },
                                .{ "kind", h.vstr("segment") },
                            }),
                        }),
                    }) },
                }) },
            }) },
            .{ "webhook", h.jo(&.{
                .{ "fields", h.ja(&.{
                    h.jo(&.{
                        .{ "name", h.vstr("createdAt") },
                        .{ "title", h.vstr("Created At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("description") },
                        .{ "title", h.vstr("Description") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("disabledReason") },
                        .{ "title", h.vstr("Disabled Reason") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("Why the server disabled it: every attempt failed for 5 days.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("enabled") },
                        .{ "title", h.vstr("Enabled") },
                        .{ "type", h.vstr("`$BOOLEAN`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "create", h.jo(&.{
                                .{ "type", h.vstr("`$BOOLEAN`") },
                            }) },
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$BOOLEAN`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("events") },
                        .{ "title", h.vstr("Events") },
                        .{ "type", h.vstr("`$ARRAY`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$ARRAY`") },
                            }) },
                        }) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("failingSince") },
                        .{ "title", h.vstr("Failing Since") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The first failed attempt since the last success.") },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("id") },
                        .{ "title", h.vstr("Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("orgId") },
                        .{ "title", h.vstr("Org Id") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("secret") },
                        .{ "title", h.vstr("Secret") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "short", h.vstr("The signing secret (`whsec_` + base64 key), only in the responses of create and rotate.") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("updatedAt") },
                        .{ "title", h.vstr("Updated At") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "format", h.vstr("date-time") },
                    }),
                    h.jo(&.{
                        .{ "name", h.vstr("url") },
                        .{ "title", h.vstr("Url") },
                        .{ "type", h.vstr("`$STRING`") },
                        .{ "req", h.vbool(true) },
                        .{ "op", h.jo(&.{
                            .{ "update", h.jo(&.{
                                .{ "type", h.vstr("`$STRING`") },
                            }) },
                        }) },
                        .{ "format", h.vstr("uri") },
                    }),
                }) },
                .{ "id", h.jo(&.{
                    .{ "field", h.vstr("id") },
                    .{ "name", h.vstr("id") },
                }) },
                .{ "name", h.vstr("webhook") },
                .{ "op", h.jo(&.{
                    .{ "create", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("create") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks/{webhookId}/rotate") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("rotate") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                    h.vstr("rotate"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "webhookId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhookId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("rotate") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks/{webhookId}/test") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("test") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                    h.vstr("test"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "webhookId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhookId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "$action", h.vstr("test") },
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("POST") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "list", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("list") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body.items`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "load", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("load") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("GET") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks/{webhookId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "webhookId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhookId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                    .{ "remove", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("remove") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("DELETE") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks/{webhookId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "webhookId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhookId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                            }),
                        }) },
                    }) },
                    .{ "update", h.jo(&.{
                        .{ "input", h.vstr("data") },
                        .{ "name", h.vstr("update") },
                        .{ "points", h.ja(&.{
                            h.jo(&.{
                                .{ "kind", h.vstr("http") },
                                .{ "method", h.vstr("PATCH") },
                                .{ "orig", h.vstr("/v1/orgs/{id}/webhooks/{webhookId}") },
                                .{ "segments", h.ja(&.{
                                    h.jo(&.{
                                        .{ "lit", h.vstr("v1") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("orgs") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("org_id") },
                                    }),
                                    h.jo(&.{
                                        .{ "lit", h.vstr("webhooks") },
                                    }),
                                    h.jo(&.{
                                        .{ "var", h.vstr("id") },
                                    }),
                                }) },
                                .{ "parts", h.ja(&.{
                                    h.vstr("v1"),
                                    h.vstr("orgs"),
                                    h.vstr("{org_id}"),
                                    h.vstr("webhooks"),
                                    h.vstr("{id}"),
                                }) },
                                .{ "rename", h.jo(&.{
                                    .{ "param", h.jo(&.{
                                        .{ "id", h.vstr("org_id") },
                                        .{ "webhookId", h.vstr("id") },
                                    }) },
                                }) },
                                .{ "transform", h.jo(&.{
                                    .{ "req", h.vstr("`reqdata`") },
                                    .{ "res", h.vstr("`body`") },
                                }) },
                                .{ "args", h.jo(&.{
                                    .{ "params", h.ja(&.{
                                        h.jo(&.{
                                            .{ "name", h.vstr("id") },
                                            .{ "orig", h.vstr("webhookId") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                        h.jo(&.{
                                            .{ "name", h.vstr("org_id") },
                                            .{ "orig", h.vstr("id") },
                                            .{ "type", h.vstr("`$STRING`") },
                                            .{ "kind", h.vstr("param") },
                                            .{ "reqd", h.vbool(true) },
                                        }),
                                    }) },
                                }) },
                                .{ "select", h.jo(&.{
                                    .{ "exist", h.ja(&.{
                                        h.vstr("id"),
                                        h.vstr("org_id"),
                                    }) },
                                }) },
                                .{ "credential", h.vstr("required") },
                                .{ "response", h.jo(&.{
                                    .{ "kind", h.vstr("json") },
                                    .{ "media", h.vstr("application/json") },
                                }) },
                            }),
                        }) },
                    }) },
                }) },
                .{ "relations", h.jo(&.{
                    .{ "ancestors", h.ja(&.{
                        h.ja(&.{
                            h.jo(&.{
                                .{ "entity", h.vstr("$.main.kit.entity.org") },
                                .{ "kind", h.vstr("param") },
                            }),
                        }),
                    }) },
                }) },
            }) },
        }) },
        .{ "servers", h.ja(&.{
            h.jo(&.{
                .{ "name", h.vstr("0") },
                .{ "url", h.vstr("https://api.instabox.sh") },
            }),
        }) },
        .{ "needs", h.ja(&.{
            h.vstr("apikey"),
        }) },
        .{ "schemes", h.ja(&.{
            h.jo(&.{
                .{ "name", h.vstr("bearerAuth") },
                .{ "kind", h.vstr("key") },
                .{ "credential", h.olist() },
                .{ "needs", h.ja(&.{
                    h.vstr("apikey"),
                }) },
                .{ "auth", h.jo(&.{
                    .{ "prefix", h.vstr("Bearer") },
                }) },
            }),
            h.jo(&.{
                .{ "name", h.vstr("apiKey") },
                .{ "kind", h.vstr("key") },
                .{ "credential", h.olist() },
                .{ "needs", h.ja(&.{
                    h.vstr("apikey"),
                }) },
                .{ "auth", h.jo(&.{
                    .{ "prefix", h.vstr("") },
                    .{ "in", h.vstr("header") },
                    .{ "name", h.vstr("X-API-Key") },
                }) },
            }),
            h.jo(&.{
                .{ "name", h.vstr("sessionCookie") },
                .{ "kind", h.vstr("key") },
                .{ "credential", h.olist() },
                .{ "needs", h.olist() },
                .{ "auth", h.jo(&.{
                    .{ "prefix", h.vstr("") },
                    .{ "in", h.vstr("cookie") },
                    .{ "name", h.vstr("instabox_session") },
                }) },
            }),
            h.jo(&.{
                .{ "name", h.vstr("portAgent") },
                .{ "kind", h.vstr("key") },
                .{ "credential", h.olist() },
                .{ "needs", h.ja(&.{
                    h.vstr("apikey"),
                }) },
                .{ "auth", h.jo(&.{
                    .{ "prefix", h.vstr("Bearer") },
                    .{ "in", h.vstr("header") },
                    .{ "name", h.vstr("Authorization") },
                }) },
            }),
        }) },
    });
}

// SHARED CONFIG (sdkgen rung L2).
//
// The SDK reads the config on every request and never writes to it, so one
// instance is shared by every client rather than rebuilt per client. Above the
// size threshold make_config re-parses the whole embedded JSON, so this is the
// difference between parsing the model once and once per client.
//
// Value nodes are arena-allocated and reference-stable, so the shared value is
// genuinely one structure, not a copy.
var shared_config_val: ?Value = null;

/// The process-wide config, built once on first use.
///
/// The returned Value SHARES its nodes: treat it as read-only. Callers that
/// need to mutate should use make_config, which always returns a fresh copy.
pub fn shared_config() Value {
    if (shared_config_val) |c| return c;
    const c = make_config();
    shared_config_val = c;
    return c;
}

pub fn make_feature(name: []const u8) Feature {
    if (std.mem.eql(u8, name, "audit")) return @import("../feature/audit.zig").AuditFeature.make();
    if (std.mem.eql(u8, name, "cache")) return @import("../feature/cache.zig").CacheFeature.make();
    if (std.mem.eql(u8, name, "clienttrack")) return @import("../feature/clienttrack.zig").ClienttrackFeature.make();
    if (std.mem.eql(u8, name, "cost")) return @import("../feature/cost.zig").CostFeature.make();
    if (std.mem.eql(u8, name, "debug")) return @import("../feature/debug.zig").DebugFeature.make();
    if (std.mem.eql(u8, name, "idempotency")) return @import("../feature/idempotency.zig").IdempotencyFeature.make();
    if (std.mem.eql(u8, name, "log")) return @import("../feature/log.zig").LogFeature.make();
    if (std.mem.eql(u8, name, "metrics")) return @import("../feature/metrics.zig").MetricsFeature.make();
    if (std.mem.eql(u8, name, "netsim")) return @import("../feature/netsim.zig").NetsimFeature.make();
    if (std.mem.eql(u8, name, "paging")) return @import("../feature/paging.zig").PagingFeature.make();
    if (std.mem.eql(u8, name, "proxy")) return @import("../feature/proxy.zig").ProxyFeature.make();
    if (std.mem.eql(u8, name, "ratelimit")) return @import("../feature/ratelimit.zig").RatelimitFeature.make();
    if (std.mem.eql(u8, name, "rbac")) return @import("../feature/rbac.zig").RbacFeature.make();
    if (std.mem.eql(u8, name, "retry")) return @import("../feature/retry.zig").RetryFeature.make();
    if (std.mem.eql(u8, name, "streaming")) return @import("../feature/streaming.zig").StreamingFeature.make();
    if (std.mem.eql(u8, name, "telemetry")) return @import("../feature/telemetry.zig").TelemetryFeature.make();
    if (std.mem.eql(u8, name, "test")) return @import("../feature/test.zig").TestFeature.make();
    if (std.mem.eql(u8, name, "timeout")) return @import("../feature/timeout.zig").TimeoutFeature.make();
    if (std.mem.eql(u8, name, "secrets")) return @import("../feature/secrets.zig").SecretsFeature.make();
    return @import("../feature/base.zig").BaseFeature.make();
}
