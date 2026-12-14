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
(0, node_test_1.describe)('DeliveryEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Delivery();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Delivery().list({ "org_id": 1, "webhook_id": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'delivery.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "attemptLog": { "a": true, "h": "Attempt Log", "n": "attemptLog", "r": true, "t": "`$ARRAY`", "key$": "attemptLog", "index$": 0 }, "attempts": { "a": true, "h": "Attempts", "n": "attempts", "r": true, "t": "`$INTEGER`", "key$": "attempts", "index$": 1 }, "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "t": "`$STRING`", "key$": "createdAt", "index$": 2 }, "eventId": { "a": true, "h": "Event Id", "n": "eventId", "r": true, "t": "`$STRING`", "key$": "eventId", "index$": 3 }, "eventType": { "a": true, "h": "Event Type", "n": "eventType", "r": true, "t": "`$STRING`", "key$": "eventType", "index$": 4 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "t": "`$STRING`", "key$": "id", "index$": 5 }, "lastAttemptAt": { "a": true, "fo": "date-time", "h": "Last Attempt At", "n": "lastAttemptAt", "r": false, "t": "`$STRING`", "key$": "lastAttemptAt", "index$": 6 }, "lastError": { "a": true, "h": "Last Error", "n": "lastError", "r": false, "t": "`$STRING`", "key$": "lastError", "index$": 7 }, "lastStatus": { "a": true, "h": "Last Status", "n": "lastStatus", "r": false, "t": "`$INTEGER`", "key$": "lastStatus", "index$": 8 }, "nextAttemptAt": { "a": true, "fo": "date-time", "h": "Next Attempt At", "n": "nextAttemptAt", "r": false, "sh": "Pending only.", "t": "`$STRING`", "key$": "nextAttemptAt", "index$": 9 }, "payload": { "a": true, "h": "Payload", "n": "payload", "r": true, "sh": "The body of every webhook request.", "t": "`$OBJECT`", "key$": "payload", "index$": 10 }, "retryable": { "a": true, "h": "Retryable", "n": "retryable", "r": true, "sh": "Whether POST .../retry would queue this delivery now: false while it is pending, and once its event is too old to retry (409 operation_conflict otherwise).", "t": "`$BOOLEAN`", "key$": "retryable", "index$": 11 }, "state": { "a": true, "h": "State", "n": "state", "r": true, "t": "`$STRING`", "key$": "state", "index$": 12 } }, "id": { "field": "id", "name": "id" }, "name": "delivery", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}/webhooks/{webhookId}/deliveries", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "webhook_id", "or": "webhookId", "r": true, "t": "`$STRING`", "index$": 1 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "cursor", "or": "cursor", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": 20, "explode": true, "k": "query", "n": "limit", "or": "limit", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}/webhooks/{webhookId}/deliveries", "q": { "exist": ["org_id", "webhook_id"] }, "r": { "param": { "id": "org_id", "webhookId": "webhook_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }, { "var": "webhook_id" }, { "lit": "deliveries" }], "t": { "page": { "cursor": "`body.nextCursor`" }, "req": "`reqdata`", "res": "`body.items`" }, "index$": 0 }], "key$": "list" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "co": { "id": "POST /v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "deliveryId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }, { "a": true, "k": "param", "n": "webhook_id", "or": "webhookId", "r": true, "t": "`$STRING`", "index$": 2 }] }, "k": "http", "m": "POST", "o": "/v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry", "q": { "$action": "retry", "exist": ["id", "org_id", "webhook_id"] }, "r": { "param": { "deliveryId": "id", "id": "org_id", "webhookId": "webhook_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "webhooks" }, { "var": "webhook_id" }, { "lit": "deliveries" }, { "var": "id" }, { "lit": "retry" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.org", "kind": "param" }, { "entity": "$.main.kit.entity.webhook", "kind": "param" }]] }, "key$": "delivery", "fact": { "desc": { "cell": "One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.", "code": "`One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.`", "codecell": "`One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.`", "flat": "One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.", "inline": "One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.", "label": "One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.", "link": "One%20delivery%20of%20an%20event%20to%20a%20webhook%20endpoint,%20with%20its%20attempts.%20The%20retry%20action%20sends%20a%20finished%20delivery%20once%20more.", "raw": "One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.", "text": "One delivery of an event to a webhook endpoint, with its attempts. The retry action sends a finished delivery once more.", "vendor": false } }, "name__orig": "delivery", "Name": "Delivery", "name_": "delivery", "name-": "delivery", "NAME": "DELIVERY", "index$": 3 }, { "active": true, "entity": "delivery", "key$": "BasicDeliveryFlow", "kind": "basic", "name": "BasicDeliveryFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": { "org_id": "org01", "webhook_id": "webhook01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "delivery_ref01" } }], "index$": 0 }, { "a": false, "d": { "org_id": "org01", "webhook_id": "webhook01" }, "i": { "ref": "delivery_ref01", "srcdatavar": "delivery_ref01_data", "suffix": "_up0", "textfield": "createdAt" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-delivery_ref01" } }], "v": [], "unreachable": true }] }, 'Delivery', { "GET /v1/orgs/{id}/webhooks/{webhookId}/deliveries": { "protocol": "http", "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "webhookId", "required": true, "schema": { "type": "string" }, "index$": 1 }, { "in": "query", "name": "limit", "schema": { "default": 20, "maximum": 100, "minimum": 1, "type": "integer" }, "index$": 2 }, { "description": "The previous page's nextCursor.", "in": "query", "name": "cursor", "schema": { "type": "string" }, "index$": 3 }] }, "POST /v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry": { "protocol": "http", "parameters": [{ "description": "Organization ID. The caller must be its owner or an admin.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "webhookId", "required": true, "schema": { "type": "string" }, "index$": 1 }, { "in": "path", "name": "deliveryId", "required": true, "schema": { "type": "string" }, "index$": 2 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "delivery.update.1": "GET-only live run: needs POST /v1/orgs/{id}/webhooks/{webhookId}/deliveries/{deliveryId}/retry" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let delivery_ref01_data = Object.values(setup.data.existing.delivery)[0];
        // LIST
        const delivery_ref01_ent = client.Delivery();
        const delivery_ref01_match = {};
        delivery_ref01_match['org_id'] = setup.idmap['org01'];
        delivery_ref01_match['webhook_id'] = setup.idmap['webhook01'];
        const delivery_ref01_list = (await delivery_ref01_ent.list(delivery_ref01_match)).map((e) => e.data());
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/delivery/DeliveryTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['delivery01', 'delivery02', 'delivery03', 'org01', 'org02', 'org03', 'webhook01', 'webhook02', 'webhook03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_DELIVERY_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_DELIVERY_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_DELIVERY_ENTID'];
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
//# sourceMappingURL=DeliveryEntity.test.js.map