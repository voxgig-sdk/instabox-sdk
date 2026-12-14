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
(0, node_test_1.describe)('FeedbackReportEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.FeedbackReport();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.FeedbackReport().create({ "area": 1, "component": "x", "detail": "x", "title": "x", "type": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['create']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'feedback_report.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "area": { "a": true, "h": "Area", "n": "area", "r": false, "t": "`$STRING`", "key$": "area", "index$": 0 }, "client_version": { "a": true, "h": "Client Version", "n": "client_version", "r": false, "t": "`$STRING`", "key$": "client_version", "index$": 1 }, "command": { "a": true, "h": "Command", "n": "command", "r": false, "t": "`$STRING`", "key$": "command", "index$": 2 }, "component": { "a": true, "h": "Component", "n": "component", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "component", "index$": 3 }, "detail": { "a": true, "h": "Detail", "n": "detail", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "detail", "index$": 4 }, "doc_ref": { "a": true, "h": "Doc Ref", "n": "doc_ref", "r": false, "t": "`$STRING`", "key$": "doc_ref", "index$": 5 }, "error": { "a": true, "h": "Error", "n": "error", "r": false, "t": "`$STRING`", "key$": "error", "index$": 6 }, "expected": { "a": true, "h": "Expected", "n": "expected", "r": false, "t": "`$STRING`", "key$": "expected", "index$": 7 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "t": "`$STRING`", "key$": "id", "index$": 8 }, "os": { "a": true, "h": "Os", "n": "os", "r": false, "t": "`$STRING`", "key$": "os", "index$": 9 }, "sandbox": { "a": true, "h": "Sandbox", "n": "sandbox", "r": false, "t": "`$STRING`", "key$": "sandbox", "index$": 10 }, "severity": { "a": true, "h": "Severity", "n": "severity", "r": false, "t": "`$STRING`", "key$": "severity", "index$": 11 }, "status": { "a": true, "h": "Status", "n": "status", "r": true, "t": "`$STRING`", "key$": "status", "index$": 12 }, "ticket": { "a": true, "h": "Ticket", "n": "ticket", "r": false, "t": "`$OBJECT`", "key$": "ticket", "index$": 13 }, "title": { "a": true, "h": "Title", "n": "title", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "title", "index$": 14 }, "type": { "a": true, "h": "Type", "n": "type", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "type", "index$": 15 }, "workaround": { "a": true, "h": "Workaround", "n": "workaround", "r": false, "t": "`$STRING`", "key$": "workaround", "index$": 16 } }, "id": { "field": "id", "name": "id" }, "name": "feedback_report", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["area", "client_version", "command", "component", "detail", "doc_ref", "error", "expected", "os", "sandbox", "severity", "title", "type", "workaround"], "co": { "id": "POST /v1/feedback", "source": "openapi3", "version": 2 }, "cr": "required", "g": {}, "k": "http", "m": "POST", "o": "/v1/feedback", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "feedback" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "create" } }, "relations": { "ancestors": [] }, "key$": "feedback_report", "fact": { "desc": { "cell": "A feedback report, filed with the account's support ticket.", "code": "`A feedback report, filed with the account's support ticket.`", "codecell": "`A feedback report, filed with the account's support ticket.`", "flat": "A feedback report, filed with the account's support ticket.", "inline": "A feedback report, filed with the account's support ticket.", "label": "A feedback report, filed with the account's support ticket.", "link": "A%20feedback%20report,%20filed%20with%20the%20account's%20support%20ticket.", "raw": "A feedback report, filed with the account's support ticket.", "text": "A feedback report, filed with the account's support ticket.", "vendor": false } }, "name__orig": "feedback_report", "Name": "FeedbackReport", "name_": "feedback_report", "name-": "feedback-report", "NAME": "FEEDBACK_REPORT", "index$": 7 }, { "active": true, "entity": "feedback_report", "key$": "BasicFeedbackReportFlow", "kind": "basic", "name": "BasicFeedbackReportFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "feedback_report_ref01" }, "m": {}, "o": "create", "s": [], "v": [], "index$": 0 }] }, 'FeedbackReport', { "POST /v1/feedback": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "area": { "type": "string", "key$": "area" }, "client_version": { "type": "string", "key$": "client_version" }, "command": { "type": "string", "key$": "command" }, "component": { "enum": ["cli", "api", "sandbox", "dashboard", "skills", "docs", "other"], "type": "string", "key$": "component" }, "detail": { "type": "string", "key$": "detail" }, "doc_ref": { "type": "string", "key$": "doc_ref" }, "error": { "type": "string", "key$": "error" }, "expected": { "type": "string", "key$": "expected" }, "os": { "type": "string", "key$": "os" }, "sandbox": { "type": "string", "key$": "sandbox" }, "severity": { "default": "minor", "enum": ["blocker", "major", "minor"], "type": "string", "key$": "severity" }, "title": { "type": "string", "key$": "title" }, "type": { "enum": ["bug", "feature-request", "friction", "other"], "type": "string", "key$": "type" }, "workaround": { "type": "string", "key$": "workaround" } }, "required": ["type", "component", "title", "detail"], "type": "object", "x-ref": "#/components/schemas/FeedbackReport" } } }, "required": true }, "parameters": [] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "feedback_report.create.0": "GET-only live run: needs POST /v1/feedback" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const feedback_report_ref01_ent = client.FeedbackReport();
        let feedback_report_ref01_data = setup.data.new.feedback_report['feedback_report_ref01'];
        feedback_report_ref01_data = (await feedback_report_ref01_ent.create(feedback_report_ref01_data)).data();
        (0, node_assert_1.default)(null != feedback_report_ref01_data.id);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/feedback_report/FeedbackReportTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['feedback_report01', 'feedback_report02', 'feedback_report03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_FEEDBACK_REPORT_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_FEEDBACK_REPORT_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_FEEDBACK_REPORT_ENTID'];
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
//# sourceMappingURL=FeedbackReportEntity.test.js.map