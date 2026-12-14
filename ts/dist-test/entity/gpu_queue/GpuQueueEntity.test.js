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
(0, node_test_1.describe)('GpuQueueEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.GpuQueue();
        (0, node_assert_1.default)(null != ent);
    });
    class FailHook extends __1.BaseFeature {
        name = 'failhook';
        version = '0.0.1';
        active = true;
        unexpected = 0;
        init() { }
        PreSpec() { throw new Error('gpu_queue hook failed'); }
        PreUnexpected() { this.unexpected++; }
    }
    (0, node_test_1.test)('stream-error', async () => {
        const offline = { net: { offline: true } };
        await node_assert_1.default.rejects(async () => {
            for await (const _item of __1.InstaboxSDK.test(offline).GpuQueue().stream('list')) { }
        }, /offline/);
        for await (const _item of __1.InstaboxSDK.test(offline).GpuQueue()
            .stream('list', undefined, { ctrl: { throw: false } })) { }
        if (null != __1.config.feature?.rbac) {
            const denied = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { rbac: { active: true, deny: true } } }));
            await node_assert_1.default.rejects(async () => {
                for await (const _item of denied.GpuQueue().stream('list')) { }
            }, (err) => 'rbac_denied' === err.code);
        }
    });
    (0, node_test_1.test)('stream-ctrl', async () => {
        const explain = {};
        const ctrl = { explain };
        for await (const _item of __1.InstaboxSDK.test().GpuQueue().stream('list', undefined, { ctrl })) { }
        node_assert_1.default.deepStrictEqual(Object.keys(ctrl), ['explain']);
        (0, node_assert_1.default)(explain === ctrl.explain && 0 < Object.keys(explain).length);
    });
    (0, node_test_1.test)('unexpected', async () => {
        const hook = new FailHook();
        const client = (0, index_1.extendedClient)({ feature: { test: { active: true } }, extend: [hook] });
        await node_assert_1.default.rejects(client.GpuQueue().list(), /hook failed/);
        (0, node_assert_1.default)(0 < hook.unexpected);
        const fired = hook.unexpected;
        node_assert_1.default.strictEqual(await client.GpuQueue().list(undefined, { throw: false }), undefined);
        (0, node_assert_1.default)(fired < hook.unexpected);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.GpuQueue().list({ "cursor": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'gpu_queue.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "cancelling": { "a": true, "h": "Cancelling", "n": "cancelling", "r": false, "sh": "As in `MachineQueue`.", "t": "`$BOOLEAN`", "key$": "cancelling", "index$": 0 }, "enqueuedAt": { "a": true, "fo": "date-time", "h": "Enqueued At", "n": "enqueuedAt", "r": true, "t": "`$STRING`", "key$": "enqueuedAt", "index$": 1 }, "expiresAt": { "a": true, "fo": "date-time", "h": "Expires At", "n": "expiresAt", "r": true, "t": "`$STRING`", "key$": "expiresAt", "index$": 2 }, "gpuType": { "a": true, "h": "Gpu Type", "n": "gpuType", "r": true, "t": "`$STRING`", "key$": "gpuType", "index$": 3 }, "gpus": { "a": true, "h": "Gpus", "n": "gpus", "r": true, "t": "`$INTEGER`", "key$": "gpus", "index$": 4 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "t": "`$STRING`", "key$": "id", "index$": 5 }, "kind": { "a": true, "h": "Kind", "n": "kind", "r": true, "sh": "As in `MachineQueue`.", "t": "`$STRING`", "key$": "kind", "index$": 6 }, "machineId": { "a": true, "h": "Machine Id", "n": "machineId", "r": true, "t": "`$STRING`", "key$": "machineId", "index$": 7 }, "machineName": { "a": true, "h": "Machine Name", "n": "machineName", "r": false, "sh": "The sandbox's name; absent once it is deleted.", "t": "`$STRING`", "key$": "machineName", "index$": 8 }, "orgId": { "a": true, "h": "Org Id", "n": "orgId", "r": true, "t": "`$STRING`", "key$": "orgId", "index$": 9 }, "position": { "a": true, "h": "Position", "n": "position", "r": false, "sh": "As in `MachineQueue`; absent unless queued.", "t": "`$INTEGER`", "key$": "position", "index$": 10 }, "reason": { "a": true, "h": "Reason", "n": "reason", "r": false, "sh": "Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code.", "t": "`$STRING`", "key$": "reason", "index$": 11 }, "resolvedAt": { "a": true, "fo": "date-time", "h": "Resolved At", "n": "resolvedAt", "r": false, "sh": "When the entry ended; absent while live.", "t": "`$STRING`", "key$": "resolvedAt", "index$": 12 }, "state": { "a": true, "h": "State", "n": "state", "r": true, "sh": "`queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends.", "t": "`$STRING`", "key$": "state", "index$": 13 } }, "id": { "field": "id", "name": "id" }, "name": "gpu_queue", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/gpu-queue", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "query": [{ "a": true, "explode": true, "k": "query", "n": "cursor", "or": "cursor", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }, { "a": true, "explode": true, "k": "query", "n": "limit", "or": "limit", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }, { "a": true, "explode": true, "k": "query", "n": "org_id", "or": "orgId", "r": false, "style": "form", "t": "`$STRING`", "index$": 2 }, { "a": true, "explode": true, "k": "query", "n": "state", "or": "state", "r": false, "style": "form", "t": "`$STRING`", "index$": 3 }] }, "k": "http", "m": "GET", "o": "/v1/gpu-queue", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "gpu-queue" }], "t": { "page": { "cursor": "`body.nextCursor`" }, "req": "`reqdata`", "res": "`body.entries`" }, "index$": 0 }], "key$": "list" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /v1/gpu-queue/{id}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "header": [{ "a": true, "explode": false, "k": "header", "n": "idempotency_key", "or": "Idempotency-Key", "r": true, "style": "simple", "t": "`$STRING`", "index$": 0 }], "params": [{ "a": true, "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "DELETE", "o": "/v1/gpu-queue/{id}", "q": { "exist": ["id", "idempotency_key"] }, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "gpu-queue" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "field", "via": "machineId" }], [{ "entity": "$.main.kit.entity.org", "kind": "field", "via": "orgId" }]] }, "key$": "gpu_queue", "fact": { "desc": { "cell": "A request waiting in the queue for a GPU sandbox; remove cancels it.", "code": "`A request waiting in the queue for a GPU sandbox; remove cancels it.`", "codecell": "`A request waiting in the queue for a GPU sandbox; remove cancels it.`", "flat": "A request waiting in the queue for a GPU sandbox; remove cancels it.", "inline": "A request waiting in the queue for a GPU sandbox; remove cancels it.", "label": "A request waiting in the queue for a GPU sandbox; remove cancels it.", "link": "A%20request%20waiting%20in%20the%20queue%20for%20a%20GPU%20sandbox;%20remove%20cancels%20it.", "raw": "A request waiting in the queue for a GPU sandbox; remove cancels it.", "text": "A request waiting in the queue for a GPU sandbox; remove cancels it.", "vendor": false } }, "name__orig": "gpu_queue", "Name": "GpuQueue", "name_": "gpu_queue", "name-": "gpu-queue", "NAME": "GPU_QUEUE", "index$": 11 }, { "active": true, "entity": "gpu_queue", "key$": "BasicGpuQueueFlow", "kind": "basic", "name": "BasicGpuQueueFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": {}, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "gpu_queue_ref01" } }], "index$": 0 }] }, 'GpuQueue', { "GET /v1/gpu-queue": { "protocol": "http", "parameters": [{ "description": "The org whose entries to list.", "in": "query", "name": "orgId", "required": false, "schema": { "type": "string" }, "index$": 0 }, { "description": "Only the entries in this state.", "in": "query", "name": "state", "required": false, "schema": { "enum": ["queued", "dispatched", "placed", "expired", "cancelled", "failed"], "type": "string" }, "index$": 1 }, { "description": "Page size (1-200, default 50).", "in": "query", "name": "limit", "required": false, "schema": { "maximum": 200, "minimum": 1, "type": "integer" }, "index$": 2 }, { "description": "Opaque `nextCursor` from a previous page.", "in": "query", "name": "cursor", "required": false, "schema": { "type": "string" }, "index$": 3 }] }, "DELETE /v1/gpu-queue/{id}": { "protocol": "http", "parameters": [{ "description": "The entry's ID (`gq_...`).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "description": "Client-generated key, 1-200 printable ASCII characters, scoped to the\nuser. Same key and same method+path+body returns the original response;\nsame key with a different request returns `409 idempotency_conflict`.\nRecords are kept for 7 days.\n", "in": "header", "name": "Idempotency-Key", "required": true, "schema": { "maxLength": 200, "minLength": 1, "pattern": "^[\\x21-\\x7e]+$", "type": "string" }, "x-ref": "#/components/parameters/IdempotencyKey", "index$": 1 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let gpu_queue_ref01_data = Object.values(setup.data.existing.gpu_queue)[0];
        // LIST
        const gpu_queue_ref01_ent = client.GpuQueue();
        const gpu_queue_ref01_match = {};
        const gpu_queue_ref01_list = (await gpu_queue_ref01_ent.list(gpu_queue_ref01_match)).map((e) => e.data());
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/gpu_queue/GpuQueueTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['gpu_queue01', 'gpu_queue02', 'gpu_queue03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_GPU_QUEUE_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_GPU_QUEUE_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_GPU_QUEUE_ENTID'];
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
//# sourceMappingURL=GpuQueueEntity.test.js.map