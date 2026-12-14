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
(0, node_test_1.describe)('UsageEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Usage();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Usage().load({ "org": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'usage.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "allocatedDiskGiB": { "a": true, "h": "Allocated Disk Gi B", "n": "allocatedDiskGiB", "r": false, "sh": "The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on.", "t": "`$INTEGER`", "key$": "allocatedDiskGiB", "index$": 0 }, "computedAt": { "a": true, "fo": "date-time", "h": "Computed At", "n": "computedAt", "r": true, "sh": "When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed.", "t": ["`$ONE`", ["`$STRING`", "`$NULL`"]], "key$": "computedAt", "index$": 1 }, "cost": { "a": true, "h": "Cost", "n": "cost", "r": false, "sh": "This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit…", "t": "`$ANY`", "key$": "cost", "index$": 2 }, "exclusiveBytes": { "a": true, "de": true, "fo": "int64", "h": "Exclusive Bytes", "n": "exclusiveBytes", "r": true, "sh": "No longer computed: always 0.", "t": "`$INTEGER`", "key$": "exclusiveBytes", "index$": 3 }, "images": { "a": true, "de": true, "h": "Images", "n": "images", "r": true, "sh": "Deprecated: `snapshots` (same value).", "t": "`$INTEGER`", "key$": "images", "index$": 4 }, "limits": { "a": true, "h": "Limits", "n": "limits", "r": true, "sh": "Your limits.", "t": "`$OBJECT`", "key$": "limits", "index$": 5 }, "logicalBytes": { "a": true, "fo": "int64", "h": "Logical Bytes", "n": "logicalBytes", "r": true, "sh": "Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated).", "t": "`$INTEGER`", "key$": "logicalBytes", "index$": 6 }, "machines": { "a": true, "h": "Machines", "n": "machines", "r": true, "sh": "Your sandboxes, in any state.", "t": "`$INTEGER`", "key$": "machines", "index$": 7 }, "org": { "a": true, "h": "Org", "n": "org", "r": false, "sh": "The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`.", "t": "`$ANY`", "key$": "org", "index$": 8 }, "snapshots": { "a": true, "h": "Snapshots", "n": "snapshots", "r": true, "sh": "Your snapshots.", "t": "`$INTEGER`", "key$": "snapshots", "index$": 9 }, "storage": { "a": true, "h": "Storage", "n": "storage", "r": false, "sh": "storedBytes by sandbox, from the same measurement (no longer updated).", "t": "`$ANY`", "key$": "storage", "index$": 10 }, "storedBytes": { "a": true, "fo": "int64", "h": "Stored Bytes", "n": "storedBytes", "r": true, "sh": "What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`.", "t": "`$INTEGER`", "key$": "storedBytes", "index$": 11 } }, "name": "usage", "op": { "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/usage", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "query": [{ "a": true, "explode": true, "k": "query", "n": "org", "or": "org", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/usage", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "usage" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [] }, "key$": "usage", "fact": { "desc": { "cell": "The account's storage use, limits, this month's cost and credit balance.", "code": "`The account's storage use, limits, this month's cost and credit balance.`", "codecell": "`The account's storage use, limits, this month's cost and credit balance.`", "flat": "The account's storage use, limits, this month's cost and credit balance.", "inline": "The account's storage use, limits, this month's cost and credit balance.", "label": "The account's storage use, limits, this month's cost and credit balance.", "link": "The%20account's%20storage%20use,%20limits,%20this%20month's%20cost%20and%20credit%20balance.", "raw": "The account's storage use, limits, this month's cost and credit balance.", "text": "The account's storage use, limits, this month's cost and credit balance.", "vendor": false } }, "name__orig": "usage", "Name": "Usage", "name_": "usage", "name-": "usage", "NAME": "USAGE", "index$": 35 }, { "active": true, "entity": "usage", "key$": "BasicUsageFlow", "kind": "basic", "name": "BasicUsageFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "usage_ref01", "srcdatavar": "usage_ref01_data", "suffix": "_dt0" }, "m": {}, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-usage_ref01" } }], "index$": 0 }] }, 'Usage', { "GET /v1/usage": { "protocol": "http", "parameters": [{ "description": "An org you belong to (org_...), personal or workspace, to report instead of the default. A workspace API key may name only its own workspace. An org you are not a member of, or that does not exist, answers `404 not_found`, as `GET /v1/orgs/{id}` does.", "in": "query", "name": "org", "required": false, "schema": { "type": "string" }, "index$": 0 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let usage_ref01_data = Object.values(setup.data.existing.usage)[0];
        // LOAD
        const usage_ref01_ent = client.Usage();
        const usage_ref01_match_dt0 = {};
        const usage_ref01_data_dt0 = (await usage_ref01_ent.load(usage_ref01_match_dt0)).data();
        (0, node_assert_1.default)(null != usage_ref01_data_dt0);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/usage/UsageTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['usage01', 'usage02', 'usage03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_USAGE_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_USAGE_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_USAGE_ENTID'];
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
//# sourceMappingURL=UsageEntity.test.js.map