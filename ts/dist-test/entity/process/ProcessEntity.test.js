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
(0, node_test_1.describe)('ProcessEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Process();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Process().list({ "machine_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'process.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "command": { "a": true, "h": "Command", "n": "command", "r": true, "sh": "The full command line.", "t": "`$STRING`", "key$": "command", "index$": 0 }, "cpuPercent": { "a": true, "h": "Cpu Percent", "n": "cpuPercent", "r": true, "t": "`$NUMBER`", "key$": "cpuPercent", "index$": 1 }, "elapsedSeconds": { "a": true, "fo": "int64", "h": "Elapsed Seconds", "n": "elapsedSeconds", "r": true, "t": "`$INTEGER`", "key$": "elapsedSeconds", "index$": 2 }, "memPercent": { "a": true, "h": "Mem Percent", "n": "memPercent", "r": true, "t": "`$NUMBER`", "key$": "memPercent", "index$": 3 }, "pid": { "a": true, "h": "Pid", "n": "pid", "r": true, "t": "`$INTEGER`", "key$": "pid", "index$": 4 }, "ppid": { "a": true, "h": "Ppid", "n": "ppid", "r": true, "t": "`$INTEGER`", "key$": "ppid", "index$": 5 }, "user": { "a": true, "h": "User", "n": "user", "r": true, "t": "`$STRING`", "key$": "user", "index$": 6 } }, "name": "process", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/processes", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "all", "or": "all", "r": false, "style": "form", "t": "`$BOOLEAN`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/processes", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "processes" }], "t": { "req": "`reqdata`", "res": "`body.processes`" }, "index$": 0 }], "key$": "list" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }]] }, "key$": "process", "fact": { "desc": { "cell": "A process in a sandbox, live or as last seen.", "code": "`A process in a sandbox, live or as last seen.`", "codecell": "`A process in a sandbox, live or as last seen.`", "flat": "A process in a sandbox, live or as last seen.", "inline": "A process in a sandbox, live or as last seen.", "label": "A process in a sandbox, live or as last seen.", "link": "A%20process%20in%20a%20sandbox,%20live%20or%20as%20last%20seen.", "raw": "A process in a sandbox, live or as last seen.", "text": "A process in a sandbox, live or as last seen.", "vendor": false } }, "name__orig": "process", "Name": "Process", "name_": "process", "name-": "process", "NAME": "PROCESS", "index$": 28 }, { "active": true, "entity": "process", "key$": "BasicProcessFlow", "kind": "basic", "name": "BasicProcessFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": { "machine_id": "machine01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "process_ref01" } }], "index$": 0 }] }, 'Process', { "GET /v1/machines/{id}/processes": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$", "type": "string" }, "x-ref": "#/components/parameters/MachineRef", "index$": 0 }, { "description": "Also list kernel threads and the listing's own processes.", "in": "query", "name": "all", "schema": { "type": "boolean" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let process_ref01_data = Object.values(setup.data.existing.process)[0];
        // LIST
        const process_ref01_ent = client.Process();
        const process_ref01_match = {};
        process_ref01_match['machine_id'] = setup.idmap['machine01'];
        const process_ref01_list = (await process_ref01_ent.list(process_ref01_match)).map((e) => e.data());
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/process/ProcessTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['process01', 'process02', 'process03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_PROCESS_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_PROCESS_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_PROCESS_ENTID'];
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
//# sourceMappingURL=ProcessEntity.test.js.map