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
(0, node_test_1.describe)('MachineMetricEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.MachineMetric();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.MachineMetric().list({ "machine_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'machine_metric.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "cpuCount": { "a": true, "h": "Cpu Count", "n": "cpuCount", "r": true, "sh": "vCPUs.", "t": "`$INTEGER`", "key$": "cpuCount", "index$": 0 }, "cpuUsedPct": { "a": true, "h": "Cpu Used Pct", "n": "cpuUsedPct", "r": true, "sh": "CPU time used over the sandbox's vCPUs, 0-100.", "t": "`$NUMBER`", "key$": "cpuUsedPct", "index$": 1 }, "diskReadBytesPerSec": { "a": true, "h": "Disk Read Bytes Per Sec", "n": "diskReadBytesPerSec", "r": false, "sh": "Storage reads, bytes per second over 90 s.", "t": "`$NUMBER`", "key$": "diskReadBytesPerSec", "index$": 2 }, "diskTotal": { "a": true, "fo": "int64", "h": "Disk Total", "n": "diskTotal", "r": true, "sh": "Disk (`/data`) size; the root filesystem is not counted.", "t": "`$INTEGER`", "key$": "diskTotal", "index$": 3 }, "diskUsed": { "a": true, "fo": "int64", "h": "Disk Used", "n": "diskUsed", "r": false, "sh": "`/data`'s used bytes, on the latest sample of a running sandbox only (read inside it: the last read, refreshed in the background at most once a minute and at most 10 minutes old); absent otherwise.", "t": "`$INTEGER`", "key$": "diskUsed", "index$": 4 }, "diskWriteBytesPerSec": { "a": true, "h": "Disk Write Bytes Per Sec", "n": "diskWriteBytesPerSec", "r": false, "sh": "Storage writes, bytes per second over 90 s.", "t": "`$NUMBER`", "key$": "diskWriteBytesPerSec", "index$": 5 }, "gpuCount": { "a": true, "h": "Gpu Count", "n": "gpuCount", "r": false, "sh": "GPU sandboxes only: the sandbox's GPUs.", "t": "`$INTEGER`", "key$": "gpuCount", "index$": 6 }, "gpuMemTotal": { "a": true, "fo": "int64", "h": "Gpu Mem Total", "n": "gpuMemTotal", "r": false, "sh": "GPU sandboxes only: its GPU type's memory times gpuCount, bytes.", "t": "`$INTEGER`", "key$": "gpuMemTotal", "index$": 7 }, "gpuMemUsed": { "a": true, "fo": "int64", "h": "Gpu Mem Used", "n": "gpuMemUsed", "r": false, "sh": "GPU sandboxes only: GPU memory in use, bytes, summed over the sandbox's GPUs.", "t": "`$INTEGER`", "key$": "gpuMemUsed", "index$": 8 }, "gpuUsedPct": { "a": true, "h": "Gpu Used Pct", "n": "gpuUsedPct", "r": false, "sh": "GPU sandboxes only: the share of the time a kernel ran on the sandbox's GPUs, averaged over them (0-100).", "t": "`$NUMBER`", "key$": "gpuUsedPct", "index$": 9 }, "memTotal": { "a": true, "fo": "int64", "h": "Mem Total", "n": "memTotal", "r": true, "sh": "Memory size.", "t": "`$INTEGER`", "key$": "memTotal", "index$": 10 }, "memUsed": { "a": true, "fo": "int64", "h": "Mem Used", "n": "memUsed", "r": true, "sh": "Memory in use inside the sandbox: its size less what the guest reports as available, so page cache is not counted.", "t": "`$INTEGER`", "key$": "memUsed", "index$": 11 }, "netInBytesPerSec": { "a": true, "h": "Net In Bytes Per Sec", "n": "netInBytesPerSec", "r": false, "sh": "Network traffic to the sandbox, bytes per second over 90 s.", "t": "`$NUMBER`", "key$": "netInBytesPerSec", "index$": 12 }, "netOutBytesPerSec": { "a": true, "h": "Net Out Bytes Per Sec", "n": "netOutBytesPerSec", "r": false, "sh": "Network traffic from the sandbox (egress), bytes per second over 90 s.", "t": "`$NUMBER`", "key$": "netOutBytesPerSec", "index$": 13 }, "timestamp": { "a": true, "fo": "date-time", "h": "Timestamp", "n": "timestamp", "r": true, "t": "`$STRING`", "key$": "timestamp", "index$": 14 } }, "name": "machine_metric", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/metrics", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "since", "or": "since", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/metrics", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "metrics" }], "t": { "req": "`reqdata`", "res": "`body.metrics`" }, "index$": 0 }], "key$": "list" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }]] }, "key$": "machine_metric", "fact": { "desc": { "cell": "A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.", "code": "`A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.`", "codecell": "`A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.`", "flat": "A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.", "inline": "A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.", "label": "A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.", "link": "A%20sample%20of%20a%20sandbox's%20CPU,%20memory,%20network%20and%20disk%20use,%20taken%20every%2030%20seconds.", "raw": "A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.", "text": "A sample of a sandbox's CPU, memory, network and disk use, taken every 30 seconds.", "vendor": false } }, "name__orig": "machine_metric", "Name": "MachineMetric", "name_": "machine_metric", "name-": "machine-metric", "NAME": "MACHINE_METRIC", "index$": 19 }, { "active": true, "entity": "machine_metric", "key$": "BasicMachineMetricFlow", "kind": "basic", "name": "BasicMachineMetricFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": { "machine_id": "machine01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "machine_metric_ref01" } }], "index$": 0 }] }, 'MachineMetric', { "GET /v1/machines/{id}/metrics": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }, { "description": "RFC 3339 time, in the last 24 hours.", "in": "query", "name": "since", "required": false, "schema": { "format": "date-time", "type": "string" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let machine_metric_ref01_data = Object.values(setup.data.existing.machine_metric)[0];
        // LIST
        const machine_metric_ref01_ent = client.MachineMetric();
        const machine_metric_ref01_match = {};
        machine_metric_ref01_match['machine_id'] = setup.idmap['machine01'];
        const machine_metric_ref01_list = (await machine_metric_ref01_ent.list(machine_metric_ref01_match)).map((e) => e.data());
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/machine_metric/MachineMetricTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['machine_metric01', 'machine_metric02', 'machine_metric03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_MACHINE_METRIC_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_MACHINE_METRIC_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_MACHINE_METRIC_ENTID'];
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
//# sourceMappingURL=MachineMetricEntity.test.js.map