package core

import (
	"sync"
)

// MakeConfig builds a fresh, fully materialised config map. Every call
// rebuilds the whole structure, so prefer SharedConfig unless you need a
// private copy you intend to mutate.
func MakeConfig() map[string]any {
	return map[string]any{
		"main": map[string]any{
			"name": "Instabox",
			"slug": "instabox",
			"version": "0.0.1",
			"target": "go",
		},
		"feature": map[string]any{
			"debug": map[string]any{
				"options": map[string]any{
					"active": false,
					"max": 100,
					"redact": []any{
						"authorization",
						"cookie",
						"set-cookie",
						"api-key",
						"apikey",
						"x-api-key",
						"idempotency-key",
					},
					"trace": false,
				},
				"optspec": map[string]any{
					"now": "`$FUNCTION`",
					"onEntry": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "none",
			},
			"idempotency": map[string]any{
				"options": map[string]any{
					"active": false,
					"header": "Idempotency-Key",
					"methods": []any{
						"POST",
						"PUT",
						"PATCH",
						"DELETE",
					},
					"ops": []any{
						"create",
						"update",
						"remove",
					},
				},
				"optspec": map[string]any{
					"keygen": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "none",
			},
			"metrics": map[string]any{
				"options": map[string]any{
					"active": false,
				},
				"optspec": map[string]any{
					"now": "`$FUNCTION`",
					"sink": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "none",
			},
			"paging": map[string]any{
				"options": map[string]any{
					"active": false,
					"afterVar": "after",
					"cursorParam": "cursor",
					"firstVar": "first",
					"limitParam": "limit",
					"next": "auto",
					"pageParam": "page",
					"startPage": 1,
				},
				"optspec": map[string]any{
					"limit": "`$NUMBER`",
					"ops": "`$LIST`",
				},
				"strict": true,
				"transport": "none",
			},
			"ratelimit": map[string]any{
				"options": map[string]any{
					"active": false,
					"rate": 5,
				},
				"optspec": map[string]any{
					"burst": "`$NUMBER`",
					"now": "`$FUNCTION`",
					"sleep": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "wrap",
			},
			"retry": map[string]any{
				"options": map[string]any{
					"active": false,
					"factor": 2,
					"maxDelay": 2000,
					"minDelay": 50,
					"retries": 2,
					"statuses": []any{
						408,
						425,
						429,
						500,
						502,
						503,
						504,
					},
				},
				"optspec": map[string]any{
					"jitter": "`$BOOLEAN`",
					"sleep": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "wrap",
			},
			"secrets": map[string]any{
				"options": map[string]any{
					"active": false,
					"cache": true,
					"exchange": map[string]any{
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
						"statuses": []any{
							401,
						},
						"url": "",
					},
					"name": "apikey",
					"providers": []any{},
				},
				"optspec": map[string]any{
					"exchange": map[string]any{
						"`$OPEN`": true,
						"url": []any{
							"`$NOF`",
							map[string]any{
								"min": 1,
							},
							[]any{
								"`$EXACT`",
								"",
							},
							[]any{
								"`$LIKE`",
								"^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]",
							},
							"`$NIL`",
						},
					},
				},
				"strict": true,
				"transport": "wrap",
			},
			"test": map[string]any{
				"options": map[string]any{
					"active": false,
				},
				"optspec": map[string]any{
					"binary": "`$MAP`",
					"entity": "`$MAP`",
					"net": "`$MAP`",
				},
				"strict": true,
				"transport": "base",
			},
			"timeout": map[string]any{
				"options": map[string]any{
					"active": false,
					"ms": 30000,
				},
				"optspec": map[string]any{
					"clearTimer": "`$FUNCTION`",
					"now": "`$FUNCTION`",
					"setTimer": "`$FUNCTION`",
				},
				"strict": true,
				"transport": "wrap",
			},
		},
		"options": map[string]any{
			"base": "https://api.instabox.sh",
			"auth": map[string]any{
				"prefix": "Bearer",
			},
			"headers": map[string]any{
				"content-type": "application/json",
			},
			"entity": map[string]any{
				"activity_lease": map[string]any{},
				"app": map[string]any{},
				"app_template": map[string]any{},
				"delivery": map[string]any{},
				"exec_history_entry": map[string]any{},
				"export": map[string]any{},
				"export_source": map[string]any{},
				"feedback_report": map[string]any{},
				"file": map[string]any{},
				"github_job": map[string]any{},
				"github_job_stat": map[string]any{},
				"gpu_queue": map[string]any{},
				"identity": map[string]any{},
				"invite": map[string]any{},
				"invite_code": map[string]any{},
				"mac_queue": map[string]any{},
				"machine": map[string]any{},
				"machine_identity": map[string]any{},
				"machine_log": map[string]any{},
				"machine_metric": map[string]any{},
				"machine_secret": map[string]any{},
				"machine_vault": map[string]any{},
				"me": map[string]any{},
				"member": map[string]any{},
				"oom_claim": map[string]any{},
				"operation": map[string]any{},
				"org": map[string]any{},
				"port": map[string]any{},
				"process": map[string]any{},
				"secret": map[string]any{},
				"secret_import": map[string]any{},
				"snapshot": map[string]any{},
				"ssh_token": map[string]any{},
				"template": map[string]any{},
				"upload_url": map[string]any{},
				"usage": map[string]any{},
				"usage_machine": map[string]any{},
				"webhook": map[string]any{},
			},
		},
		"entity": map[string]any{
			"activity_lease": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "ttlSeconds",
						"title": "Ttl Seconds",
						"type": "`$INTEGER`",
						"short": "30-3600 seconds; 0 or absent uses 300.",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "activity_lease",
				"op": map[string]any{
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/machines/{id}/activity-leases/{leaseID}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "activity-leases",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"activity-leases",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
										"leaseID": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "leaseID",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"machine_id",
									},
								},
								"credential": "required",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PUT",
								"orig": "/v1/machines/{id}/activity-leases/{leaseID}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "activity-leases",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"activity-leases",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
										"leaseID": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "leaseID",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"app": map[string]any{
				"fields": []any{},
				"name": "app",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/app",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "app",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"app",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"app_template": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "authorGithub",
						"title": "Author Github",
						"type": "`$STRING`",
						"format": "uri",
					},
					map[string]any{
						"name": "authors",
						"title": "Authors",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "availableGpu",
						"title": "Available Gpu",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "extras",
						"title": "Extras",
						"type": "`$ARRAY`",
					},
					map[string]any{
						"name": "gpus",
						"title": "Gpus",
						"type": "`$ARRAY`",
						"req": true,
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "installCount",
						"title": "Install Count",
						"type": "`$INTEGER`",
						"format": "int64",
					},
					map[string]any{
						"name": "installScope",
						"title": "Install Scope",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "kind",
						"title": "Kind",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "recipeUrl",
						"title": "Recipe Url",
						"type": "`$STRING`",
						"format": "uri",
					},
					map[string]any{
						"name": "title",
						"title": "Title",
						"type": "`$STRING`",
						"req": true,
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "app_template",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/app-templates",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "app-templates",
									},
								},
								"parts": []any{
									"v1",
									"app-templates",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"query": []any{
										map[string]any{
											"name": "available_for",
											"orig": "availableFor",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "org",
											"orig": "org",
											"type": "`$STRING`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"delivery": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "attemptLog",
						"title": "Attempt Log",
						"type": "`$ARRAY`",
						"req": true,
					},
					map[string]any{
						"name": "attempts",
						"title": "Attempts",
						"type": "`$INTEGER`",
						"req": true,
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "eventId",
						"title": "Event Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "eventType",
						"title": "Event Type",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "lastAttemptAt",
						"title": "Last Attempt At",
						"type": "`$STRING`",
						"format": "date-time",
					},
					map[string]any{
						"name": "lastError",
						"title": "Last Error",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "lastStatus",
						"title": "Last Status",
						"type": "`$INTEGER`",
					},
					map[string]any{
						"name": "nextAttemptAt",
						"title": "Next Attempt At",
						"type": "`$STRING`",
						"short": "Pending only.",
						"format": "date-time",
					},
					map[string]any{
						"name": "payload",
						"title": "Payload",
						"type": "`$OBJECT`",
						"req": true,
						"short": "The body of every webhook request.",
					},
					map[string]any{
						"name": "retryable",
						"title": "Retryable",
						"type": "`$BOOLEAN`",
						"req": true,
						"short": "Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise).",
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"req": true,
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "delivery",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/webhooks/{webhookId}/deliveries",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "webhook_id",
									},
									map[string]any{
										"lit": "deliveries",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
									"{webhook_id}",
									"deliveries",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"webhookId": "webhook_id",
									},
								},
								"transform": map[string]any{
									"page": map[string]any{
										"cursor": "`body.nextCursor`",
									},
									"req": "`reqdata`",
									"res": "`body.items`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "webhook_id",
											"orig": "webhookId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "cursor",
											"orig": "cursor",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 20,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
										"webhook_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "webhook_id",
									},
									map[string]any{
										"lit": "deliveries",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "retry",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
									"{webhook_id}",
									"deliveries",
									"{id}",
									"retry",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"deliveryId": "id",
										"id": "org_id",
										"webhookId": "webhook_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "deliveryId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "webhook_id",
											"orig": "webhookId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "retry",
									"exist": []any{
										"id",
										"org_id",
										"webhook_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
							map[string]any{
								"entity": "$.main.kit.entity.webhook",
								"kind": "param",
							},
						},
					},
				},
			},
			"exec_history_entry": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "command",
						"title": "Command",
						"type": "`$STRING`",
						"req": true,
						"short": "The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes.",
					},
					map[string]any{
						"name": "cwd",
						"title": "Cwd",
						"type": "`$STRING`",
						"short": "The request's `cwd` (absent: HOME).",
					},
					map[string]any{
						"name": "durationMs",
						"title": "Duration Ms",
						"type": "`$INTEGER`",
						"req": true,
						"format": "int64",
					},
					map[string]any{
						"name": "endedAt",
						"title": "Ended At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "exitCode",
						"title": "Exit Code",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
						"short": "Command ID (`ex_…`).",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "outputTruncated",
						"title": "Output Truncated",
						"type": "`$BOOLEAN`",
						"req": true,
						"short": "The stored output is cut: the history keeps the first 64 KiB of each stream.",
					},
					map[string]any{
						"name": "signal",
						"title": "Signal",
						"type": "`$STRING`",
						"short": "The signal that killed the command, as the sandbox named it (absent otherwise).",
					},
					map[string]any{
						"name": "startedAt",
						"title": "Started At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "status",
						"title": "Status",
						"type": "`$STRING`",
						"req": true,
						"short": "How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the…",
					},
					map[string]any{
						"name": "stderr",
						"title": "Stderr",
						"type": "`$STRING`",
						"short": "The stored stderr (`GET /v1/machines/{id}/history/{execId}` only).",
					},
					map[string]any{
						"name": "stderrBytes",
						"title": "Stderr Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Size of the stored stderr.",
					},
					map[string]any{
						"name": "stdout",
						"title": "Stdout",
						"type": "`$STRING`",
						"short": "The stored stdout (`GET /v1/machines/{id}/history/{execId}` only).",
					},
					map[string]any{
						"name": "stdoutBytes",
						"title": "Stdout Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Size of the stored stdout.",
					},
					map[string]any{
						"name": "streamed",
						"title": "Streamed",
						"type": "`$BOOLEAN`",
						"req": true,
						"short": "The client streamed the output (`Accept: text/event-stream`).",
					},
					map[string]any{
						"name": "timedOut",
						"title": "Timed Out",
						"type": "`$BOOLEAN`",
						"req": true,
					},
					map[string]any{
						"name": "truncated",
						"title": "Truncated",
						"type": "`$BOOLEAN`",
						"req": true,
						"short": "The exec's result had its output cut at 1 MiB per stream (never for a streamed exec).",
					},
					map[string]any{
						"name": "userId",
						"title": "User Id",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The account that ran it.",
						"format": "int64",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "exec_history_entry",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/history",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "history",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"history",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"page": map[string]any{
										"cursor": "`body.nextCursor`",
									},
									"req": "`reqdata`",
									"res": "`body.commands`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "cursor",
											"orig": "cursor",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/history/{execId}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "history",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"history",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"execId": "id",
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "execId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"export": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "bytes",
						"title": "Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The archive's size, once ready.",
						"format": "int64",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "error",
						"title": "Error",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$STRING`",
						"short": "When a ready archive is deleted, 7 days after it was built and never after the workspace's data.",
						"format": "date-time",
					},
					map[string]any{
						"name": "fileName",
						"title": "File Name",
						"type": "`$STRING`",
						"req": true,
						"short": "The archive's download name: `<name>-data-<date>.tar.gz`.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
						"short": "`exp_...`",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
						"short": "The sandbox's or snapshot's name when the export was asked for.",
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "readyAt",
						"title": "Ready At",
						"type": "`$STRING`",
						"format": "date-time",
					},
					map[string]any{
						"name": "requestedBy",
						"title": "Requested By",
						"type": "`$INTEGER`",
						"format": "int64",
					},
					map[string]any{
						"name": "savedAt",
						"title": "Saved At",
						"type": "`$STRING`",
						"short": "When the disk was saved: the sandbox's last stop or pause, or the snapshot.",
						"format": "date-time",
					},
					map[string]any{
						"name": "sha256",
						"title": "Sha256",
						"type": "`$STRING`",
						"short": "The archive's SHA-256 (hex), once ready; also its download ETag.",
					},
					map[string]any{
						"name": "snapshotId",
						"title": "Snapshot Id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "status",
						"title": "Status",
						"type": "`$STRING`",
						"req": true,
						"short": "`ready`: download it.",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "export",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/exports",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "exports",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"exports",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/exports/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "exports",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"exports",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/exports/{id}/download",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "exports",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "download",
									},
								},
								"parts": []any{
									"v1",
									"exports",
									"{id}",
									"download",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "download",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"binary": true,
									"kind": "raw",
									"media": "application/gzip",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "field",
								"via": "machineId",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.snapshot",
								"kind": "field",
								"via": "snapshotId",
							},
						},
					},
				},
			},
			"export_source": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "dataSizeBytes",
						"title": "Data Size Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The size of its `/data` disk.",
						"format": "int64",
					},
					map[string]any{
						"name": "export",
						"title": "Export",
						"type": "`$OBJECT`",
						"short": "A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled.",
					},
					map[string]any{
						"name": "exportable",
						"title": "Exportable",
						"type": "`$BOOLEAN`",
						"short": "True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "kind",
						"title": "Kind",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "export_source",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/exports",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "exports",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"exports",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.sources`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
					},
				},
			},
			"feedback_report": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "area",
						"title": "Area",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "client_version",
						"title": "Client Version",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "command",
						"title": "Command",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "component",
						"title": "Component",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "detail",
						"title": "Detail",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "doc_ref",
						"title": "Doc Ref",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "error",
						"title": "Error",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "expected",
						"title": "Expected",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "os",
						"title": "Os",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "sandbox",
						"title": "Sandbox",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "severity",
						"title": "Severity",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "status",
						"title": "Status",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "ticket",
						"title": "Ticket",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "title",
						"title": "Title",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "type",
						"title": "Type",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "workaround",
						"title": "Workaround",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "feedback_report",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/feedback",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "feedback",
									},
								},
								"parts": []any{
									"v1",
									"feedback",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"file": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "binary",
						"title": "Binary",
						"type": "`$BOOLEAN`",
						"short": "The file is not UTF-8 text; content is empty.",
					},
					map[string]any{
						"name": "content",
						"title": "Content",
						"type": "`$STRING`",
						"short": "A text file's content (UTF-8).",
					},
					map[string]any{
						"name": "created",
						"title": "Created",
						"type": "`$BOOLEAN`",
						"op": map[string]any{
							"update": map[string]any{
								"req": true,
								"type": "`$BOOLEAN`",
							},
						},
						"short": "The file is new (201); false when it replaced one (200).",
					},
					map[string]any{
						"name": "entries",
						"title": "Entries",
						"type": "`$ARRAY`",
						"short": "A directory's entries, directories first, then by name.",
					},
					map[string]any{
						"name": "modTime",
						"title": "Mod Time",
						"type": "`$STRING`",
						"op": map[string]any{
							"list": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
							"load": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"format": "date-time",
					},
					map[string]any{
						"name": "mode",
						"title": "Mode",
						"type": "`$STRING`",
						"req": true,
						"short": "As ls -l, for example drwxr-xr-x.",
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"op": map[string]any{
							"list": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "path",
						"title": "Path",
						"type": "`$STRING`",
						"op": map[string]any{
							"load": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
							"update": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "The path read, with symbolic links resolved.",
					},
					map[string]any{
						"name": "sha256",
						"title": "Sha256",
						"type": "`$STRING`",
						"op": map[string]any{
							"update": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "Hex SHA-256 of the bytes the server received and wrote.",
					},
					map[string]any{
						"name": "size",
						"title": "Size",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Bytes; 0 for a directory.",
						"format": "int64",
					},
					map[string]any{
						"name": "target",
						"title": "Target",
						"type": "`$STRING`",
						"short": "A symbolic link's target, as stored.",
					},
					map[string]any{
						"name": "truncated",
						"title": "Truncated",
						"type": "`$BOOLEAN`",
						"short": "The directory has more entries, or the file more bytes, than returned.",
					},
					map[string]any{
						"name": "type",
						"title": "Type",
						"type": "`$STRING`",
						"op": map[string]any{
							"list": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
							"load": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
				},
				"name": "file",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/files",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "files",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"files",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.entries`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "path",
											"orig": "path",
											"type": "`$STRING`",
											"kind": "query",
											"example": "/",
											"field": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/snapshots/{id}/files",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "snapshots",
									},
									map[string]any{
										"var": "snapshot_id",
									},
									map[string]any{
										"lit": "files",
									},
								},
								"parts": []any{
									"v1",
									"snapshots",
									"{snapshot_id}",
									"files",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "snapshot_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.entries`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "snapshot_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "path",
											"orig": "path",
											"type": "`$STRING`",
											"kind": "query",
											"example": "/",
											"field": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"snapshot_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/files",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "files",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"files",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "path",
											"orig": "path",
											"type": "`$STRING`",
											"kind": "query",
											"example": "/",
											"field": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PUT",
								"orig": "/v1/machines/{id}/files",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "files",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"files",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "mode",
											"orig": "mode",
											"type": "`$STRING`",
											"kind": "query",
											"field": true,
										},
										map[string]any{
											"name": "parent",
											"orig": "parents",
											"type": "`$BOOLEAN`",
											"kind": "query",
											"example": false,
										},
										map[string]any{
											"name": "path",
											"orig": "path",
											"type": "`$STRING`",
											"kind": "query",
											"reqd": true,
											"field": true,
										},
										map[string]any{
											"name": "token",
											"orig": "token",
											"type": "`$STRING`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
										"path",
									},
								},
								"credential": "optional",
								"body": map[string]any{
									"binary": true,
									"kind": "raw",
									"media": "application/octet-stream",
								},
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.snapshot",
								"kind": "param",
							},
						},
					},
				},
			},
			"github_job": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "actor",
						"title": "Actor",
						"type": "`$STRING`",
						"short": "The GitHub login that triggered its run; left out for a job recorded before it was.",
					},
					map[string]any{
						"name": "branch",
						"title": "Branch",
						"type": "`$STRING`",
						"short": "Its run's head branch; left out for a job recorded before it was.",
					},
					map[string]any{
						"name": "commit",
						"title": "Commit",
						"type": "`$STRING`",
						"short": "Its run's head commit SHA; left out for a job recorded before it was.",
					},
					map[string]any{
						"name": "completedAt",
						"title": "Completed At",
						"type": "`$STRING`",
						"format": "date-time",
					},
					map[string]any{
						"name": "completionSource",
						"title": "Completion Source",
						"type": "`$STRING`",
						"short": "How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox…",
					},
					map[string]any{
						"name": "conclusion",
						"title": "Conclusion",
						"type": "`$STRING`",
						"short": "GitHub's conclusion once completed: success, failure, cancelled...",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"short": "When GitHub queued it.",
						"format": "date-time",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The GitHub workflow job ID.",
						"format": "int64",
					},
					map[string]any{
						"name": "job",
						"title": "Job",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "labels",
						"title": "Labels",
						"type": "`$ARRAY`",
						"req": true,
						"short": "The job's runs-on labels.",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"short": "The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box.",
					},
					map[string]any{
						"name": "ranOn",
						"title": "Ran On",
						"type": "`$STRING`",
						"short": "The runner GitHub ran the job on.",
					},
					map[string]any{
						"name": "readyAt",
						"title": "Ready At",
						"type": "`$STRING`",
						"short": "When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt).",
						"format": "date-time",
					},
					map[string]any{
						"name": "reason",
						"title": "Reason",
						"type": "`$STRING`",
						"short": "Why the job waits, was refused or failed.",
					},
					map[string]any{
						"name": "repo",
						"title": "Repo",
						"type": "`$STRING`",
						"req": true,
						"short": "owner/name",
					},
					map[string]any{
						"name": "size",
						"title": "Size",
						"type": "`$STRING`",
						"short": "The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them.",
					},
					map[string]any{
						"name": "snapshot",
						"title": "Snapshot",
						"type": "`$STRING`",
						"short": "The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g.",
					},
					map[string]any{
						"name": "startedAt",
						"title": "Started At",
						"type": "`$STRING`",
						"short": "When a runner took it; the wait is from createdAt.",
						"format": "date-time",
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "wait",
						"title": "Wait",
						"type": "`$STRING`",
						"short": "What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it…",
					},
					map[string]any{
						"name": "workflow",
						"title": "Workflow",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "github_job",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/github/jobs",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "github",
									},
									map[string]any{
										"lit": "jobs",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"github",
									"jobs",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"page": map[string]any{
										"more": "`body.hasMore`",
									},
									"req": "`reqdata`",
									"res": "`body.jobs`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "from",
											"orig": "from",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 50,
										},
										map[string]any{
											"name": "offset",
											"orig": "offset",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 0,
										},
										map[string]any{
											"name": "state",
											"orig": "state",
											"type": "`$STRING`",
											"kind": "query",
											"example": "all",
											"field": true,
										},
										map[string]any{
											"name": "to",
											"orig": "to",
											"type": "`$STRING`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/github/jobs/{job}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "github",
									},
									map[string]any{
										"lit": "jobs",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"github",
									"jobs",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"job": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.job`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "job",
											"type": "`$INTEGER`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "field",
								"via": "machineId",
							},
						},
					},
					"area": "$.main.kit.area.github",
				},
			},
			"github_job_stat": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "buckets",
						"title": "Buckets",
						"type": "`$ARRAY`",
						"short": "With step: every step from from, oldest first.",
					},
					map[string]any{
						"name": "bySize",
						"title": "By Size",
						"type": "`$ARRAY`",
						"req": true,
						"short": "Each size with jobs, small to large.",
					},
					map[string]any{
						"name": "days",
						"title": "Days",
						"type": "`$INTEGER`",
						"req": true,
						"short": "How many days, today included.",
					},
					map[string]any{
						"name": "jobs",
						"title": "Jobs",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Jobs queued.",
					},
					map[string]any{
						"name": "passed",
						"title": "Passed",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Of those, jobs with conclusion `success`.",
					},
					map[string]any{
						"name": "perDay",
						"title": "Per Day",
						"type": "`$ARRAY`",
						"req": true,
						"short": "Every day, oldest first.",
					},
					map[string]any{
						"name": "ran",
						"title": "Ran",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Jobs that ran to their end on a CI box, whatever their conclusion.",
					},
					map[string]any{
						"name": "run",
						"title": "Run",
						"type": "`$OBJECT`",
						"short": "Seconds from a runner taking the job to its end.",
					},
					map[string]any{
						"name": "step",
						"title": "Step",
						"type": "`$INTEGER`",
						"short": "The step asked for, in seconds.",
					},
					map[string]any{
						"name": "wait",
						"title": "Wait",
						"type": "`$OBJECT`",
						"short": "Seconds from queued to a runner taking the job.",
					},
				},
				"name": "github_job_stat",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/github/stats",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "github",
									},
									map[string]any{
										"lit": "stats",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"github",
									"stats",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "from",
											"orig": "from",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "step",
											"orig": "step",
											"type": "`$INTEGER`",
											"kind": "query",
											"field": true,
										},
										map[string]any{
											"name": "to",
											"orig": "to",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "tz",
											"orig": "tz",
											"type": "`$STRING`",
											"kind": "query",
											"example": "UTC",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
					},
					"area": "$.main.kit.area.github",
				},
			},
			"gpu_queue": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "cancelling",
						"title": "Cancelling",
						"type": "`$BOOLEAN`",
						"short": "As in `MachineQueue`.",
					},
					map[string]any{
						"name": "enqueuedAt",
						"title": "Enqueued At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "gpuType",
						"title": "Gpu Type",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "gpus",
						"title": "Gpus",
						"type": "`$INTEGER`",
						"req": true,
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "kind",
						"title": "Kind",
						"type": "`$STRING`",
						"req": true,
						"short": "As in `MachineQueue`.",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "machineName",
						"title": "Machine Name",
						"type": "`$STRING`",
						"short": "The sandbox's name; absent once it is deleted.",
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "position",
						"title": "Position",
						"type": "`$INTEGER`",
						"short": "As in `MachineQueue`; absent unless queued.",
					},
					map[string]any{
						"name": "reason",
						"title": "Reason",
						"type": "`$STRING`",
						"short": "Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code.",
					},
					map[string]any{
						"name": "resolvedAt",
						"title": "Resolved At",
						"type": "`$STRING`",
						"short": "When the entry ended; absent while live.",
						"format": "date-time",
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"req": true,
						"short": "`queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends.",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "gpu_queue",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/gpu-queue",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "gpu-queue",
									},
								},
								"parts": []any{
									"v1",
									"gpu-queue",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"page": map[string]any{
										"cursor": "`body.nextCursor`",
									},
									"req": "`reqdata`",
									"res": "`body.entries`",
								},
								"args": map[string]any{
									"query": []any{
										map[string]any{
											"name": "cursor",
											"orig": "cursor",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
											"kind": "query",
										},
										map[string]any{
											"name": "org_id",
											"orig": "orgId",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "state",
											"orig": "state",
											"type": "`$STRING`",
											"kind": "query",
											"field": true,
										},
									},
								},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/gpu-queue/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "gpu-queue",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"gpu-queue",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "field",
								"via": "machineId",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "field",
								"via": "orgId",
							},
						},
					},
				},
			},
			"identity": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "audience",
						"title": "Audience",
						"type": "`$STRING`",
						"req": true,
						"short": "The tokens' aud claim.",
					},
					map[string]any{
						"name": "claimMetadata",
						"title": "Claim Metadata",
						"type": "`$ARRAY`",
						"req": true,
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
						"short": "Sandbox metadata keys copied into the token's md claim.",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "header",
						"title": "Header",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "The request header that carries the token (default Instabox-Machine-Identity).",
					},
					map[string]any{
						"name": "hosts",
						"title": "Hosts",
						"type": "`$ARRAY`",
						"req": true,
						"short": "Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
						"short": "A machine identity's name, unique within an org.",
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "version",
						"title": "Version",
						"type": "`$INTEGER`",
						"req": true,
						"format": "int64",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "identity",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/identities",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "identities",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"identities",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.items`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/orgs/{id}/identities/{name}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "identities",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"identities",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"name": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "name",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PUT",
								"orig": "/v1/orgs/{id}/identities/{name}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "identities",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"identities",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"name": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "name",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
					},
				},
			},
			"invite": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "createdBy",
						"title": "Created By",
						"type": "`$INTEGER`",
						"req": true,
						"format": "int64",
					},
					map[string]any{
						"name": "email",
						"title": "Email",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "Where the invite was emailed, lowercased.",
						"format": "email",
					},
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "redeemedAt",
						"title": "Redeemed At",
						"type": "`$STRING`",
						"format": "date-time",
					},
					map[string]any{
						"name": "redeemedBy",
						"title": "Redeemed By",
						"type": "`$INTEGER`",
						"format": "int64",
					},
					map[string]any{
						"name": "revokedAt",
						"title": "Revoked At",
						"type": "`$STRING`",
						"format": "date-time",
					},
					map[string]any{
						"name": "role",
						"title": "Role",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "The role the invitee joins with (default member).",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "invite",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/invites/{inviteId}/resend",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "invites",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "resend",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"invites",
									"{id}",
									"resend",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"inviteId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "inviteId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "resend",
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/invites",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "invites",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"invites",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/invites",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "invites",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"invites",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.invites`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/orgs/{id}/invites/{inviteId}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "invites",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"invites",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"inviteId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "inviteId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
					},
				},
			},
			"invite_code": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "code",
						"title": "Code",
						"type": "`$STRING`",
						"req": true,
						"short": "The code to hand out.",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "maxUses",
						"title": "Max Uses",
						"type": "`$INTEGER`",
						"req": true,
						"short": "How many people the workspace's codes let in together.",
					},
					map[string]any{
						"name": "redeemers",
						"title": "Redeemers",
						"type": "`$ARRAY`",
						"req": true,
						"short": "Who joined with any of the workspace's codes and when, oldest first.",
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"req": true,
						"short": "`used`: nobody else can join with it.",
					},
					map[string]any{
						"name": "useCount",
						"title": "Use Count",
						"type": "`$INTEGER`",
						"req": true,
						"short": "How many people joined with any of the workspace's codes.",
					},
				},
				"name": "invite_code",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/invite-code",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "invite-code",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"invite-code",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/invite-code/regenerate",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "invite-code",
									},
									map[string]any{
										"lit": "regenerate",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"invite-code",
									"regenerate",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "regenerate",
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
					},
				},
			},
			"mac_queue": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "mac_queue",
				"op": map[string]any{
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/mac-queue/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "mac-queue",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"mac-queue",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"machine": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "abuseLock",
						"title": "Abuse Lock",
						"type": "`$OBJECT`",
						"short": "With cooldownReason: what the owner is told about the pause behind the lock.",
					},
					map[string]any{
						"name": "acceptMinimumLease",
						"title": "Accept Minimum Lease",
						"type": "`$BOOLEAN`",
						"short": "Accepts the Mac lease of a macOS sandbox (the template's `minimumLease`, `GET /v1/templates`): a whole Mac for the org for at least 24 hours, billed whatever the sandbox does.",
					},
					map[string]any{
						"name": "appServices",
						"title": "App Services",
						"type": "`$ARRAY`",
						"short": "Optional services to start for the selected app template.",
					},
					map[string]any{
						"name": "appTemplateId",
						"title": "App Template Id",
						"type": "`$STRING`",
						"short": "A released app template from the Dashboard catalog.",
					},
					map[string]any{
						"name": "apply",
						"title": "Apply",
						"type": "`$STRING`",
						"short": "`restart`: a running or paused sandbox whose change needs a stop is stopped, resized and started again by one `resize` operation (`202`); see the operation.",
					},
					map[string]any{
						"name": "archiveAt",
						"title": "Archive At",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"short": "When the sandbox is stopped if it is running (set at creation with `archiveSeconds`): its files are kept and a start brings it back.",
						"format": "date-time",
					},
					map[string]any{
						"name": "archiveSeconds",
						"title": "Archive Seconds",
						"type": "`$INTEGER`",
						"short": "Sets `archiveAt` to now plus this many seconds: the sandbox is stopped then if it is running.",
					},
					map[string]any{
						"name": "autoSuspendAfterSeconds",
						"title": "Auto Suspend After Seconds",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$INTEGER`",
								"`$NULL`",
							},
						},
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$INTEGER`",
							},
							"update": map[string]any{
								"type": "`$INTEGER`",
							},
						},
						"short": "The running sandbox is paused once it has been idle this many seconds (no agent working, no terminal input or output, little CPU); null: off.",
					},
					map[string]any{
						"name": "autoSuspendedAt",
						"title": "Auto Suspended At",
						"type": "`$STRING`",
						"short": "When the sandbox was queued to pause automatically; a successful automatic resume or its next explicit operation clears it.",
						"format": "date-time",
					},
					map[string]any{
						"name": "cancelScheduled",
						"title": "Cancel Scheduled",
						"type": "`$BOOLEAN`",
						"short": "`true` clears a stop or delete scheduled for the end of a macOS sandbox's Mac lease minimum (`archiveAt` and `deleteAt`).",
					},
					map[string]any{
						"name": "ciJob",
						"title": "Ci Job",
						"type": "`$OBJECT`",
						"short": "Set on a sandbox instabox made for a GitHub Actions job (`runs-on: instabox-medium` and the other sizes): it is deleted when the job ends, and nobody can open it.",
					},
					map[string]any{
						"name": "cooldownReason",
						"title": "Cooldown Reason",
						"type": "`$STRING`",
						"short": "`admin_hold` while an admin holds the sandbox to move it to another host (`admin machines suspend --hold`).",
					},
					map[string]any{
						"name": "cooldownUntil",
						"title": "Cooldown Until",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"req": true,
						"short": "All wake paths are refused until this deadline, including admin actions: after a max-run suspension, or the 24-hour lock of an automatic abuse check's pause (cooldownReason).",
						"format": "date-time",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "createdByApp",
						"title": "Created By App",
						"type": "`$OBJECT`",
						"short": "The OAuth app that created the sandbox, with a token of a person's grant (docs/oauth-apps.md).",
					},
					map[string]any{
						"name": "deleteAfterSeconds",
						"title": "Delete After Seconds",
						"type": "`$INTEGER`",
						"short": "Sets `deleteAt` to now plus this many seconds (60-86400, else 400): the sandbox is then deleted, whatever its state, so it cannot outlive a client that died (`instabox run` sets it).",
					},
					map[string]any{
						"name": "deleteAt",
						"title": "Delete At",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"short": "When the sandbox is deleted, whatever its state (set at creation with `deleteAfterSeconds`).",
						"format": "date-time",
					},
					map[string]any{
						"name": "desiredState",
						"title": "Desired State",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "Default: running.",
					},
					map[string]any{
						"name": "directSecrets",
						"title": "Direct Secrets",
						"type": "`$ARRAY`",
						"short": "Direct (delivery env) Secrets from this org, each as a variable and/or a home file.",
					},
					map[string]any{
						"name": "earlyAllowanceEnded",
						"title": "Early Allowance Ended",
						"type": "`$BOOLEAN`",
						"short": "Set on a stopped or paused free sandbox that cannot be started because its org's early free-sandbox allowance ended and as many free sandboxes as the standard limit allows are running: a start is refused (`402 early_allowance_ended`)…",
						"readOnly": true,
					},
					map[string]any{
						"name": "env",
						"title": "Env",
						"type": "`$OBJECT`",
						"short": "Environment variables for the whole sandbox: every login shell exports them (exec, SSH, the terminal and what they start), from the first command on and again after each start and resume.",
					},
					map[string]any{
						"name": "envNames",
						"title": "Env Names",
						"type": "`$ARRAY`",
						"short": "The names of the sandbox's create-time `env`, sorted.",
					},
					map[string]any{
						"name": "envSecrets",
						"title": "Env Secrets",
						"type": "`$ARRAY`",
						"short": "Explicit env Secret names from this org; omitted or [] selects none.",
					},
					map[string]any{
						"name": "error",
						"title": "Error",
						"type": "`$ANY`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$ANY`",
							},
						},
					},
					map[string]any{
						"name": "failFast",
						"title": "Fail Fast",
						"type": "`$BOOLEAN`",
						"short": "When no host has room for the sandbox right now, refuse the create at once with `503 no_capacity` (`retryable`; nothing is created, there is no operation and the `Idempotency-Key` is not kept) instead of answering 202 with an operation…",
					},
					map[string]any{
						"name": "forkInherited",
						"title": "Fork Inherited",
						"type": "`$BOOLEAN`",
						"short": "On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`.",
					},
					map[string]any{
						"name": "forkMade",
						"title": "Fork Made",
						"type": "`$STRING`",
						"short": "On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made.",
					},
					map[string]any{
						"name": "free",
						"title": "Free",
						"type": "`$BOOLEAN`",
						"short": "A free-tier org's sandbox (docs/pricing.md): never billed, pauses after 30 idle minutes (another `autoSuspendAfterSeconds` is refused with 403).",
						"readOnly": true,
					},
					map[string]any{
						"name": "gpu",
						"title": "Gpu",
						"type": "`$STRING`",
						"short": "GPUs for the sandbox: `TYPE` (one GPU) or `TYPE:COUNT`, such as `l4` or `l4:2`, a type of the GPU template's `gpuTypes` (`GET /v1/templates`).",
					},
					map[string]any{
						"name": "gpuRuntimeExpiredMinutes",
						"title": "Gpu Runtime Expired Minutes",
						"type": "`$INTEGER`",
						"short": "The runtime limit that ended the GPU sandbox's run.",
						"readOnly": true,
					},
					map[string]any{
						"name": "guestUser",
						"title": "Guest User",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "The Linux user in the sandbox that SSH sessions, exec and the terminal log in as, fixed at create: the `guestUser` the create named, else `user` (a create from a snapshot: the snapshot's user).",
						"readOnly": true,
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "identities",
						"title": "Identities",
						"type": "`$ARRAY`",
						"short": "Machine identities of this org the sandbox selects (instabox create --identity).",
					},
					map[string]any{
						"name": "image",
						"title": "Image",
						"type": "`$ANY`",
						"short": "Deprecated: `snapshot`, under its old name (same value).",
						"deprecated": true,
					},
					map[string]any{
						"name": "imageId",
						"title": "Image Id",
						"type": "`$STRING`",
						"short": "Deprecated: `snapshotId` under its old name (both: they must be equal).",
						"deprecated": true,
					},
					map[string]any{
						"name": "lastError",
						"title": "Last Error",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "lastOom",
						"title": "Last Oom",
						"type": "`$OBJECT`",
						"short": "The newest OOM kill (absent until one is seen, or when the kernel log no longer held it).",
					},
					map[string]any{
						"name": "lease",
						"title": "Lease",
						"type": "`$ANY`",
						"short": "The Mac lease a macOS sandbox runs under.",
					},
					map[string]any{
						"name": "machine",
						"title": "Machine",
						"type": "`$ANY`",
						"short": "The sandbox as it is when `GET /v1/operations/{id}` is read.",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "maxRunMinutes",
						"title": "Max Run Minutes",
						"type": "`$INTEGER`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$INTEGER`",
							},
							"update": map[string]any{
								"type": "`$INTEGER`",
							},
						},
						"short": "Maximum continuous runtime in minutes.",
					},
					map[string]any{
						"name": "memMiB",
						"title": "Mem Mi B",
						"type": "`$INTEGER`",
						"short": "Like vcpus: the memory (MiB) of one of your sizes, such as 8192 with vcpus 4; 0 or a negative is `400 bad_request`.",
					},
					map[string]any{
						"name": "metadata",
						"title": "Metadata",
						"type": "`$OBJECT`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$OBJECT`",
							},
							"update": map[string]any{
								"type": []any{
									"`$ONE`",
									[]any{
										"`$OBJECT`",
										"`$NULL`",
									},
								},
							},
						},
						"short": "String labels.",
					},
					map[string]any{
						"name": "model",
						"title": "Model",
						"type": "`$STRING`",
						"short": "Ignored: every Mac is the same.",
						"deprecated": true,
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
							"update": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "1-63 lowercase letters, digits or `-`, starting with a letter or digit; unique among the org's sandboxes.",
					},
					map[string]any{
						"name": "networkPolicy",
						"title": "Network Policy",
						"type": "`$OBJECT`",
						"short": "The sandbox's outbound network policy.",
					},
					map[string]any{
						"name": "oomKills",
						"title": "Oom Kills",
						"type": "`$INTEGER`",
						"short": "Processes the sandbox's kernel OOM killer killed since the sandbox was created (out of memory, or a memory cgroup's limit).",
						"readOnly": true,
						"format": "int64",
					},
					map[string]any{
						"name": "operationId",
						"title": "Operation Id",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"req": true,
						"short": "The active operation, if any.",
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "The org the sandbox counts against (docs/orgs.md).",
						"readOnly": true,
					},
					map[string]any{
						"name": "persistentDiskGiB",
						"title": "Persistent Disk Gi B",
						"type": "`$INTEGER`",
						"short": "Storage (`/data`) size in GiB.",
					},
					map[string]any{
						"name": "phase",
						"title": "Phase",
						"type": "`$STRING`",
						"short": "Free text progress, e.g.",
					},
					map[string]any{
						"name": "pool",
						"title": "Pool",
						"type": "`$STRING`",
						"short": "Admins only: the host pool to place the sandbox in and no other (docs/hybrid-pools.md), \"default\" included.",
					},
					map[string]any{
						"name": "queue",
						"title": "Queue",
						"type": "`$OBJECT`",
						"short": "The sandbox's live GPU queue entry: a create or start with `queue` found no GPU of its type free, so the sandbox waits, `stopped` and holding no GPU, for one.",
					},
					map[string]any{
						"name": "readyAt",
						"title": "Ready At",
						"type": "`$STRING`",
						"short": "When the running sandbox last became ready (`runtime.ready` turned true: SSH, exec and files work).",
						"readOnly": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "revision",
						"title": "Revision",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Increases with each accepted change.",
						"format": "int64",
					},
					map[string]any{
						"name": "rootDiskGiB",
						"title": "Root Disk Gi B",
						"type": "`$INTEGER`",
						"short": "System files size in GiB.",
					},
					map[string]any{
						"name": "runStartedAt",
						"title": "Run Started At",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"req": true,
						"short": "Start of the current continuous run, conservatively initialized on a first error observation too; resets only after confirmed sleep.",
						"format": "date-time",
					},
					map[string]any{
						"name": "runtime",
						"title": "Runtime",
						"type": "`$OBJECT`",
						"req": true,
					},
					map[string]any{
						"name": "scheduledAt",
						"title": "Scheduled At",
						"type": "`$STRING`",
						"short": "The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.",
						"format": "date-time",
					},
					map[string]any{
						"name": "secrets",
						"title": "Secrets",
						"type": "`$ANY`",
						"short": "Proxy Secrets from this org.",
					},
					map[string]any{
						"name": "snapshot",
						"title": "Snapshot",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "snapshotId",
						"title": "Snapshot Id",
						"type": "`$STRING`",
						"short": "Create from this snapshot of yours: its system files and storage (empty storage for a system-files-only snapshot).",
					},
					map[string]any{
						"name": "spec",
						"title": "Spec",
						"type": "`$OBJECT`",
						"req": true,
						"short": "A sandbox's size.",
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"req": true,
						"short": "`succeeded` and `failed` are terminal.",
					},
					map[string]any{
						"name": "storage",
						"title": "Storage",
						"type": "`$OBJECT`",
						"req": true,
						"short": "The sandbox's storage (`/data`, where HOME lives; `/` on macOS, whose disk is the root volume).",
					},
					map[string]any{
						"name": "suspendable",
						"title": "Suspendable",
						"type": "`$BOOLEAN`",
						"short": "false: the sandbox cannot be paused, since its hosts keep no memory of a running sandbox (macOS).",
					},
					map[string]any{
						"name": "template",
						"title": "Template",
						"type": "`$OBJECT`",
						"req": true,
					},
					map[string]any{
						"name": "templateId",
						"title": "Template Id",
						"type": "`$STRING`",
						"short": "The template to create from (`GET /v1/templates`, one with `creatable` true), optionally with a version as `id@version` (e.g.",
					},
					map[string]any{
						"name": "templateVersion",
						"title": "Template Version",
						"type": "`$STRING`",
						"short": "Default: the version `GET /v1/templates` marks `latest`.",
					},
					map[string]any{
						"name": "trigger",
						"title": "Trigger",
						"type": "`$STRING`",
						"short": "Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…",
					},
					map[string]any{
						"name": "twin",
						"title": "Twin",
						"type": "`$ANY`",
						"short": "On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size).",
					},
					map[string]any{
						"name": "type",
						"title": "Type",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "vault",
						"title": "Vault",
						"type": "`$BOOLEAN`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$BOOLEAN`",
							},
							"update": map[string]any{
								"type": "`$BOOLEAN`",
							},
						},
						"short": "Whether legacy Vault delivery is enabled.",
					},
					map[string]any{
						"name": "vcpus",
						"title": "Vcpus",
						"type": "`$INTEGER`",
						"short": "Absent: the default size (4 vCPUs, 8 GiB memory; `limits.machineSpec`).",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "machine",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/connections",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "connections",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"connections",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "connections",
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/fork",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "fork",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"fork",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": map[string]any{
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
										"vcpus": "`reqdata.vcpus`",
									},
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "fork",
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/restore",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "restore",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"restore",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": map[string]any{
										"acceptMinimumLease": "`reqdata.accept_minimum_lease`",
										"desiredState": "`reqdata.desired_state`",
										"snapshotId": "`reqdata.snapshot_id`",
										"timeoutSeconds": "`reqdata.timeout_second`",
									},
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "restore",
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/resume",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "resume",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"resume",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": map[string]any{
										"vault": "`reqdata.vault`",
									},
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "resume",
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/start",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "start",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"start",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": map[string]any{
										"acceptMinimumLease": "`reqdata.accept_minimum_lease`",
										"host": "`reqdata.host`",
										"memMiB": "`reqdata.mem_mi_b`",
										"queue": "`reqdata.queue`",
										"rescue": "`reqdata.rescue`",
										"vault": "`reqdata.vault`",
										"vcpus": "`reqdata.vcpus`",
									},
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "start",
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/stop",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "stop",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"stop",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": map[string]any{
										"discardMemory": "`reqdata.discard_memory`",
										"now": "`reqdata.now`",
										"timeoutSeconds": "`reqdata.timeout_second`",
									},
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "now",
											"orig": "now",
											"type": "`$BOOLEAN`",
											"kind": "query",
											"field": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "stop",
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/suspend",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "suspend",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"suspend",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "suspend",
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
								},
								"parts": []any{
									"v1",
									"machines",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": map[string]any{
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
										"vcpus": "`reqdata.vcpus`",
									},
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/access",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "access",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"access",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "access",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/app/open",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "app",
									},
									map[string]any{
										"lit": "open",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"app",
									"open",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "app_open",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/app/retry",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "app",
									},
									map[string]any{
										"lit": "retry",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"app",
									"retry",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "app_retry",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/desktop",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "desktop",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"desktop",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "desktop",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/desktop/stream",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "desktop",
									},
									map[string]any{
										"lit": "stream",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"desktop",
									"stream",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "desktop_stream",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/exec",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "exec",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"exec",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "exec",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"alternatives": []any{
										map[string]any{
											"kind": "raw",
											"media": "text/event-stream",
										},
									},
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/port-agent",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "port-agent",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"port-agent",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "port_agent",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/wake",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "wake",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"wake",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "wake",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
								},
								"parts": []any{
									"v1",
									"machines",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"page": map[string]any{
										"cursor": "`body.nextCursor`",
									},
									"req": "`reqdata`",
									"res": "`body.machines`",
								},
								"args": map[string]any{
									"query": []any{
										map[string]any{
											"name": "cursor",
											"orig": "cursor",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
											"kind": "query",
										},
										map[string]any{
											"name": "metadata",
											"orig": "metadata",
											"type": "`$ARRAY`",
											"kind": "query",
											"field": true,
										},
									},
								},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/connection-info",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "connection-info",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"connection-info",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "connection_info",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/disk",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "disk",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"disk",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "disk",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/usage",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "usage",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"usage",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "from",
											"orig": "from",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "to",
											"orig": "to",
											"type": "`$STRING`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"$action": "usage",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/machines/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
										map[string]any{
											"name": "x_confirm_delete",
											"orig": "X-Confirm-Delete",
											"type": "`$STRING`",
											"kind": "header",
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "now",
											"orig": "now",
											"type": "`$BOOLEAN`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/machines/{id}/desktop/stream",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "desktop",
									},
									map[string]any{
										"lit": "stream",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"desktop",
									"stream",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "desktop_stream",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
							},
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/machines/{id}/ssh-tokens",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "ssh-tokens",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
									"ssh-tokens",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "ssh_tokens",
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/v1/machines/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": map[string]any{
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
										"vcpus": "`reqdata.vcpus`",
									},
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.app_template",
								"kind": "field",
								"via": "appTemplateId",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.operation",
								"kind": "field",
								"via": "operationId",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "field",
								"via": "orgId",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.template",
								"kind": "field",
								"via": "templateId",
							},
						},
					},
				},
			},
			"machine_identity": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "identities",
						"title": "Identities",
						"type": "`$ARRAY`",
						"req": true,
					},
					map[string]any{
						"name": "items",
						"title": "Items",
						"type": "`$ARRAY`",
						"req": true,
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"req": true,
						"short": "none: no selection.",
					},
				},
				"name": "machine_identity",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/identities",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "identities",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"identities",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PUT",
								"orig": "/v1/machines/{id}/identities",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "identities",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"identities",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"machine_log": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "console",
						"title": "Console",
						"type": "`$STRING`",
						"req": true,
						"short": "Console output: the last `tail` lines, or with `after`, the output written since that cursor.",
					},
					map[string]any{
						"name": "consoleReset",
						"title": "Console Reset",
						"type": "`$BOOLEAN`",
						"short": "`after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing.",
					},
					map[string]any{
						"name": "consoleTruncated",
						"title": "Console Truncated",
						"type": "`$BOOLEAN`",
						"short": "There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`.",
					},
					map[string]any{
						"name": "consoleUnavailable",
						"title": "Console Unavailable",
						"type": "`$STRING`",
						"short": "Why there is no console output, e.g.",
					},
					map[string]any{
						"name": "cursor",
						"title": "Cursor",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Where `console` ends; pass it as `after` to read only newer output.",
						"format": "int64",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "operations",
						"title": "Operations",
						"type": "`$ARRAY`",
						"req": true,
						"short": "The last 20 operations, oldest first.",
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"req": true,
						"short": "The sandbox's state, as on Machine.",
					},
				},
				"name": "machine_log",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/logs",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "logs",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"logs",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "after",
											"orig": "after",
											"type": "`$INTEGER`",
											"kind": "query",
										},
										map[string]any{
											"name": "tail",
											"orig": "tail",
											"type": "`$INTEGER`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"machine_metric": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "cpuCount",
						"title": "Cpu Count",
						"type": "`$INTEGER`",
						"req": true,
						"short": "vCPUs.",
					},
					map[string]any{
						"name": "cpuUsedPct",
						"title": "Cpu Used Pct",
						"type": "`$NUMBER`",
						"req": true,
						"short": "CPU time used over the sandbox's vCPUs, 0-100.",
					},
					map[string]any{
						"name": "diskReadBytesPerSec",
						"title": "Disk Read Bytes Per Sec",
						"type": "`$NUMBER`",
						"short": "Storage reads, bytes per second over 90 s.",
					},
					map[string]any{
						"name": "diskTotal",
						"title": "Disk Total",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Disk (`/data`) size; the root filesystem is not counted.",
						"format": "int64",
					},
					map[string]any{
						"name": "diskUsed",
						"title": "Disk Used",
						"type": "`$INTEGER`",
						"short": "`/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise.",
						"format": "int64",
					},
					map[string]any{
						"name": "diskWriteBytesPerSec",
						"title": "Disk Write Bytes Per Sec",
						"type": "`$NUMBER`",
						"short": "Storage writes, bytes per second over 90 s.",
					},
					map[string]any{
						"name": "gpuCount",
						"title": "Gpu Count",
						"type": "`$INTEGER`",
						"short": "GPU sandboxes only: the sandbox's GPUs.",
					},
					map[string]any{
						"name": "gpuMemTotal",
						"title": "Gpu Mem Total",
						"type": "`$INTEGER`",
						"short": "GPU sandboxes only: its GPU type's memory times gpuCount, bytes.",
						"format": "int64",
					},
					map[string]any{
						"name": "gpuMemUsed",
						"title": "Gpu Mem Used",
						"type": "`$INTEGER`",
						"short": "GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs.",
						"format": "int64",
					},
					map[string]any{
						"name": "gpuUsedPct",
						"title": "Gpu Used Pct",
						"type": "`$NUMBER`",
						"short": "GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100).",
					},
					map[string]any{
						"name": "memTotal",
						"title": "Mem Total",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Memory size.",
						"format": "int64",
					},
					map[string]any{
						"name": "memUsed",
						"title": "Mem Used",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted.",
						"format": "int64",
					},
					map[string]any{
						"name": "netInBytesPerSec",
						"title": "Net In Bytes Per Sec",
						"type": "`$NUMBER`",
						"short": "Network traffic to the sandbox, bytes per second over 90 s.",
					},
					map[string]any{
						"name": "netOutBytesPerSec",
						"title": "Net Out Bytes Per Sec",
						"type": "`$NUMBER`",
						"short": "Network traffic from the sandbox (egress), bytes per second over 90 s.",
					},
					map[string]any{
						"name": "timestamp",
						"title": "Timestamp",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
				},
				"name": "machine_metric",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/metrics",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "metrics",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"metrics",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.metrics`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "since",
											"orig": "since",
											"type": "`$STRING`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"machine_secret": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "directSecrets",
						"title": "Direct Secrets",
						"type": "`$ARRAY`",
						"req": true,
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
						"short": "Direct references (names and paths, never values), envSecrets included.",
					},
					map[string]any{
						"name": "envSecrets",
						"title": "Env Secrets",
						"type": "`$ARRAY`",
						"req": true,
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
						"short": "Direct references that are exactly the same-name shorthand ({secret X, env X}, no file).",
					},
					map[string]any{
						"name": "guest",
						"title": "Guest",
						"type": "`$OBJECT`",
						"short": "Managed environment and public CA installation.",
					},
					map[string]any{
						"name": "items",
						"title": "Items",
						"type": "`$ARRAY`",
						"req": true,
						"short": "Effective selected Secrets, including proxy all.",
					},
					map[string]any{
						"name": "proxy",
						"title": "Proxy",
						"type": "`$OBJECT`",
						"short": "Last node acknowledgement, not continuous health.",
					},
					map[string]any{
						"name": "secrets",
						"title": "Secrets",
						"type": "`$ANY`",
						"req": true,
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$ANY`",
							},
						},
						"short": "Proxy selection only.",
					},
					map[string]any{
						"name": "usage",
						"title": "Usage",
						"type": "`$ARRAY`",
						"short": "Present when the server records proxied request counts: one entry per selected proxy Secret.",
					},
					map[string]any{
						"name": "version",
						"title": "Version",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Version of this sandbox's selection configuration.",
					},
				},
				"name": "machine_secret",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/secrets",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "secrets",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"secrets",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/secrets",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "secrets",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"secrets",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/v1/machines/{id}/secrets",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "secrets",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"secrets",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"machine_vault": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "applied",
						"title": "Applied",
						"type": "`$ANY`",
						"op": map[string]any{
							"load": map[string]any{
								"req": true,
								"type": "`$ANY`",
							},
						},
						"short": "The last write into the machine; null: none yet.",
					},
					map[string]any{
						"name": "at",
						"title": "At",
						"type": "`$STRING`",
						"op": map[string]any{
							"update": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"format": "date-time",
					},
					map[string]any{
						"name": "enabled",
						"title": "Enabled",
						"type": "`$BOOLEAN`",
						"op": map[string]any{
							"load": map[string]any{
								"req": true,
								"type": "`$BOOLEAN`",
							},
						},
						"short": "The machine takes the Vault.",
					},
					map[string]any{
						"name": "env",
						"title": "Env",
						"type": "`$ARRAY`",
						"op": map[string]any{
							"update": map[string]any{
								"req": true,
								"type": "`$ARRAY`",
							},
						},
						"short": "The variables exported.",
					},
					map[string]any{
						"name": "error",
						"title": "Error",
						"type": "`$STRING`",
						"short": "Why the write failed, when it did.",
					},
					map[string]any{
						"name": "files",
						"title": "Files",
						"type": "`$ARRAY`",
						"op": map[string]any{
							"update": map[string]any{
								"req": true,
								"type": "`$ARRAY`",
							},
						},
						"short": "The files written (or, when the write failed, those of the last write, kept for the next reconciliation).",
					},
					map[string]any{
						"name": "items",
						"title": "Items",
						"type": "`$ARRAY`",
						"op": map[string]any{
							"load": map[string]any{
								"req": true,
								"type": "`$ARRAY`",
							},
						},
						"short": "The items that apply with the machine's current metadata (none when enabled is false).",
					},
					map[string]any{
						"name": "kept",
						"title": "Kept",
						"type": "`$ARRAY`",
						"short": "Files that no longer apply but were left (changed in the machine since, or not writable).",
					},
					map[string]any{
						"name": "removed",
						"title": "Removed",
						"type": "`$ARRAY`",
						"short": "Files of an earlier write removed because they no longer apply.",
					},
				},
				"name": "machine_vault",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/vault",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "vault",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"vault",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/vault",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "vault",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"vault",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"me": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "activated",
						"title": "Activated",
						"type": "`$BOOLEAN`",
						"short": "This account passed the invite gate (admins always have).",
					},
					map[string]any{
						"name": "admin",
						"title": "Admin",
						"type": "`$BOOLEAN`",
						"short": "The user is an admin and may use the admin-only endpoints (`/v1/admin`).",
					},
					map[string]any{
						"name": "adminUrl",
						"title": "Admin Url",
						"type": "`$STRING`",
						"short": "Admins only: the origin of the admin console when it has its own (the server's `adminUrl`).",
						"format": "uri",
					},
					map[string]any{
						"name": "allowedSpecs",
						"title": "Allowed Specs",
						"type": "`$ARRAY`",
						"short": "The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's).",
					},
					map[string]any{
						"name": "alwaysOnAllowed",
						"title": "Always On Allowed",
						"type": "`$BOOLEAN`",
						"short": "Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session).",
					},
					map[string]any{
						"name": "avatarUrl",
						"title": "Avatar Url",
						"type": "`$STRING`",
						"format": "uri",
					},
					map[string]any{
						"name": "billingEnabled",
						"title": "Billing Enabled",
						"type": "`$BOOLEAN`",
						"short": "Paid plans can be subscribed: the server has Stripe configured.",
					},
					map[string]any{
						"name": "csrfToken",
						"title": "Csrf Token",
						"type": "`$STRING`",
						"short": "Browser sessions only.",
					},
					map[string]any{
						"name": "directSecretRefs",
						"title": "Direct Secret Refs",
						"type": "`$BOOLEAN`",
						"short": "This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`.",
					},
					map[string]any{
						"name": "disabled",
						"title": "Disabled",
						"type": "`$BOOLEAN`",
						"short": "An administrator disabled the account.",
					},
					map[string]any{
						"name": "diskResize",
						"title": "Disk Resize",
						"type": "`$STRING`",
						"short": "An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none.",
					},
					map[string]any{
						"name": "email",
						"title": "Email",
						"type": "`$STRING`",
						"short": "The account's email, which an org invite must be sent to for it to join.",
					},
					map[string]any{
						"name": "emailInvites",
						"title": "Email Invites",
						"type": "`$BOOLEAN`",
						"short": "This server emails workspace invites (server.json `email`).",
					},
					map[string]any{
						"name": "exportOnly",
						"title": "Export Only",
						"type": "`$BOOLEAN`",
						"short": "This session can only export the account's own data (docs/data-export.md, \"Disabled accounts\"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download.",
					},
					map[string]any{
						"name": "fixedAutoSuspendSeconds",
						"title": "Fixed Auto Suspend Seconds",
						"type": "`$INTEGER`",
						"short": "The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`).",
					},
					map[string]any{
						"name": "idleChoicesSeconds",
						"title": "Idle Choices Seconds",
						"type": "`$ARRAY`",
						"short": "The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last.",
					},
					map[string]any{
						"name": "inviteRequired",
						"title": "Invite Required",
						"type": "`$BOOLEAN`",
						"short": "This server gates new accounts behind an invite code (docs/invites.md).",
					},
					map[string]any{
						"name": "liveResize",
						"title": "Live Resize",
						"type": "`$STRING`",
						"short": "The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`.",
					},
					map[string]any{
						"name": "login",
						"title": "Login",
						"type": "`$STRING`",
						"req": true,
						"short": "GitHub login at last sign-in (display only).",
					},
					map[string]any{
						"name": "macQueue",
						"title": "Mac Queue",
						"type": "`$BOOLEAN`",
						"short": "The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free.",
					},
					map[string]any{
						"name": "machineMetrics",
						"title": "Machine Metrics",
						"type": "`$BOOLEAN`",
						"short": "Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`.",
					},
					map[string]any{
						"name": "manualLifecycle",
						"title": "Manual Lifecycle",
						"type": "`$BOOLEAN`",
						"short": "An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off).",
					},
					map[string]any{
						"name": "movePersonal",
						"title": "Move Personal",
						"type": "`$BOOLEAN`",
						"short": "This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`.",
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "networkPolicy",
						"title": "Network Policy",
						"type": "`$BOOLEAN`",
						"short": "The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature.",
					},
					map[string]any{
						"name": "oauthPublishing",
						"title": "Oauth Publishing",
						"type": "`$BOOLEAN`",
						"short": "This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace.",
					},
					map[string]any{
						"name": "org",
						"title": "Org",
						"type": "`$ANY`",
						"short": "The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace.",
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"short": "Set for a workspace API key: its workspace.",
					},
					map[string]any{
						"name": "paidActivation",
						"title": "Paid Activation",
						"type": "`$BOOLEAN`",
						"short": "An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md).",
					},
					map[string]any{
						"name": "plans",
						"title": "Plans",
						"type": "`$ARRAY`",
						"short": "The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers.",
					},
					map[string]any{
						"name": "resizeRestart",
						"title": "Resize Restart",
						"type": "`$BOOLEAN`",
						"short": "This server takes `PATCH /v1/machines/{id}` `apply: \"restart\"` (one stop, resize, start operation).",
					},
					map[string]any{
						"name": "termsVersion",
						"title": "Terms Version",
						"type": "`$STRING`",
						"short": "The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`).",
					},
					map[string]any{
						"name": "userId",
						"title": "User Id",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Instabox user ID.",
						"format": "int64",
					},
					map[string]any{
						"name": "waitlist",
						"title": "Waitlist",
						"type": "`$OBJECT`",
						"short": "The account's place in the line invite codes go out from and its referral link (docs/invites.md, \"Referrals\").",
					},
					map[string]any{
						"name": "webhooksEnabled",
						"title": "Webhooks Enabled",
						"type": "`$BOOLEAN`",
						"short": "This server offers org webhooks (docs/webhooks.md).",
					},
					map[string]any{
						"name": "workspaces",
						"title": "Workspaces",
						"type": "`$ARRAY`",
						"short": "Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`).",
					},
				},
				"name": "me",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/me",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "me",
									},
								},
								"parts": []any{
									"v1",
									"me",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "field",
								"via": "orgId",
							},
						},
					},
				},
			},
			"member": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"short": "When they joined.",
						"format": "date-time",
					},
					map[string]any{
						"name": "email",
						"title": "Email",
						"type": "`$STRING`",
						"short": "Verified email, when available.",
						"format": "email",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "login",
						"title": "Login",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "role",
						"title": "Role",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "userId",
						"title": "User Id",
						"type": "`$INTEGER`",
						"req": true,
						"format": "int64",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "member",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/members",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "members",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"members",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.members`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/orgs/{id}/members/{userId}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "members",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"members",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"userId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "userId",
											"type": "`$INTEGER`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/v1/orgs/{id}/members/{userId}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "members",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"members",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"userId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "userId",
											"type": "`$INTEGER`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
					},
				},
			},
			"oom_claim": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "anonRssBytes",
						"title": "Anon Rss Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The anonymous part of rssBytes.",
						"format": "int64",
					},
					map[string]any{
						"name": "at",
						"title": "At",
						"type": "`$STRING`",
						"req": true,
						"short": "When it was killed (to about a second).",
						"format": "date-time",
					},
					map[string]any{
						"name": "bootId",
						"title": "Boot Id",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart.",
					},
					map[string]any{
						"name": "cgroup",
						"title": "Cgroup",
						"type": "`$BOOLEAN`",
						"req": true,
						"short": "A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory.",
					},
					map[string]any{
						"name": "pid",
						"title": "Pid",
						"type": "`$INTEGER`",
						"req": true,
					},
					map[string]any{
						"name": "process",
						"title": "Process",
						"type": "`$STRING`",
						"req": true,
						"short": "The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes.",
					},
					map[string]any{
						"name": "rssBytes",
						"title": "Rss Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Its resident memory when it was killed (anonymous, file and shared).",
						"format": "int64",
					},
					map[string]any{
						"name": "uid",
						"title": "Uid",
						"type": "`$INTEGER`",
						"short": "The killed process's user ID, when the kernel logged it.",
					},
				},
				"name": "oom_claim",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/oom/claim",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "oom",
									},
									map[string]any{
										"lit": "claim",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"oom",
									"claim",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": map[string]any{
										"bootId": "`reqdata.boot_id`",
										"cgroup": "`reqdata.cgroup`",
									},
									"res": "`body.oomKill`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
					"area": "$.main.kit.area.oom",
				},
			},
			"operation": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "error",
						"title": "Error",
						"type": "`$ANY`",
						"req": true,
					},
					map[string]any{
						"name": "forkInherited",
						"title": "Fork Inherited",
						"type": "`$BOOLEAN`",
						"short": "On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`.",
					},
					map[string]any{
						"name": "forkMade",
						"title": "Fork Made",
						"type": "`$STRING`",
						"short": "On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "machine",
						"title": "Machine",
						"type": "`$ANY`",
						"short": "The sandbox as it is when `GET /v1/operations/{id}` is read.",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "phase",
						"title": "Phase",
						"type": "`$STRING`",
						"short": "Free text progress, e.g.",
					},
					map[string]any{
						"name": "scheduledAt",
						"title": "Scheduled At",
						"type": "`$STRING`",
						"short": "The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.",
						"format": "date-time",
					},
					map[string]any{
						"name": "state",
						"title": "State",
						"type": "`$STRING`",
						"req": true,
						"short": "`succeeded` and `failed` are terminal.",
					},
					map[string]any{
						"name": "trigger",
						"title": "Trigger",
						"type": "`$STRING`",
						"short": "Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…",
					},
					map[string]any{
						"name": "twin",
						"title": "Twin",
						"type": "`$ANY`",
						"short": "On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size).",
					},
					map[string]any{
						"name": "type",
						"title": "Type",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "operation",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/operations/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "operations",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"operations",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "wait",
											"orig": "wait",
											"type": "`$STRING`",
											"kind": "query",
											"example": "25s",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "field",
								"via": "machineId",
							},
						},
					},
				},
			},
			"org": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "allowedSpecs",
						"title": "Allowed Specs",
						"type": "`$ARRAY`",
						"short": "The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org).",
					},
					map[string]any{
						"name": "billing",
						"title": "Billing",
						"type": "`$OBJECT`",
						"short": "The org's Stripe subscription (docs/pricing.md); absent when it never had one.",
					},
					map[string]any{
						"name": "cardMissingAt",
						"title": "Card Missing At",
						"type": "`$STRING`",
						"short": "Set while a workspace has no card on file.",
						"format": "date-time",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "disabledAt",
						"title": "Disabled At",
						"type": "`$STRING`",
						"short": "Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out).",
						"format": "date-time",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "kind",
						"title": "Kind",
						"type": "`$STRING`",
						"req": true,
						"short": "`personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites.",
					},
					map[string]any{
						"name": "limits",
						"title": "Limits",
						"type": "`$OBJECT`",
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "personal",
						"title": "Personal",
						"type": "`$BOOLEAN`",
						"req": true,
						"short": "`kind` is `personal`.",
					},
					map[string]any{
						"name": "purgeAt",
						"title": "Purge At",
						"type": "`$STRING`",
						"short": "Set on a disabled workspace: when its sandboxes and snapshots are deleted.",
						"format": "date-time",
					},
					map[string]any{
						"name": "role",
						"title": "Role",
						"type": "`$STRING`",
						"short": "Your role in the org.",
					},
					map[string]any{
						"name": "tier",
						"title": "Tier",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "usage",
						"title": "Usage",
						"type": "`$OBJECT`",
						"short": "The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a…",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "org",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.orgs`",
								},
								"args": map[string]any{},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "period",
											"orig": "period",
											"type": "`$STRING`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/v1/orgs/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"port": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "access",
						"title": "Access",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "`public`: anyone with the URL.",
					},
					map[string]any{
						"name": "address",
						"title": "Address",
						"type": "`$STRING`",
						"short": "`tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI.",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$NULL`",
						"short": "Always null (public ports do not expire); kept for older in-guest instabox-port agents.",
						"deprecated": true,
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
						"short": "The publication's ID; a new one after an unpublish, an access change or a token rotation.",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "Omitted: the current name, or \"Port N\" for a new port.",
					},
					map[string]any{
						"name": "port",
						"title": "Port",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved.",
					},
					map[string]any{
						"name": "protocol",
						"title": "Protocol",
						"type": "`$STRING`",
						"short": "`http`: an HTTPS URL.",
					},
					map[string]any{
						"name": "rotateToken",
						"title": "Rotate Token",
						"type": "`$BOOLEAN`",
						"short": "With a private port: a new token, returned in the response; connections that used the old one close.",
					},
					map[string]any{
						"name": "token",
						"title": "Token",
						"type": "`$STRING`",
						"short": "A private port's token (`ibp_...`), only in the publish response that created or rotated it.",
					},
					map[string]any{
						"name": "tokenUrl",
						"title": "Token Url",
						"type": "`$STRING`",
						"short": "`url` with `?_token=<token>`: the link to share.",
						"format": "uri",
					},
					map[string]any{
						"name": "url",
						"title": "Url",
						"type": "`$STRING`",
						"req": true,
						"short": "`https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`.",
						"format": "uri",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "port",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/ports",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "ports",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"ports",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/ports",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "ports",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"ports",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.ports`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/ports",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "ports",
									},
								},
								"parts": []any{
									"v1",
									"ports",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.ports`",
								},
								"args": map[string]any{},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/machines/{id}/ports/{port}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "ports",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"ports",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
										"port": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "port",
											"type": "`$INTEGER`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"machine_id",
									},
								},
								"credential": "required",
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"process": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "command",
						"title": "Command",
						"type": "`$STRING`",
						"req": true,
						"short": "The full command line.",
					},
					map[string]any{
						"name": "cpuPercent",
						"title": "Cpu Percent",
						"type": "`$NUMBER`",
						"req": true,
					},
					map[string]any{
						"name": "elapsedSeconds",
						"title": "Elapsed Seconds",
						"type": "`$INTEGER`",
						"req": true,
						"format": "int64",
					},
					map[string]any{
						"name": "memPercent",
						"title": "Mem Percent",
						"type": "`$NUMBER`",
						"req": true,
					},
					map[string]any{
						"name": "pid",
						"title": "Pid",
						"type": "`$INTEGER`",
						"req": true,
					},
					map[string]any{
						"name": "ppid",
						"title": "Ppid",
						"type": "`$INTEGER`",
						"req": true,
					},
					map[string]any{
						"name": "user",
						"title": "User",
						"type": "`$STRING`",
						"req": true,
					},
				},
				"name": "process",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/processes",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "processes",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"processes",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.processes`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
									"query": []any{
										map[string]any{
											"name": "all",
											"orig": "all",
											"type": "`$BOOLEAN`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"secret": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "delivery",
						"title": "Delivery",
						"type": "`$STRING`",
						"req": true,
						"short": "Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443).",
					},
					map[string]any{
						"name": "hosts",
						"title": "Hosts",
						"type": "`$ARRAY`",
						"req": true,
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
						"short": "Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
						"short": "Stable identity retained by replacements; deletion and recreation makes a new ID.",
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
						"short": "A unique environment variable name within an org.",
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "size",
						"title": "Size",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Raw value size in bytes.",
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "value",
						"title": "Value",
						"type": "`$STRING`",
						"op": map[string]any{
							"update": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "UTF-8 text without NUL, at most 65536 bytes.",
						"writeOnly": true,
					},
					map[string]any{
						"name": "version",
						"title": "Version",
						"type": "`$INTEGER`",
						"req": true,
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "secret",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/secrets",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "secrets",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"secrets",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.items`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/orgs/{id}/secrets/{name}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "secrets",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"secrets",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"name": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "name",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PUT",
								"orig": "/v1/orgs/{id}/secrets/{name}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "secrets",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"secrets",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"name": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "name",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
					},
				},
			},
			"secret_import": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "delivery",
						"title": "Delivery",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443).",
					},
					map[string]any{
						"name": "hosts",
						"title": "Hosts",
						"type": "`$ARRAY`",
						"short": "Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination.",
					},
					map[string]any{
						"name": "items",
						"title": "Items",
						"type": "`$ARRAY`",
						"req": true,
					},
					map[string]any{
						"name": "values",
						"title": "Values",
						"type": "`$OBJECT`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$OBJECT`",
							},
						},
						"short": "Names and values to replace atomically; omitted names stay unchanged.",
					},
				},
				"name": "secret_import",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/secrets/import",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "secrets",
									},
									map[string]any{
										"lit": "import",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"secrets",
									"import",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
							map[string]any{
								"entity": "$.main.kit.entity.secret",
								"kind": "segment",
							},
						},
					},
				},
			},
			"snapshot": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "dataSizeBytes",
						"title": "Data Size Bytes",
						"type": "`$INTEGER`",
						"short": "The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots.",
						"format": "int64",
					},
					map[string]any{
						"name": "defaultSpec",
						"title": "Default Spec",
						"type": "`$ANY`",
						"short": "The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the…",
					},
					map[string]any{
						"name": "description",
						"title": "Description",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "error",
						"title": "Error",
						"type": "`$STRING`",
						"short": "Why a `failed` snapshot failed.",
					},
					map[string]any{
						"name": "exclusiveBytes",
						"title": "Exclusive Bytes",
						"type": "`$INTEGER`",
						"short": "No longer computed; servers leave it out.",
						"deprecated": true,
						"format": "int64",
					},
					map[string]any{
						"name": "forFork",
						"title": "For Fork",
						"type": "`$BOOLEAN`",
						"short": "Saved to fork its source (`instabox fork`, when the native fork cannot run).",
					},
					map[string]any{
						"name": "guestUser",
						"title": "Guest User",
						"type": "`$STRING`",
						"short": "The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
						"short": "`sn_...` (`im_...` for older snapshots).",
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
						"short": "Unique among the org's live snapshots.",
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"req": true,
						"short": "The org the snapshot belongs to (its source sandbox's).",
					},
					map[string]any{
						"name": "publishedAt",
						"title": "Published At",
						"type": "`$STRING`",
						"short": "When the visibility became community or official.",
						"format": "date-time",
					},
					map[string]any{
						"name": "publisherLogin",
						"title": "Publisher Login",
						"type": "`$STRING`",
						"short": "Who shared or published it.",
					},
					map[string]any{
						"name": "rootOnly",
						"title": "Root Only",
						"type": "`$BOOLEAN`",
						"short": "Save the system files only, not the storage (`/data`).",
					},
					map[string]any{
						"name": "rootSizeBytes",
						"title": "Root Size Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed.",
						"format": "int64",
					},
					map[string]any{
						"name": "sizeLocked",
						"title": "Size Locked",
						"type": "`$BOOLEAN`",
						"short": "True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`).",
					},
					map[string]any{
						"name": "sourceMachineId",
						"title": "Source Machine Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "sourceSnapshotSeq",
						"title": "Source Snapshot Seq",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped.",
						"format": "int64",
					},
					map[string]any{
						"name": "status",
						"title": "Status",
						"type": "`$STRING`",
						"req": true,
						"short": "`ready` can be used.",
					},
					map[string]any{
						"name": "template",
						"title": "Template",
						"type": "`$OBJECT`",
						"req": true,
					},
					map[string]any{
						"name": "visibility",
						"title": "Visibility",
						"type": "`$STRING`",
						"short": "Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates).",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "snapshot",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/snapshots",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "snapshots",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"snapshots",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
									},
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"idempotency_key",
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/snapshots",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "snapshots",
									},
								},
								"parts": []any{
									"v1",
									"snapshots",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.snapshots`",
								},
								"args": map[string]any{},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/snapshots/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "snapshots",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"snapshots",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/snapshots/{id}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "snapshots",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"snapshots",
									"{id}",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"header": []any{
										map[string]any{
											"name": "idempotency_key",
											"orig": "Idempotency-Key",
											"type": "`$STRING`",
											"kind": "header",
											"reqd": true,
										},
										map[string]any{
											"name": "x_confirm_delete",
											"orig": "X-Confirm-Delete",
											"type": "`$STRING`",
											"kind": "header",
										},
									},
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"idempotency_key",
									},
								},
								"credential": "required",
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "field",
								"via": "orgId",
							},
						},
					},
				},
			},
			"ssh_token": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "background",
						"title": "Background",
						"type": "`$BOOLEAN`",
						"short": "True for a background token.",
					},
					map[string]any{
						"name": "backgroundActive",
						"title": "Background Active",
						"type": "`$BOOLEAN`",
						"short": "True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake.",
					},
					map[string]any{
						"name": "command",
						"title": "Command",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "`ssh -p <port> <token>@<host>` (without `-p` on port 22).",
					},
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"op": map[string]any{
							"list": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"format": "date-time",
					},
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$STRING`",
						"short": "Absent: the token does not expire (`noExpiry`).",
						"format": "date-time",
					},
					map[string]any{
						"name": "host",
						"title": "Host",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured).",
					},
					map[string]any{
						"name": "hostKeyFingerprint",
						"title": "Host Key Fingerprint",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
						"short": "Connection ID (`cn_…`) of the token's grant.",
					},
					map[string]any{
						"name": "machineId",
						"title": "Machine Id",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "moshCommand",
						"title": "Mosh Command",
						"type": "`$STRING`",
						"short": "The same login with mosh: `mosh --ssh=\"ssh -p <port>\" <token>@<host>` (`mosh <token>@<host>` on port 22).",
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
						},
						"short": "Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes.",
					},
					map[string]any{
						"name": "noExpiry",
						"title": "No Expiry",
						"type": "`$BOOLEAN`",
						"short": "A token that works until it is revoked: the reply has no `expiresAt`.",
					},
					map[string]any{
						"name": "port",
						"title": "Port",
						"type": "`$INTEGER`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$INTEGER`",
							},
						},
					},
					map[string]any{
						"name": "revokedAt",
						"title": "Revoked At",
						"type": "`$STRING`",
						"format": "date-time",
					},
					map[string]any{
						"name": "token",
						"title": "Token",
						"type": "`$STRING`",
						"op": map[string]any{
							"create": map[string]any{
								"req": true,
								"type": "`$STRING`",
							},
						},
						"short": "`ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name.",
					},
					map[string]any{
						"name": "ttlSeconds",
						"title": "Ttl Seconds",
						"type": "`$INTEGER`",
						"short": "Default 604800 (7 days), max 2592000 (30 days).",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "ssh_token",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/ssh-tokens",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "ssh-tokens",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"ssh-tokens",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/machines/{id}/ssh-tokens",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "ssh-tokens",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"ssh-tokens",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.tokens`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/machines/{id}/ssh-tokens/{tokenID}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "ssh-tokens",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"ssh-tokens",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
										"tokenID": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "tokenID",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"machine_id",
									},
								},
								"credential": "required",
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
						},
					},
				},
			},
			"template": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "arch",
						"title": "Arch",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "capabilities",
						"title": "Capabilities",
						"type": "`$ARRAY`",
						"short": "`identity-reset`: its sandboxes can be snapshotted.",
					},
					map[string]any{
						"name": "creatable",
						"title": "Creatable",
						"type": "`$BOOLEAN`",
						"short": "Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`.",
					},
					map[string]any{
						"name": "default",
						"title": "Default",
						"type": "`$BOOLEAN`",
						"short": "This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser).",
					},
					map[string]any{
						"name": "defaultSpec",
						"title": "Default Spec",
						"type": "`$OBJECT`",
						"req": true,
						"short": "A sandbox's size.",
					},
					map[string]any{
						"name": "description",
						"title": "Description",
						"type": "`$STRING`",
					},
					map[string]any{
						"name": "digest",
						"title": "Digest",
						"type": "`$STRING`",
						"req": true,
						"short": "sha256:<rootfs sha>",
					},
					map[string]any{
						"name": "gpu",
						"title": "Gpu",
						"type": "`$BOOLEAN`",
						"short": "A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template.",
					},
					map[string]any{
						"name": "gpuMode",
						"title": "Gpu Mode",
						"type": "`$STRING`",
						"short": "On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal).",
					},
					map[string]any{
						"name": "gpuTypes",
						"title": "Gpu Types",
						"type": "`$ARRAY`",
						"short": "On a GPU template, the GPU types a create from it may ask for.",
					},
					map[string]any{
						"name": "hidden",
						"title": "Hidden",
						"type": "`$BOOLEAN`",
						"short": "This template is no longer offered for new sandboxes: a create naming it is refused.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "kernel",
						"title": "Kernel",
						"type": "`$STRING`",
						"short": "The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it.",
					},
					map[string]any{
						"name": "latest",
						"title": "Latest",
						"type": "`$BOOLEAN`",
						"short": "This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id.",
					},
					map[string]any{
						"name": "minimumLease",
						"title": "Minimum Lease",
						"type": "`$ANY`",
						"short": "On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest).",
					},
					map[string]any{
						"name": "os",
						"title": "Os",
						"type": "`$STRING`",
						"short": "The template's guest OS.",
					},
					map[string]any{
						"name": "ownSize",
						"title": "Own Size",
						"type": "`$BOOLEAN`",
						"short": "This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes.",
					},
					map[string]any{
						"name": "pool",
						"title": "Pool",
						"type": "`$STRING`",
						"short": "Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit.",
					},
					map[string]any{
						"name": "preboot",
						"title": "Preboot",
						"type": "`$BOOLEAN`",
						"short": "New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`).",
					},
					map[string]any{
						"name": "prebootSpecs",
						"title": "Preboot Specs",
						"type": "`$ARRAY`",
						"short": "The sizes `preboot` applies to.",
					},
					map[string]any{
						"name": "restricted",
						"title": "Restricted",
						"type": "`$BOOLEAN`",
						"short": "An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template).",
					},
					map[string]any{
						"name": "runtime",
						"title": "Runtime",
						"type": "`$OBJECT`",
						"short": "Software baked into the template, e.g.",
					},
					map[string]any{
						"name": "sizes",
						"title": "Sizes",
						"type": "`$ARRAY`",
						"short": "A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s).",
					},
					map[string]any{
						"name": "staged",
						"title": "Staged",
						"type": "`$BOOLEAN`",
						"short": "A new version on its way to the hosts: a create may name it with `templateVersion`.",
					},
					map[string]any{
						"name": "version",
						"title": "Version",
						"type": "`$STRING`",
						"req": true,
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "template",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/templates",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "templates",
									},
								},
								"parts": []any{
									"v1",
									"templates",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.templates`",
								},
								"args": map[string]any{
									"query": []any{
										map[string]any{
											"name": "org_id",
											"orig": "orgId",
											"type": "`$STRING`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"upload_url": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "expiresAt",
						"title": "Expires At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "expiresInSeconds",
						"title": "Expires In Seconds",
						"type": "`$INTEGER`",
						"short": "Lifetime; default 900.",
					},
					map[string]any{
						"name": "maxBytes",
						"title": "Max Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "The largest body the URL takes (5 GiB).",
						"format": "int64",
					},
					map[string]any{
						"name": "method",
						"title": "Method",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "mode",
						"title": "Mode",
						"type": "`$STRING`",
						"short": "Octal permissions, for example 0755 (default an existing file's, else 0644).",
					},
					map[string]any{
						"name": "parents",
						"title": "Parents",
						"type": "`$BOOLEAN`",
						"short": "Create missing parent directories.",
					},
					map[string]any{
						"name": "path",
						"title": "Path",
						"type": "`$STRING`",
						"req": true,
						"short": "Absolute path of the file to write.",
					},
					map[string]any{
						"name": "url",
						"title": "Url",
						"type": "`$STRING`",
						"req": true,
						"short": "PUT the file's raw bytes here; it carries its own credential.",
					},
				},
				"name": "upload_url",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/machines/{id}/files/upload-url",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "machines",
									},
									map[string]any{
										"var": "machine_id",
									},
									map[string]any{
										"lit": "files",
									},
									map[string]any{
										"lit": "upload-url",
									},
								},
								"parts": []any{
									"v1",
									"machines",
									"{machine_id}",
									"files",
									"upload-url",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "machine_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "machine_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"machine_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.machine",
								"kind": "param",
							},
							map[string]any{
								"entity": "$.main.kit.entity.file",
								"kind": "segment",
							},
						},
					},
				},
			},
			"usage": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "allocatedDiskGiB",
						"title": "Allocated Disk Gi B",
						"type": "`$INTEGER`",
						"short": "The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on.",
					},
					map[string]any{
						"name": "computedAt",
						"title": "Computed At",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"req": true,
						"short": "When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed.",
						"format": "date-time",
					},
					map[string]any{
						"name": "cost",
						"title": "Cost",
						"type": "`$ANY`",
						"short": "This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit…",
					},
					map[string]any{
						"name": "exclusiveBytes",
						"title": "Exclusive Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "No longer computed: always 0.",
						"deprecated": true,
						"format": "int64",
					},
					map[string]any{
						"name": "images",
						"title": "Images",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Deprecated: `snapshots` (same value).",
						"deprecated": true,
					},
					map[string]any{
						"name": "limits",
						"title": "Limits",
						"type": "`$OBJECT`",
						"req": true,
						"short": "Your limits.",
					},
					map[string]any{
						"name": "logicalBytes",
						"title": "Logical Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated).",
						"format": "int64",
					},
					map[string]any{
						"name": "machines",
						"title": "Machines",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Your sandboxes, in any state.",
					},
					map[string]any{
						"name": "org",
						"title": "Org",
						"type": "`$ANY`",
						"short": "The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`.",
					},
					map[string]any{
						"name": "snapshots",
						"title": "Snapshots",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Your snapshots.",
					},
					map[string]any{
						"name": "storage",
						"title": "Storage",
						"type": "`$ANY`",
						"short": "storedBytes by sandbox, from the same measurement (no longer updated).",
					},
					map[string]any{
						"name": "storedBytes",
						"title": "Stored Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`.",
						"format": "int64",
					},
				},
				"name": "usage",
				"op": map[string]any{
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/usage",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "usage",
									},
								},
								"parts": []any{
									"v1",
									"usage",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"query": []any{
										map[string]any{
											"name": "org",
											"orig": "org",
											"type": "`$STRING`",
											"kind": "query",
											"field": true,
										},
									},
								},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{},
				},
			},
			"usage_machine": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "computeUSD",
						"title": "Compute Usd",
						"type": "`$NUMBER`",
						"req": true,
						"short": "vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox.",
					},
					map[string]any{
						"name": "deletedAt",
						"title": "Deleted At",
						"type": "`$STRING`",
						"short": "When the sandbox was deleted; absent for a live one.",
						"format": "date-time",
					},
					map[string]any{
						"name": "diskGiBSeconds",
						"title": "Disk Gi B Seconds",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Disk (`/data`) size times the seconds the sandbox existed at that size in the window.",
						"format": "int64",
					},
					map[string]any{
						"name": "diskUSD",
						"title": "Disk Usd",
						"type": "`$NUMBER`",
						"req": true,
						"short": "That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan.",
					},
					map[string]any{
						"name": "egressBytes",
						"title": "Egress Bytes",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`.",
						"format": "int64",
					},
					map[string]any{
						"name": "egressUSD",
						"title": "Egress Usd",
						"type": "`$NUMBER`",
						"req": true,
						"short": "Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox.",
					},
					map[string]any{
						"name": "free",
						"title": "Free",
						"type": "`$BOOLEAN`",
						"req": true,
						"short": "A free sandbox; its compute, disk and egress are not billed.",
					},
					map[string]any{
						"name": "gpuSeconds",
						"title": "Gpu Seconds",
						"type": "`$INTEGER`",
						"short": "GPUs times running seconds in the window; absent without GPUs.",
						"format": "int64",
					},
					map[string]any{
						"name": "gpuType",
						"title": "Gpu Type",
						"type": "`$STRING`",
						"short": "Their GPU type; absent without one.",
					},
					map[string]any{
						"name": "gpuUSD",
						"title": "Gpu Usd",
						"type": "`$NUMBER`",
						"short": "Its GPU time at the type's price per GPU-hour; absent without GPUs.",
					},
					map[string]any{
						"name": "gpus",
						"title": "Gpus",
						"type": "`$INTEGER`",
						"short": "The sandbox's GPUs; absent without one.",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "memGiBSeconds",
						"title": "Mem Gi B Seconds",
						"type": "`$NUMBER`",
						"req": true,
						"short": "Memory GiB times running seconds.",
					},
					map[string]any{
						"name": "metadata",
						"title": "Metadata",
						"type": "`$OBJECT`",
						"req": true,
						"short": "The sandbox's metadata; `{}` without any.",
					},
					map[string]any{
						"name": "name",
						"title": "Name",
						"type": []any{
							"`$ONE`",
							[]any{
								"`$STRING`",
								"`$NULL`",
							},
						},
						"req": true,
						"short": "The sandbox's name; null for a sandbox since moved to another workspace.",
					},
					map[string]any{
						"name": "runningSeconds",
						"title": "Running Seconds",
						"type": "`$INTEGER`",
						"req": true,
						"short": "Seconds the sandbox was running in the window.",
						"format": "int64",
					},
					map[string]any{
						"name": "vcpuSeconds",
						"title": "Vcpu Seconds",
						"type": "`$INTEGER`",
						"req": true,
						"short": "vCPUs times running seconds.",
						"format": "int64",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "usage_machine",
				"op": map[string]any{
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/usage/machines",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "usage",
									},
									map[string]any{
										"lit": "machines",
									},
								},
								"parts": []any{
									"v1",
									"usage",
									"machines",
								},
								"rename": map[string]any{},
								"transform": map[string]any{
									"page": map[string]any{
										"total": "`body.total`",
									},
									"req": "`reqdata`",
									"res": "`body.machines`",
								},
								"args": map[string]any{
									"query": []any{
										map[string]any{
											"name": "from",
											"orig": "from",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "limit",
											"orig": "limit",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 20,
										},
										map[string]any{
											"name": "metadata",
											"orig": "metadata",
											"type": "`$ARRAY`",
											"kind": "query",
											"field": true,
										},
										map[string]any{
											"name": "offset",
											"orig": "offset",
											"type": "`$INTEGER`",
											"kind": "query",
											"example": 0,
										},
										map[string]any{
											"name": "order",
											"orig": "order",
											"type": "`$STRING`",
											"kind": "query",
											"example": "desc",
										},
										map[string]any{
											"name": "org",
											"orig": "org",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "q",
											"orig": "q",
											"type": "`$STRING`",
											"kind": "query",
										},
										map[string]any{
											"name": "sort",
											"orig": "sort",
											"type": "`$STRING`",
											"kind": "query",
											"example": "computeUSD",
										},
										map[string]any{
											"name": "to",
											"orig": "to",
											"type": "`$STRING`",
											"kind": "query",
										},
									},
								},
								"select": map[string]any{},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.usage",
								"kind": "segment",
							},
						},
					},
				},
			},
			"webhook": map[string]any{
				"fields": []any{
					map[string]any{
						"name": "createdAt",
						"title": "Created At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "description",
						"title": "Description",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$STRING`",
							},
							"update": map[string]any{
								"type": "`$STRING`",
							},
						},
					},
					map[string]any{
						"name": "disabledReason",
						"title": "Disabled Reason",
						"type": "`$STRING`",
						"short": "Why the server disabled it: every attempt failed for 5 days.",
					},
					map[string]any{
						"name": "enabled",
						"title": "Enabled",
						"type": "`$BOOLEAN`",
						"req": true,
						"op": map[string]any{
							"create": map[string]any{
								"type": "`$BOOLEAN`",
							},
							"update": map[string]any{
								"type": "`$BOOLEAN`",
							},
						},
					},
					map[string]any{
						"name": "events",
						"title": "Events",
						"type": "`$ARRAY`",
						"req": true,
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$ARRAY`",
							},
						},
					},
					map[string]any{
						"name": "failingSince",
						"title": "Failing Since",
						"type": "`$STRING`",
						"short": "The first failed attempt since the last success.",
						"format": "date-time",
					},
					map[string]any{
						"name": "id",
						"title": "Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "orgId",
						"title": "Org Id",
						"type": "`$STRING`",
						"req": true,
					},
					map[string]any{
						"name": "secret",
						"title": "Secret",
						"type": "`$STRING`",
						"short": "The signing secret (`whsec_` + base64 key), only in the responses of create and rotate.",
					},
					map[string]any{
						"name": "updatedAt",
						"title": "Updated At",
						"type": "`$STRING`",
						"req": true,
						"format": "date-time",
					},
					map[string]any{
						"name": "url",
						"title": "Url",
						"type": "`$STRING`",
						"req": true,
						"op": map[string]any{
							"update": map[string]any{
								"type": "`$STRING`",
							},
						},
						"format": "uri",
					},
				},
				"id": map[string]any{
					"field": "id",
					"name": "id",
				},
				"name": "webhook",
				"op": map[string]any{
					"create": map[string]any{
						"input": "data",
						"name": "create",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/webhooks/{webhookId}/rotate",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "rotate",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
									"{id}",
									"rotate",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"webhookId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "webhookId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "rotate",
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/webhooks/{webhookId}/test",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "id",
									},
									map[string]any{
										"lit": "test",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
									"{id}",
									"test",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"webhookId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "webhookId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"$action": "test",
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
							map[string]any{
								"kind": "http",
								"method": "POST",
								"orig": "/v1/orgs/{id}/webhooks",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"list": map[string]any{
						"input": "data",
						"name": "list",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/webhooks",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body.items`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"load": map[string]any{
						"input": "data",
						"name": "load",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "GET",
								"orig": "/v1/orgs/{id}/webhooks/{webhookId}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"webhookId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "webhookId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
					"remove": map[string]any{
						"input": "data",
						"name": "remove",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "DELETE",
								"orig": "/v1/orgs/{id}/webhooks/{webhookId}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"webhookId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "webhookId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
							},
						},
					},
					"update": map[string]any{
						"input": "data",
						"name": "update",
						"points": []any{
							map[string]any{
								"kind": "http",
								"method": "PATCH",
								"orig": "/v1/orgs/{id}/webhooks/{webhookId}",
								"segments": []any{
									map[string]any{
										"lit": "v1",
									},
									map[string]any{
										"lit": "orgs",
									},
									map[string]any{
										"var": "org_id",
									},
									map[string]any{
										"lit": "webhooks",
									},
									map[string]any{
										"var": "id",
									},
								},
								"parts": []any{
									"v1",
									"orgs",
									"{org_id}",
									"webhooks",
									"{id}",
								},
								"rename": map[string]any{
									"param": map[string]any{
										"id": "org_id",
										"webhookId": "id",
									},
								},
								"transform": map[string]any{
									"req": "`reqdata`",
									"res": "`body`",
								},
								"args": map[string]any{
									"params": []any{
										map[string]any{
											"name": "id",
											"orig": "webhookId",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
										map[string]any{
											"name": "org_id",
											"orig": "id",
											"type": "`$STRING`",
											"kind": "param",
											"reqd": true,
										},
									},
								},
								"select": map[string]any{
									"exist": []any{
										"id",
										"org_id",
									},
								},
								"credential": "required",
								"response": map[string]any{
									"kind": "json",
									"media": "application/json",
								},
							},
						},
					},
				},
				"relations": map[string]any{
					"ancestors": []any{
						[]any{
							map[string]any{
								"entity": "$.main.kit.entity.org",
								"kind": "param",
							},
						},
					},
				},
			},
		},
		"servers": []any{
			map[string]any{
				"name": "0",
				"url": "https://api.instabox.sh",
			},
		},
		"needs": []any{
			"apikey",
		},
		"schemes": []any{
			map[string]any{
				"name": "bearerAuth",
				"kind": "key",
				"credential": []any{},
				"needs": []any{
					"apikey",
				},
				"auth": map[string]any{
					"prefix": "Bearer",
				},
			},
			map[string]any{
				"name": "apiKey",
				"kind": "key",
				"credential": []any{},
				"needs": []any{
					"apikey",
				},
				"auth": map[string]any{
					"prefix": "",
					"in": "header",
					"name": "X-API-Key",
				},
			},
			map[string]any{
				"name": "sessionCookie",
				"kind": "key",
				"credential": []any{},
				"needs": []any{},
				"auth": map[string]any{
					"prefix": "",
					"in": "cookie",
					"name": "instabox_session",
				},
			},
			map[string]any{
				"name": "portAgent",
				"kind": "key",
				"credential": []any{},
				"needs": []any{
					"apikey",
				},
				"auth": map[string]any{
					"prefix": "Bearer",
					"in": "header",
					"name": "Authorization",
				},
			},
		},
	}
}

