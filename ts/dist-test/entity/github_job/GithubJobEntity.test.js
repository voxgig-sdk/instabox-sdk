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
(0, node_test_1.describe)('GithubJobEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.GithubJob();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.GithubJob().list({ "org_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list', 'load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'github_job.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "actor": { "a": true, "h": "Actor", "n": "actor", "r": false, "sh": "The GitHub login that triggered its run; left out for a job recorded before it was.", "t": "`$STRING`", "key$": "actor", "index$": 0 }, "branch": { "a": true, "h": "Branch", "n": "branch", "r": false, "sh": "Its run's head branch; left out for a job recorded before it was.", "t": "`$STRING`", "key$": "branch", "index$": 1 }, "commit": { "a": true, "h": "Commit", "n": "commit", "r": false, "sh": "Its run's head commit SHA; left out for a job recorded before it was.", "t": "`$STRING`", "key$": "commit", "index$": 2 }, "completedAt": { "a": true, "fo": "date-time", "h": "Completed At", "n": "completedAt", "r": false, "t": "`$STRING`", "key$": "completedAt", "index$": 3 }, "completionSource": { "a": true, "h": "Completion Source", "n": "completionSource", "r": false, "sh": "How instabox learned the job completed: webhook (GitHub's completed event), runner_gone (GitHub removed its runner and answered the job ended), runner_gone_timeout (GitHub removed its runner but still had the job running after instabox…", "t": "`$STRING`", "key$": "completionSource", "index$": 4 }, "conclusion": { "a": true, "h": "Conclusion", "n": "conclusion", "r": false, "sh": "GitHub's conclusion once completed: success, failure, cancelled...", "t": "`$STRING`", "key$": "conclusion", "index$": 5 }, "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "sh": "When GitHub queued it.", "t": "`$STRING`", "key$": "createdAt", "index$": 6 }, "id": { "a": true, "fo": "int64", "h": "Id", "n": "id", "r": true, "sh": "The GitHub workflow job ID.", "t": "`$INTEGER`", "key$": "id", "index$": 7 }, "job": { "a": true, "h": "Job", "n": "job", "r": false, "t": "`$STRING`", "key$": "job", "index$": 8 }, "labels": { "a": true, "h": "Labels", "n": "labels", "r": true, "sh": "The job's runs-on labels.", "t": "`$ARRAY`", "key$": "labels", "index$": 9 }, "machineId": { "a": true, "h": "Machine Id", "n": "machineId", "r": false, "sh": "The CI box the job runs or ran on: its own, one handed to it while it waited, or, when GitHub ran it on another runner (ranOn), that runner's box.", "t": "`$STRING`", "key$": "machineId", "index$": 10 }, "ranOn": { "a": true, "h": "Ran On", "n": "ranOn", "r": false, "sh": "The runner GitHub ran the job on.", "t": "`$STRING`", "key$": "ranOn", "index$": 11 }, "readyAt": { "a": true, "fo": "date-time", "h": "Ready At", "n": "readyAt", "r": false, "sh": "When instabox first had a runner ready for the job (its CI box's runner registered and started, or the pool runner that ran it; never before createdAt).", "t": "`$STRING`", "key$": "readyAt", "index$": 12 }, "reason": { "a": true, "h": "Reason", "n": "reason", "r": false, "sh": "Why the job waits, was refused or failed.", "t": "`$STRING`", "key$": "reason", "index$": 13 }, "repo": { "a": true, "h": "Repo", "n": "repo", "r": true, "sh": "owner/name", "t": "`$STRING`", "key$": "repo", "index$": 14 }, "size": { "a": true, "h": "Size", "n": "size", "r": false, "sh": "The size label among them: instabox-macos for a macOS job (runs-on: instabox-macos), instabox-macos-large for a large one (runs-on: instabox-macos-large), where the workspace runs them.", "t": "`$STRING`", "key$": "size", "index$": 15 }, "snapshot": { "a": true, "h": "Snapshot", "n": "snapshot", "r": false, "sh": "The snapshot (name or ID, lower-case) its `SIZE-snapshot-<snapshot>` label (e.g.", "t": "`$STRING`", "key$": "snapshot", "index$": 16 }, "startedAt": { "a": true, "fo": "date-time", "h": "Started At", "n": "startedAt", "r": false, "sh": "When a runner took it; the wait is from createdAt.", "t": "`$STRING`", "key$": "startedAt", "index$": 17 }, "state": { "a": true, "h": "State", "n": "state", "r": true, "t": "`$STRING`", "key$": "state", "index$": 18 }, "wait": { "a": true, "h": "Wait", "n": "wait", "r": false, "sh": "What a job no runner has taken yet waits on, when reason gives no wait of its own: `no runner yet: ...` while instabox starts a box or pool runner for it, or `runner ready, waiting for GitHub to assign it` once a runner that can take it…", "t": "`$STRING`", "key$": "wait", "index$": 19 }, "workflow": { "a": true, "h": "Workflow", "n": "workflow", "r": false, "t": "`$STRING`", "key$": "workflow", "index$": 20 } }, "id": { "field": "id", "name": "id" }, "name": "github_job", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}/github/jobs", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "from", "or": "from", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": 50, "explode": true, "k": "query", "n": "limit", "or": "limit", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }, { "a": true, "ex": 0, "explode": true, "k": "query", "n": "offset", "or": "offset", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 2 }, { "a": true, "ex": "all", "explode": true, "k": "query", "n": "state", "or": "state", "r": false, "style": "form", "t": "`$STRING`", "index$": 3 }, { "a": true, "explode": true, "k": "query", "n": "to", "or": "to", "r": false, "style": "form", "t": "`$STRING`", "index$": 4 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}/github/jobs", "q": { "exist": ["org_id"] }, "r": { "param": { "id": "org_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "github" }, { "lit": "jobs" }], "t": { "page": { "more": "`body.hasMore`" }, "req": "`reqdata`", "res": "`body.jobs`" }, "index$": 0 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}/github/jobs/{job}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "job", "r": true, "t": "`$INTEGER`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}/github/jobs/{job}", "q": { "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "job": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "github" }, { "lit": "jobs" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body.job`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.org", "kind": "param" }], [{ "entity": "$.main.kit.entity.machine", "kind": "field", "via": "machineId" }]], "area": "$.main.kit.area.github" }, "key$": "github_job", "fact": { "desc": { "cell": "A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.", "code": "`A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.`", "codecell": "`A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.`", "flat": "A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.", "inline": "A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.", "label": "A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.", "link": "A%20GitHub%20Actions%20job%20run%20on%20a%20workspace's%20CI%20sandboxes,%20with%20its%20state,%20its%20wait%20and%20its%20outcome.", "raw": "A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.", "text": "A GitHub Actions job run on a workspace's CI sandboxes, with its state, its wait and its outcome.", "vendor": false } }, "name__orig": "github_job", "Name": "GithubJob", "name_": "github_job", "name-": "github-job", "NAME": "GITHUB_JOB", "index$": 9 }, { "active": true, "entity": "github_job", "key$": "BasicGithubJobFlow", "kind": "basic", "name": "BasicGithubJobFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": { "org_id": "org01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "github_job_ref01" } }], "index$": 0 }, { "a": true, "d": {}, "i": { "ref": "github_job_ref01", "srcdatavar": "github_job_ref01_data", "suffix": "_dt0" }, "m": { "id": "github_job01", "org_id": "org01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-github_job_ref01" } }], "index$": 1, "route": "GET /v1/orgs/{id}/github/jobs/{job}", "record": {} }] }, 'GithubJob', { "GET /v1/orgs/{id}/github/jobs": { "protocol": "http", "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "description": "The jobs of one state group: `running` (`starting` or `started`), `waiting`, `succeeded` (`completed` with conclusion `success`), `failed` (`completed` with conclusion `failure` or `timed_out`, `refused` or `failed`; `cancelled` and `skipped` are not failures) or `refused` (of `failed`, the jobs that never started: a daily limit, a size the plan does not offer, ...).", "in": "query", "name": "state", "schema": { "default": "all", "enum": ["all", "running", "waiting", "succeeded", "failed", "refused"], "type": "string" }, "index$": 1 }, { "description": "Page size.", "in": "query", "name": "limit", "schema": { "default": 50, "maximum": 100, "minimum": 1, "type": "integer" }, "index$": 2 }, { "description": "Only the jobs queued at or after this time (RFC 3339); `counts` follow it.", "in": "query", "name": "from", "schema": { "format": "date-time", "type": "string" }, "index$": 3 }, { "description": "Only the jobs queued before this time (RFC 3339), after `from`; `counts` follow it.", "in": "query", "name": "to", "schema": { "format": "date-time", "type": "string" }, "index$": 4 }, { "description": "Jobs of the group to skip.", "in": "query", "name": "offset", "schema": { "default": 0, "maximum": 1073741824, "minimum": 0, "type": "integer" }, "index$": 5 }] }, "GET /v1/orgs/{id}/github/jobs/{job}": { "protocol": "http", "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "description": "GitHub's job ID.", "in": "path", "name": "job", "required": true, "schema": { "format": "int64", "type": "integer" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let github_job_ref01_data = Object.values(setup.data.existing.github_job)[0];
        // LIST
        const github_job_ref01_ent = client.GithubJob();
        const github_job_ref01_match = {};
        github_job_ref01_match['org_id'] = setup.idmap['org01'];
        const github_job_ref01_list = (await github_job_ref01_ent.list(github_job_ref01_match)).map((e) => e.data());
        // LOAD
        const github_job_ref01_match_dt0 = {};
        github_job_ref01_match_dt0.id = github_job_ref01_data.id;
        github_job_ref01_match_dt0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01'];
        const github_job_ref01_data_dt0 = (await github_job_ref01_ent.load(github_job_ref01_match_dt0)).data();
        (0, node_assert_1.default)(github_job_ref01_data_dt0.id === github_job_ref01_data.id);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/github_job/GithubJobTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['github_job01', 'github_job02', 'github_job03', 'org01', 'org02', 'org03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_GITHUB_JOB_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_GITHUB_JOB_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_GITHUB_JOB_ENTID'];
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
//# sourceMappingURL=GithubJobEntity.test.js.map