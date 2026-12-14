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
(0, node_test_1.describe)('MachineLogEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.MachineLog();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.MachineLog().load({ "machine_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of []) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'machine_log.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "console": { "a": true, "h": "Console", "n": "console", "r": true, "sh": "Console output: the last `tail` lines, or with `after`, the output written since that cursor.", "t": "`$STRING`", "key$": "console", "index$": 0 }, "consoleReset": { "a": true, "h": "Console Reset", "n": "consoleReset", "r": false, "sh": "`after` was past the end of the log because it was rotated and the kept previous 8 MiB no longer reach back to the cursor, so `console` starts again at the beginning of the current log and output in between is missing.", "t": "`$BOOLEAN`", "key$": "consoleReset", "index$": 1 }, "consoleTruncated": { "a": true, "h": "Console Truncated", "n": "consoleTruncated", "r": false, "sh": "There is older console output than `console`: the log goes back further than `tail` lines, or than the bytes read for them (256 per line, at least 64 KiB, at most 1 MiB), so long lines give fewer than `tail`.", "t": "`$BOOLEAN`", "key$": "consoleTruncated", "index$": 2 }, "consoleUnavailable": { "a": true, "h": "Console Unavailable", "n": "consoleUnavailable", "r": false, "sh": "Why there is no console output, e.g.", "t": "`$STRING`", "key$": "consoleUnavailable", "index$": 3 }, "cursor": { "a": true, "fo": "int64", "h": "Cursor", "n": "cursor", "r": true, "sh": "Where `console` ends; pass it as `after` to read only newer output.", "t": "`$INTEGER`", "key$": "cursor", "index$": 4 }, "machineId": { "a": true, "h": "Machine Id", "n": "machineId", "r": true, "t": "`$STRING`", "key$": "machineId", "index$": 5 }, "operations": { "a": true, "h": "Operations", "n": "operations", "r": true, "sh": "The last 20 operations, oldest first.", "t": "`$ARRAY`", "key$": "operations", "index$": 6 }, "state": { "a": true, "h": "State", "n": "state", "r": true, "sh": "The sandbox's state, as on Machine.", "t": "`$STRING`", "key$": "state", "index$": 7 } }, "name": "machine_log", "op": { "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/logs", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "after", "or": "after", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 0 }, { "a": true, "explode": true, "k": "query", "n": "tail", "or": "tail", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/logs", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "logs" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }]] }, "key$": "machine_log", "fact": { "desc": { "cell": "A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.", "code": "`A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.`", "codecell": "`A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.`", "flat": "A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.", "inline": "A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.", "label": "A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.", "link": "A%20sandbox's%20serial%20console%20log%20and%20its%20recent%20operations,%20to%20see%20why%20it%20did%20not%20boot%20or%20cannot%20be%20reached.", "raw": "A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.", "text": "A sandbox's serial console log and its recent operations, to see why it did not boot or cannot be reached.", "vendor": false } }, "name__orig": "machine_log", "Name": "MachineLog", "name_": "machine_log", "name-": "machine-log", "NAME": "MACHINE_LOG", "index$": 18 }, { "active": true, "entity": "machine_log", "key$": "BasicMachineLogFlow", "kind": "basic", "name": "BasicMachineLogFlow", "param": {}, "step": [{ "a": false, "d": {}, "i": { "ref": "machine_log_ref01", "srcdatavar": "machine_log_ref01_data", "suffix": "_dt0" }, "m": { "id": "machine_log01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-machine_log_ref01" } }], "unreachable": true }] }, 'MachineLog', { "GET /v1/machines/{id}/logs": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }, { "description": "Lines of console output to return (default 200, at most 5000), fewer when the lines are long (see `consoleTruncated`). Ignored with `after`.", "in": "query", "name": "tail", "required": false, "schema": { "maximum": 5000, "minimum": 1, "type": "integer" }, "index$": 1 }, { "description": "A `cursor` from a previous response: return only the console output written since (up to 1 MiB).", "in": "query", "name": "after", "required": false, "schema": { "format": "int64", "minimum": 0, "type": "integer" }, "index$": 2 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let machine_log_ref01_data = Object.values(setup.data.existing.machine_log)[0];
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/machine_log/MachineLogTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['machine_log01', 'machine_log02', 'machine_log03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_MACHINE_LOG_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_MACHINE_LOG_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_MACHINE_LOG_ENTID'];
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
//# sourceMappingURL=MachineLogEntity.test.js.map