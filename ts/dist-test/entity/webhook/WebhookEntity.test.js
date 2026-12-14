"use strict";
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
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const node_path_1 = __importDefault(require("node:path"));
const Fs = __importStar(require("node:fs"));
const node_test_1 = require("node:test");
const node_assert_1 = __importDefault(require("node:assert"));
const live_runner_1 = require("../../live-runner");
const live_entity_1 = require("../../live-entity");
const __1 = require("../../..");
const utility_1 = require("../../utility");
const index_1 = require("../../utility/index");
(0, utility_1.loadEnvLocal)(__dirname + '/../../../../.env.local');
(0, node_test_1.describe)('WebhookEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Webhook();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Webhook().list({ "org_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.InstaboxSDK.test();
        const given = { org_id: "route101" };
        const dflt = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }));
        for (const [ent, data] of [[client.Webhook(given), {}], [client.Webhook(), given], [dflt.Webhook(), {}]]) {
            const explain = {};
            await ent.create({ ...data }, { explain });
            for (const val of Object.values(given)) {
                (0, node_assert_1.default)(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url));
            }
        }
    });
    (0, node_test_1.test)('direct-route', async () => {
        const given = { org_id: "route101" };
        const fetchdef = await __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }))
            .prepare({ path: "/v1/orgs/{id}/webhooks", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['create', 'list', 'update', 'load', 'remove']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'webhook.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "t": "`$STRING`", "key$": "createdAt", "index$": 0 }, "description": { "a": true, "h": "Description", "n": "description", "op": { "create": { "req": false, "type": "`$STRING`" }, "update": { "req": false, "type": "`$STRING`" } }, "r": true, "t": "`$STRING`", "key$": "description", "index$": 1 }, "disabledReason": { "a": true, "h": "Disabled Reason", "n": "disabledReason", "r": false, "sh": "Why the server disabled it: every attempt failed for 5 days.", "t": "`$STRING`", "key$": "disabledReason", "index$": 2 }, "enabled": { "a": true, "h": "Enabled", "n": "enabled", "op": { "create": { "req": false, "type": "`$BOOLEAN`" }, "update": { "req": false, "type": "`$BOOLEAN`" } }, "r": true, "t": "`$BOOLEAN`", "key$": "enabled", "index$": 3 }, "events": { "a": true, "h": "Events", "n": "events", "op": { "update": { "req": false, "type": "`$ARRAY`" } }, "r": true, "t": "`$ARRAY`", "key$": "events", "index$": 4 }, "failingSince": { "a": true, "fo": "date-time", "h": "Failing Since", "n": "failingSince", "r": false, "sh": "The first failed attempt since the last success.", "t": "`$STRING`", "key$": "failingSince", "index$": 5 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "t": "`$STRING`", "key$": "id", "index$": 6 }, "orgId": { "a": true, "h": "Org Id", "n": "orgId", "r": true, "t": "`$STRING`", "key$": "orgId", "index$": 7 }, "secret": { "a": true, "h": "Secret", "n": "secret", "r": false, "sh": "The signing secret (`whsec_` + base64 key), only in the responses of create and rotate.", "t": "`$STRING`", "key$": "secret", "index$": 8 }, "updatedAt": { "a": true, "fo": "date-time", "h": "Updated At", "n": "updatedAt", "r": true, "t": "`$STRING`", "key$": "updatedAt", "index$": 9 }, "url": { "a": true, "fo": "uri", "h": "Url", "n": "url", "op": { "update": { "req": false, "type": "`$STRING`" } }, "r": true, "t": "`$STRING`", "key$": "url", "index$": 10 } }, "id": { "field": "id", "name": "id" }, "name": "webhook", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "co": { "id": "POST /v1/orgs/{id}/webhooks/{webhookId}/rotate", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "webhookId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/v1/orgs/{id}/webhooks/{webhookId}/rotate", "q": { "$action": "rotate", "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "webhookId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }, { "var": "id" }, { "lit": "rotate" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }, { "a": true, "co": { "id": "POST /v1/orgs/{id}/webhooks/{webhookId}/test", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "webhookId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/v1/orgs/{id}/webhooks/{webhookId}/test", "q": { "$action": "test", "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "webhookId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }, { "var": "id" }, { "lit": "test" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 1 }, { "a": true, "bf": ["description", "enabled", "events", "url"], "co": { "id": "POST /v1/orgs/{id}/webhooks", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/v1/orgs/{id}/webhooks", "q": { "exist": ["org_id"] }, "r": { "param": { "id": "org_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 2 }], "key$": "create" }, "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}/webhooks", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}/webhooks", "q": { "exist": ["org_id"] }, "r": { "param": { "id": "org_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }], "t": { "req": "`reqdata`", "res": "`body.items`" }, "index$": 0 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}/webhooks/{webhookId}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "webhookId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}/webhooks/{webhookId}", "q": { "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "webhookId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /v1/orgs/{id}/webhooks/{webhookId}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "webhookId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "DELETE", "o": "/v1/orgs/{id}/webhooks/{webhookId}", "q": { "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "webhookId": "id" } }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "bf": ["description", "enabled", "events", "url"], "co": { "id": "PATCH /v1/orgs/{id}/webhooks/{webhookId}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "webhookId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "PATCH", "o": "/v1/orgs/{id}/webhooks/{webhookId}", "q": { "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "webhookId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.org", "kind": "param" }]] }, "key$": "webhook", "fact": { "desc": { "cell": "A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.", "code": "`A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.`", "codecell": "`A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.`", "flat": "A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.", "inline": "A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.", "label": "A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.", "link": "A%20workspace's%20webhook%20endpoint.%20The%20rotate%20action%20gives%20it%20a%20new%20signing%20secret,%20and%20the%20test%20action%20queues%20a%20test%20event.", "raw": "A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.", "text": "A workspace's webhook endpoint. The rotate action gives it a new signing secret, and the test action queues a test event.", "vendor": false } }, "name__orig": "webhook", "Name": "Webhook", "name_": "webhook", "name-": "webhook", "NAME": "WEBHOOK", "index$": 37 }, { "active": true, "entity": "webhook", "key$": "BasicWebhookFlow", "kind": "basic", "name": "BasicWebhookFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "webhook_ref01" }, "m": { "org_id": "org01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": {}, "m": { "org_id": "org01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "webhook_ref01" } }], "index$": 1 }, { "a": true, "d": { "org_id": "org01" }, "i": { "ref": "webhook_ref01", "srcdatavar": "webhook_ref01_data", "suffix": "_up0", "textfield": "createdAt" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-webhook_ref01" } }], "v": [], "index$": 2 }, { "a": true, "d": {}, "i": { "ref": "webhook_ref01", "srcdatavar": "webhook_ref01_data", "suffix": "_dt0" }, "m": { "id": "webhook01", "org_id": "org01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-webhook_ref01" } }], "index$": 3, "route": "GET /v1/orgs/{id}/webhooks/{webhookId}", "record": {} }, { "a": true, "d": {}, "i": { "ref": "webhook_ref01", "suffix": "_rm0" }, "m": { "id": "webhook01", "org_id": "org01" }, "o": "remove", "s": [], "v": [], "index$": 4 }, { "a": true, "d": {}, "i": { "suffix": "_rt0" }, "m": { "org_id": "org01" }, "o": "list", "s": [], "v": [{ "apply": "ItemNotExists", "def": { "ref": "webhook_ref01" } }], "index$": 5 }] }, 'Webhook', { "POST /v1/orgs/{id}/webhooks/{webhookId}/rotate": { "protocol": "http", "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "webhookId", "required": true, "schema": { "type": "string" }, "index$": 1 }] }, "POST /v1/orgs/{id}/webhooks/{webhookId}/test": { "protocol": "http", "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "webhookId", "required": true, "schema": { "type": "string" }, "index$": 1 }] }, "POST /v1/orgs/{id}/webhooks": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "description": { "maxLength": 200, "type": "string", "key$": "description" }, "enabled": { "default": true, "type": "boolean", "key$": "enabled" }, "events": { "items": { "enum": ["sandbox.created", "sandbox.started", "sandbox.stopped", "sandbox.suspended", "sandbox.error", "sandbox.deleted", "snapshot.created", "snapshot.failed", "snapshot.deleted"], "type": "string", "x-ref": "#/components/schemas/WebhookEventType" }, "minItems": 1, "type": "array", "key$": "events" }, "url": { "format": "uri", "maxLength": 2048, "type": "string", "key$": "url" } }, "required": ["url", "events"], "type": "object", "x-ref": "#/components/schemas/CreateWebhookRequest" } } }, "required": true }, "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] }, "GET /v1/orgs/{id}/webhooks": { "protocol": "http", "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] }, "GET /v1/orgs/{id}/webhooks/{webhookId}": { "protocol": "http", "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "webhookId", "required": true, "schema": { "type": "string" }, "index$": 1 }] }, "DELETE /v1/orgs/{id}/webhooks/{webhookId}": { "protocol": "http", "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "webhookId", "required": true, "schema": { "type": "string" }, "index$": 1 }] }, "PATCH /v1/orgs/{id}/webhooks/{webhookId}": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "description": { "maxLength": 200, "type": "string", "key$": "description" }, "enabled": { "type": "boolean", "key$": "enabled" }, "events": { "items": { "enum": ["sandbox.created", "sandbox.started", "sandbox.stopped", "sandbox.suspended", "sandbox.error", "sandbox.deleted", "snapshot.created", "snapshot.failed", "snapshot.deleted"], "type": "string", "x-ref": "#/components/schemas/WebhookEventType" }, "minItems": 1, "type": "array", "key$": "events" }, "url": { "format": "uri", "maxLength": 2048, "type": "string", "key$": "url" } }, "type": "object", "x-ref": "#/components/schemas/UpdateWebhookRequest" } } }, "required": true }, "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "webhookId", "required": true, "schema": { "type": "string" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "webhook.create.0": "GET-only live run: needs POST /v1/orgs/{id}/webhooks/{webhookId}/rotate", "webhook.update.2": "GET-only live run: needs PATCH /v1/orgs/{id}/webhooks/{webhookId}", "webhook.remove.4": "GET-only live run: needs DELETE /v1/orgs/{id}/webhooks/{webhookId}", "webhook.list.5": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const webhook_ref01_ent = client.Webhook();
        let webhook_ref01_data = setup.data.new.webhook['webhook_ref01'];
        webhook_ref01_data['org_id'] = setup.idmap['org01'];
        webhook_ref01_data = (await webhook_ref01_ent.create(webhook_ref01_data)).data();
        (0, node_assert_1.default)(null != webhook_ref01_data.id);
        // LIST
        const webhook_ref01_match = {};
        webhook_ref01_match['org_id'] = setup.idmap['org01'];
        const webhook_ref01_list = (await webhook_ref01_ent.list(webhook_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(webhook_ref01_list, { id: webhook_ref01_data.id })));
        // UPDATE
        const webhook_ref01_data_up0 = {};
        webhook_ref01_data_up0.id = webhook_ref01_data.id;
        webhook_ref01_data_up0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01'];
        const webhook_ref01_markdef_up0 = { name: 'createdAt', value: 'Mark01-webhook_ref01_' + setup.now };
        webhook_ref01_data_up0[webhook_ref01_markdef_up0.name] = webhook_ref01_markdef_up0.value;
        const webhook_ref01_resdata_up0 = (await webhook_ref01_ent.update(webhook_ref01_data_up0)).data();
        (0, node_assert_1.default)(webhook_ref01_resdata_up0.id === webhook_ref01_data_up0.id);
        (0, node_assert_1.default)(webhook_ref01_resdata_up0[webhook_ref01_markdef_up0.name] === webhook_ref01_markdef_up0.value);
        // LOAD
        const webhook_ref01_match_dt0 = {};
        webhook_ref01_match_dt0.id = webhook_ref01_data.id;
        webhook_ref01_match_dt0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01'];
        const webhook_ref01_data_dt0 = (await webhook_ref01_ent.load(webhook_ref01_match_dt0)).data();
        (0, node_assert_1.default)(webhook_ref01_data_dt0.id === webhook_ref01_data.id);
        // REMOVE
        const webhook_ref01_match_rm0 = { id: webhook_ref01_data.id };
        webhook_ref01_match_rm0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01'];
        await webhook_ref01_ent.remove(webhook_ref01_match_rm0);
        // LIST
        const webhook_ref01_match_rt0 = {};
        webhook_ref01_match_rt0['org_id'] = setup.idmap['org01'];
        const webhook_ref01_list_rt0 = (await webhook_ref01_ent.list(webhook_ref01_match_rt0)).map((e) => e.data());
        (0, node_assert_1.default)(isempty(select(webhook_ref01_list_rt0, { id: webhook_ref01_data.id })));
    });
    // <[SLOT:file]>
});
// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT = true;
function basicSetup(extra) {
    // TODO: fix test def options
    const options = {}; // null
    // TODO: needs test utility to resolve path
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/webhook/WebhookTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['webhook01', 'webhook02', 'webhook03', 'org01', 'org02', 'org03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_WEBHOOK_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_WEBHOOK_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_WEBHOOK_ENTID'];
        idmap = rawIds && rawIds.trim() ? JSON.parse(rawIds) : {};
        if (!idmap || Array.isArray(idmap) || typeof idmap !== 'object') {
            throw new Error('Live ENTID must be a JSON object');
        }
        client = new __1.InstaboxSDK((0, index_1.atPath)(merge([
            // FIRST, so the generated fields below win: sdk-test-control.json's
            // test.client.options adds to the live client, it does not redirect it.
            (0, utility_1.liveClientOptions)(),
            {
                apikey: env.INSTABOX_APIKEY,
            },
            // 'extra || {}', not a bare 'extra': struct.merge returns UNDEFINED when the
            // last entry is undefined, and basicSetup is normally called with no
            // argument at all - so a bare 'extra' silently discarded the apikey
            // and server values above and handed the SDK undefined. Harmless
            // while there was nothing in that object; not harmless now.
            extra || {},
            { system: { fetch: transport.fetch } }
        ])));
    }
    const setup = {
        idmap,
        env,
        options,
        client,
        struct,
        data: entityData,
        explain: 'TRUE' === env.INSTABOX_TEST_EXPLAIN,
        live,
        transport,
        now: Date.now(),
    };
    return setup;
}
//# sourceMappingURL=WebhookEntity.test.js.map