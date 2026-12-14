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
(0, node_test_1.describe)('UsageMachineEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.UsageMachine();
        (0, node_assert_1.default)(null != ent);
    });
    class FailHook extends __1.BaseFeature {
        name = 'failhook';
        version = '0.0.1';
        active = true;
        unexpected = 0;
        init() { }
        PreSpec() { throw new Error('usage_machine hook failed'); }
        PreUnexpected() { this.unexpected++; }
    }
    (0, node_test_1.test)('stream-error', async () => {
        const offline = { net: { offline: true } };
        await node_assert_1.default.rejects(async () => {
            for await (const _item of __1.InstaboxSDK.test(offline).UsageMachine().stream('list')) { }
        }, /offline/);
        for await (const _item of __1.InstaboxSDK.test(offline).UsageMachine()
            .stream('list', undefined, { ctrl: { throw: false } })) { }
        if (null != __1.config.feature?.rbac) {
            const denied = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { rbac: { active: true, deny: true } } }));
            await node_assert_1.default.rejects(async () => {
                for await (const _item of denied.UsageMachine().stream('list')) { }
            }, (err) => 'rbac_denied' === err.code);
        }
    });
    (0, node_test_1.test)('stream-ctrl', async () => {
        const explain = {};
        const ctrl = { explain };
        for await (const _item of __1.InstaboxSDK.test().UsageMachine().stream('list', undefined, { ctrl })) { }
        node_assert_1.default.deepStrictEqual(Object.keys(ctrl), ['explain']);
        (0, node_assert_1.default)(explain === ctrl.explain && 0 < Object.keys(explain).length);
    });
    (0, node_test_1.test)('unexpected', async () => {
        const hook = new FailHook();
        const client = (0, index_1.extendedClient)({ feature: { test: { active: true } }, extend: [hook] });
        await node_assert_1.default.rejects(client.UsageMachine().list(), /hook failed/);
        (0, node_assert_1.default)(0 < hook.unexpected);
        const fired = hook.unexpected;
        node_assert_1.default.strictEqual(await client.UsageMachine().list(undefined, { throw: false }), undefined);
        (0, node_assert_1.default)(fired < hook.unexpected);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.UsageMachine().list({ "from": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'usage_machine.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "computeUSD": { "a": true, "h": "Compute Usd", "n": "computeUSD", "r": true, "sh": "vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox.", "t": "`$NUMBER`", "key$": "computeUSD", "index$": 0 }, "deletedAt": { "a": true, "fo": "date-time", "h": "Deleted At", "n": "deletedAt", "r": false, "sh": "When the sandbox was deleted; absent for a live one.", "t": "`$STRING`", "key$": "deletedAt", "index$": 1 }, "diskGiBSeconds": { "a": true, "fo": "int64", "h": "Disk Gi B Seconds", "n": "diskGiBSeconds", "r": true, "sh": "Disk (`/data`) size times the seconds the sandbox existed at that size in the window.", "t": "`$INTEGER`", "key$": "diskGiBSeconds", "index$": 2 }, "diskUSD": { "a": true, "h": "Disk Usd", "n": "diskUSD", "r": true, "sh": "That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan.", "t": "`$NUMBER`", "key$": "diskUSD", "index$": 3 }, "egressBytes": { "a": true, "fo": "int64", "h": "Egress Bytes", "n": "egressBytes", "r": true, "sh": "Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`.", "t": "`$INTEGER`", "key$": "egressBytes", "index$": 4 }, "egressUSD": { "a": true, "h": "Egress Usd", "n": "egressUSD", "r": true, "sh": "Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox.", "t": "`$NUMBER`", "key$": "egressUSD", "index$": 5 }, "free": { "a": true, "h": "Free", "n": "free", "r": true, "sh": "A free sandbox; its compute, disk and egress are not billed.", "t": "`$BOOLEAN`", "key$": "free", "index$": 6 }, "gpuSeconds": { "a": true, "fo": "int64", "h": "Gpu Seconds", "n": "gpuSeconds", "r": false, "sh": "GPUs times running seconds in the window; absent without GPUs.", "t": "`$INTEGER`", "key$": "gpuSeconds", "index$": 7 }, "gpuType": { "a": true, "h": "Gpu Type", "n": "gpuType", "r": false, "sh": "Their GPU type; absent without one.", "t": "`$STRING`", "key$": "gpuType", "index$": 8 }, "gpuUSD": { "a": true, "h": "Gpu Usd", "n": "gpuUSD", "r": false, "sh": "Its GPU time at the type's price per GPU-hour; absent without GPUs.", "t": "`$NUMBER`", "key$": "gpuUSD", "index$": 9 }, "gpus": { "a": true, "h": "Gpus", "n": "gpus", "r": false, "sh": "The sandbox's GPUs; absent without one.", "t": "`$INTEGER`", "key$": "gpus", "index$": 10 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "t": "`$STRING`", "key$": "id", "index$": 11 }, "memGiBSeconds": { "a": true, "h": "Mem Gi B Seconds", "n": "memGiBSeconds", "r": true, "sh": "Memory GiB times running seconds.", "t": "`$NUMBER`", "key$": "memGiBSeconds", "index$": 12 }, "metadata": { "a": true, "h": "Metadata", "n": "metadata", "r": true, "sh": "The sandbox's metadata; `{}` without any.", "t": "`$OBJECT`", "key$": "metadata", "index$": 13 }, "name": { "a": true, "h": "Name", "n": "name", "r": true, "sh": "The sandbox's name; null for a sandbox since moved to another workspace.", "t": ["`$ONE`", ["`$STRING`", "`$NULL`"]], "key$": "name", "index$": 14 }, "runningSeconds": { "a": true, "fo": "int64", "h": "Running Seconds", "n": "runningSeconds", "r": true, "sh": "Seconds the sandbox was running in the window.", "t": "`$INTEGER`", "key$": "runningSeconds", "index$": 15 }, "vcpuSeconds": { "a": true, "fo": "int64", "h": "Vcpu Seconds", "n": "vcpuSeconds", "r": true, "sh": "vCPUs times running seconds.", "t": "`$INTEGER`", "key$": "vcpuSeconds", "index$": 16 } }, "id": { "field": "id", "name": "id" }, "name": "usage_machine", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/usage/machines", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "query": [{ "a": true, "explode": true, "k": "query", "n": "from", "or": "from", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": 20, "explode": true, "k": "query", "n": "limit", "or": "limit", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }, { "a": true, "explode": true, "k": "query", "n": "metadata", "or": "metadata", "r": false, "style": "form", "t": "`$ARRAY`", "index$": 2 }, { "a": true, "ex": 0, "explode": true, "k": "query", "n": "offset", "or": "offset", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 3 }, { "a": true, "ex": "desc", "explode": true, "k": "query", "n": "order", "or": "order", "r": false, "style": "form", "t": "`$STRING`", "index$": 4 }, { "a": true, "explode": true, "k": "query", "n": "org", "or": "org", "r": false, "style": "form", "t": "`$STRING`", "index$": 5 }, { "a": true, "explode": true, "k": "query", "n": "q", "or": "q", "r": false, "style": "form", "t": "`$STRING`", "index$": 6 }, { "a": true, "ex": "computeUSD", "explode": true, "k": "query", "n": "sort", "or": "sort", "r": false, "style": "form", "t": "`$STRING`", "index$": 7 }, { "a": true, "explode": true, "k": "query", "n": "to", "or": "to", "r": false, "style": "form", "t": "`$STRING`", "index$": 8 }] }, "k": "http", "m": "GET", "o": "/v1/usage/machines", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "usage" }, { "lit": "machines" }], "t": { "page": { "total": "`body.total`" }, "req": "`reqdata`", "res": "`body.machines`" }, "index$": 0 }], "key$": "list" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.usage", "kind": "segment" }]] }, "key$": "usage_machine", "fact": { "desc": { "cell": "One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.", "code": "`One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.`", "codecell": "`One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.`", "flat": "One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.", "inline": "One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.", "label": "One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.", "link": "One%20sandbox's%20compute,%20disk%20and%20egress%20use%20and%20list%20price%20over%20a%20time%20window,%20deleted%20sandboxes%20included.", "raw": "One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.", "text": "One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.", "vendor": false } }, "name__orig": "usage_machine", "Name": "UsageMachine", "name_": "usage_machine", "name-": "usage-machine", "NAME": "USAGE_MACHINE", "index$": 36 }, { "active": true, "entity": "usage_machine", "key$": "BasicUsageMachineFlow", "kind": "basic", "name": "BasicUsageMachineFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": {}, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "usage_machine_ref01" } }], "index$": 0 }] }, 'UsageMachine', { "GET /v1/usage/machines": { "protocol": "http", "parameters": [{ "description": "As in `GET /v1/usage`.", "in": "query", "name": "org", "required": false, "schema": { "type": "string" }, "index$": 0 }, { "description": "Only the sandboxes whose ID or name contains this, ignoring case. `total` counts the matches.", "in": "query", "name": "q", "required": false, "schema": { "type": "string" }, "index$": 1 }, { "description": "`key:value` (split at the first `:`); only sandboxes whose metadata has the key with exactly that value. Repeatable; all terms must match (AND). `total` counts the matches.", "explode": true, "in": "query", "name": "metadata", "required": false, "schema": { "items": { "type": "string" }, "type": "array" }, "style": "form", "index$": 2 }, { "description": "Start of the window (RFC 3339). Default the start of this month (UTC).", "in": "query", "name": "from", "required": false, "schema": { "format": "date-time", "type": "string" }, "index$": 3 }, { "description": "End of the window (RFC 3339), after `from`. Default now.", "in": "query", "name": "to", "required": false, "schema": { "format": "date-time", "type": "string" }, "index$": 4 }, { "in": "query", "name": "sort", "required": false, "schema": { "default": "computeUSD", "enum": ["computeUSD", "vcpuSeconds", "memGiBSeconds"], "type": "string" }, "index$": 5 }, { "in": "query", "name": "order", "required": false, "schema": { "default": "desc", "enum": ["asc", "desc"], "type": "string" }, "index$": 6 }, { "in": "query", "name": "limit", "required": false, "schema": { "default": 20, "maximum": 100, "minimum": 1, "type": "integer" }, "index$": 7 }, { "in": "query", "name": "offset", "required": false, "schema": { "default": 0, "minimum": 0, "type": "integer" }, "index$": 8 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let usage_machine_ref01_data = Object.values(setup.data.existing.usage_machine)[0];
        // LIST
        const usage_machine_ref01_ent = client.UsageMachine();
        const usage_machine_ref01_match = {};
        const usage_machine_ref01_list = (await usage_machine_ref01_ent.list(usage_machine_ref01_match)).map((e) => e.data());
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/usage_machine/UsageMachineTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['usage_machine01', 'usage_machine02', 'usage_machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_USAGE_MACHINE_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_USAGE_MACHINE_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_USAGE_MACHINE_ENTID'];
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
//# sourceMappingURL=UsageMachineEntity.test.js.map