// The plugin definitions the model selected per feature, as []any so a
// feature package can consume them without core naming its types. Empty
// when no active feature declares active plugin groups for this target.
var featurePlugins = map[string][]any{
}

// FeaturePlugins is the definitions list for one feature's chain.
func FeaturePlugins(name string) []any {
	return featurePlugins[name]
}

var (
	sharedConfigOnce sync.Once
	sharedConfigVal  map[string]any
)

// SharedConfig returns the process-wide config, built once on first use.
// The SDK reads the config on every request and never writes to it, so one
// instance is shared by every client rather than rebuilt per client.
//
// The returned map is shared: treat it as read-only. Callers that need to
// mutate should use MakeConfig, which always returns a fresh copy.
func SharedConfig() map[string]any {
	sharedConfigOnce.Do(func() {
		sharedConfigVal = MakeConfig()
	})
	return sharedConfigVal
}

func makeFeature(name string) Feature {
	switch name {
	case "debug":
		if NewDebugFeatureFunc != nil {
			return NewDebugFeatureFunc()
		}
	case "idempotency":
		if NewIdempotencyFeatureFunc != nil {
			return NewIdempotencyFeatureFunc()
		}
	case "metrics":
		if NewMetricsFeatureFunc != nil {
			return NewMetricsFeatureFunc()
		}
	case "paging":
		if NewPagingFeatureFunc != nil {
			return NewPagingFeatureFunc()
		}
	case "ratelimit":
		if NewRatelimitFeatureFunc != nil {
			return NewRatelimitFeatureFunc()
		}
	case "retry":
		if NewRetryFeatureFunc != nil {
			return NewRetryFeatureFunc()
		}
	case "secrets":
		if NewSecretsFeatureFunc != nil {
			return NewSecretsFeatureFunc()
		}
	case "test":
		if NewTestFeatureFunc != nil {
			return NewTestFeatureFunc()
		}
	case "timeout":
		if NewTimeoutFeatureFunc != nil {
			return NewTimeoutFeatureFunc()
		}
	default:
		if NewBaseFeatureFunc != nil {
			return NewBaseFeatureFunc()
		}
	}
	return nil
}
