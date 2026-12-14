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
(0, node_test_1.describe)('GithubJobStatEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.GithubJobStat();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.GithubJobStat().load({ "org_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of []) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'github_job_stat.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "buckets": { "a": true, "h": "Buckets", "n": "buckets", "r": false, "sh": "With step: every step from from, oldest first.", "t": "`$ARRAY`", "key$": "buckets", "index$": 0 }, "bySize": { "a": true, "h": "By Size", "n": "bySize", "r": true, "sh": "Each size with jobs, small to large.", "t": "`$ARRAY`", "key$": "bySize", "index$": 1 }, "days": { "a": true, "h": "Days", "n": "days", "r": true, "sh": "How many days, today included.", "t": "`$INTEGER`", "key$": "days", "index$": 2 }, "jobs": { "a": true, "h": "Jobs", "n": "jobs", "r": true, "sh": "Jobs queued.", "t": "`$INTEGER`", "key$": "jobs", "index$": 3 }, "passed": { "a": true, "h": "Passed", "n": "passed", "r": true, "sh": "Of those, jobs with conclusion `success`.", "t": "`$INTEGER`", "key$": "passed", "index$": 4 }, "perDay": { "a": true, "h": "Per Day", "n": "perDay", "r": true, "sh": "Every day, oldest first.", "t": "`$ARRAY`", "key$": "perDay", "index$": 5 }, "ran": { "a": true, "h": "Ran", "n": "ran", "r": true, "sh": "Jobs that ran to their end on a CI box, whatever their conclusion.", "t": "`$INTEGER`", "key$": "ran", "index$": 6 }, "run": { "a": true, "h": "Run", "n": "run", "r": false, "sh": "Seconds from a runner taking the job to its end.", "t": "`$OBJECT`", "key$": "run", "index$": 7 }, "step": { "a": true, "h": "Step", "n": "step", "r": false, "sh": "The step asked for, in seconds.", "t": "`$INTEGER`", "key$": "step", "index$": 8 }, "wait": { "a": true, "h": "Wait", "n": "wait", "r": false, "sh": "Seconds from queued to a runner taking the job.", "t": "`$OBJECT`", "key$": "wait", "index$": 9 } }, "name": "github_job_stat", "op": { "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}/github/stats", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "from", "or": "from", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }, { "a": true, "explode": true, "k": "query", "n": "step", "or": "step", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }, { "a": true, "explode": true, "k": "query", "n": "to", "or": "to", "r": false, "style": "form", "t": "`$STRING`", "index$": 2 }, { "a": true, "ex": "UTC", "explode": true, "k": "query", "n": "tz", "or": "tz", "r": false, "style": "form", "t": "`$STRING`", "index$": 3 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}/github/stats", "q": { "exist": ["org_id"] }, "r": { "param": { "id": "org_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "github" }, { "lit": "stats" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.org", "kind": "param" }]], "area": "$.main.kit.area.github" }, "key$": "github_job_stat", "fact": { "desc": { "cell": "Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.", "code": "`Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.`", "codecell": "`Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.`", "flat": "Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.", "inline": "Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.", "label": "Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.", "link": "Statistics%20of%20a%20workspace's%20GitHub%20Actions%20jobs%20over%20the%20last%20seven%20days%20or%20a%20chosen%20range.", "raw": "Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.", "text": "Statistics of a workspace's GitHub Actions jobs over the last seven days or a chosen range.", "vendor": false } }, "name__orig": "github_job_stat", "Name": "GithubJobStat", "name_": "github_job_stat", "name-": "github-job-stat", "NAME": "GITHUB_JOB_STAT", "index$": 10 }, { "active": true, "entity": "github_job_stat", "key$": "BasicGithubJobStatFlow", "kind": "basic", "name": "BasicGithubJobStatFlow", "param": {}, "step": [{ "a": false, "d": {}, "i": { "ref": "github_job_stat_ref01", "srcdatavar": "github_job_stat_ref01_data", "suffix": "_dt0" }, "m": { "id": "github_job_stat01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-github_job_stat_ref01" } }], "unreachable": true }] }, 'GithubJobStat', { "GET /v1/orgs/{id}/github/stats": { "protocol": "http", "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "description": "The IANA time zone days are counted in, such as America/Los_Angeles.", "in": "query", "name": "tz", "schema": { "default": "UTC", "type": "string" }, "index$": 1 }, { "description": "Only jobs queued at or after this time (RFC 3339); needs step.", "in": "query", "name": "from", "schema": { "format": "date-time", "type": "string" }, "index$": 2 }, { "description": "Only jobs queued before this time (RFC 3339); after from, and needs step.", "in": "query", "name": "to", "schema": { "format": "date-time", "type": "string" }, "index$": 3 }, { "description": "Count the jobs in buckets of this many seconds from from (needed) to to or now, at most 1000 buckets; perDay is then empty. A day (86400) counts the days of tz from from's midnight, each a day also when the clocks change. Needed with from or to: without it the days are the last 7.", "in": "query", "name": "step", "schema": { "minimum": 60, "type": "integer" }, "index$": 4 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let github_job_stat_ref01_data = Object.values(setup.data.existing.github_job_stat)[0];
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/github_job_stat/GithubJobStatTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['github_job_stat01', 'github_job_stat02', 'github_job_stat03', 'org01', 'org02', 'org03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_GITHUB_JOB_STAT_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_GITHUB_JOB_STAT_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_GITHUB_JOB_STAT_ENTID'];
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
//# sourceMappingURL=GithubJobStatEntity.test.js.map