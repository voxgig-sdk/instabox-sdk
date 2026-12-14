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
(0, node_test_1.describe)('OrgEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Org();
        (0, node_assert_1.default)(null != ent);
    });
    class FailHook extends __1.BaseFeature {
        name = 'failhook';
        version = '0.0.1';
        active = true;
        unexpected = 0;
        init() { }
        PreSpec() { throw new Error('org hook failed'); }
        PreUnexpected() { this.unexpected++; }
    }
    (0, node_test_1.test)('stream-error', async () => {
        const offline = { net: { offline: true } };
        await node_assert_1.default.rejects(async () => {
            for await (const _item of __1.InstaboxSDK.test(offline).Org().stream('list')) { }
        }, /offline/);
        for await (const _item of __1.InstaboxSDK.test(offline).Org()
            .stream('list', undefined, { ctrl: { throw: false } })) { }
        if (null != __1.config.feature?.rbac) {
            const denied = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { rbac: { active: true, deny: true } } }));
            await node_assert_1.default.rejects(async () => {
                for await (const _item of denied.Org().stream('list')) { }
            }, (err) => 'rbac_denied' === err.code);
        }
    });
    (0, node_test_1.test)('stream-ctrl', async () => {
        const explain = {};
        const ctrl = { explain };
        for await (const _item of __1.InstaboxSDK.test().Org().stream('list', undefined, { ctrl })) { }
        node_assert_1.default.deepStrictEqual(Object.keys(ctrl), ['explain']);
        (0, node_assert_1.default)(explain === ctrl.explain && 0 < Object.keys(explain).length);
    });
    (0, node_test_1.test)('unexpected', async () => {
        const hook = new FailHook();
        const client = (0, index_1.extendedClient)({ feature: { test: { active: true } }, extend: [hook] });
        await node_assert_1.default.rejects(client.Org().list(), /hook failed/);
        (0, node_assert_1.default)(0 < hook.unexpected);
        const fired = hook.unexpected;
        node_assert_1.default.strictEqual(await client.Org().list(undefined, { throw: false }), undefined);
        (0, node_assert_1.default)(fired < hook.unexpected);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Org().list({ "cardMissingAt": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list', 'update', 'load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'org.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "allowedSpecs": { "a": true, "h": "Allowed Specs", "n": "allowedSpecs", "r": false, "sh": "The sizes that may be created in the org, the default first (its plan's, then any an admin granted the org).", "t": "`$ARRAY`", "key$": "allowedSpecs", "index$": 0 }, "billing": { "a": true, "h": "Billing", "n": "billing", "r": false, "sh": "The org's Stripe subscription (docs/pricing.md); absent when it never had one.", "t": "`$OBJECT`", "key$": "billing", "index$": 1 }, "cardMissingAt": { "a": true, "fo": "date-time", "h": "Card Missing At", "n": "cardMissingAt", "r": false, "sh": "Set while a workspace has no card on file.", "t": "`$STRING`", "key$": "cardMissingAt", "index$": 2 }, "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "t": "`$STRING`", "key$": "createdAt", "index$": 3 }, "disabledAt": { "a": true, "fo": "date-time", "h": "Disabled At", "n": "disabledAt", "r": false, "sh": "Set while the workspace cannot be used: its plan ended (cancelled, unpaid, or its credits ran out).", "t": "`$STRING`", "key$": "disabledAt", "index$": 4 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "t": "`$STRING`", "key$": "id", "index$": 5 }, "kind": { "a": true, "h": "Kind", "n": "kind", "r": true, "sh": "`personal`: the account's own org, made when it signed up, on any tier but with no other members: it takes no invites.", "t": "`$STRING`", "key$": "kind", "index$": 6 }, "limits": { "a": true, "h": "Limits", "n": "limits", "r": false, "t": "`$OBJECT`", "key$": "limits", "index$": 7 }, "name": { "a": true, "h": "Name", "n": "name", "r": true, "t": "`$STRING`", "key$": "name", "index$": 8 }, "personal": { "a": true, "h": "Personal", "n": "personal", "r": true, "sh": "`kind` is `personal`.", "t": "`$BOOLEAN`", "key$": "personal", "index$": 9 }, "purgeAt": { "a": true, "fo": "date-time", "h": "Purge At", "n": "purgeAt", "r": false, "sh": "Set on a disabled workspace: when its sandboxes and snapshots are deleted.", "t": "`$STRING`", "key$": "purgeAt", "index$": 10 }, "role": { "a": true, "h": "Role", "n": "role", "r": false, "sh": "Your role in the org.", "t": "`$STRING`", "key$": "role", "index$": 11 }, "tier": { "a": true, "h": "Tier", "n": "tier", "r": true, "t": "`$STRING`", "key$": "tier", "index$": 12 }, "usage": { "a": true, "h": "Usage", "n": "usage", "r": false, "sh": "The org's usage this calendar month (UTC) as the hourly rating job priced it: running time by sandbox size, the allocated disk (`/data`) of the paid sandboxes beyond the plan's included disk, and egress beyond the plan's free egress a…", "t": "`$OBJECT`", "key$": "usage", "index$": 13 } }, "id": { "field": "id", "name": "id" }, "name": "org", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/orgs", "source": "openapi3", "version": 2 }, "cr": "required", "g": {}, "k": "http", "m": "GET", "o": "/v1/orgs", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }], "t": { "req": "`reqdata`", "res": "`body.orgs`" }, "index$": 0 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "period", "or": "period", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}", "q": { "exist": ["id"] }, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "bf": ["name"], "co": { "id": "PATCH /v1/orgs/{id}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "PATCH", "o": "/v1/orgs/{id}", "q": { "exist": ["id"] }, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [] }, "key$": "org", "fact": { "desc": { "cell": "A workspace (an org) you belong to, with its limits and this month's usage.", "code": "`A workspace (an org) you belong to, with its limits and this month's usage.`", "codecell": "`A workspace (an org) you belong to, with its limits and this month's usage.`", "flat": "A workspace (an org) you belong to, with its limits and this month's usage.", "inline": "A workspace (an org) you belong to, with its limits and this month's usage.", "label": "A workspace (an org) you belong to, with its limits and this month's usage.", "link": "A%20workspace%20%28an%20org%29%20you%20belong%20to,%20with%20its%20limits%20and%20this%20month's%20usage.", "raw": "A workspace (an org) you belong to, with its limits and this month's usage.", "text": "A workspace (an org) you belong to, with its limits and this month's usage.", "vendor": false } }, "name__orig": "org", "Name": "Org", "name_": "org", "name-": "org", "NAME": "ORG", "index$": 26 }, { "active": true, "entity": "org", "key$": "BasicOrgFlow", "kind": "basic", "name": "BasicOrgFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": {}, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "org_ref01" } }], "index$": 0 }, { "a": true, "d": {}, "i": { "ref": "org_ref01", "srcdatavar": "org_ref01_data", "suffix": "_up0", "textfield": "cardMissingAt" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-org_ref01" } }], "v": [], "index$": 1 }, { "a": true, "d": {}, "i": { "ref": "org_ref01", "srcdatavar": "org_ref01_data", "suffix": "_dt0" }, "m": { "id": "org01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-org_ref01" } }], "index$": 2, "route": "GET /v1/orgs/{id}", "record": {} }] }, 'Org', { "GET /v1/orgs": { "protocol": "http", "parameters": [] }, "GET /v1/orgs/{id}": { "protocol": "http", "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "description": "A billing month, YYYY-MM, from the month the org was created through this one (this month when absent).", "in": "query", "name": "period", "required": false, "schema": { "pattern": "^[0-9]{4}-[0-9]{2}$", "type": "string" }, "index$": 1 }] }, "PATCH /v1/orgs/{id}": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "name": { "maxLength": 64, "minLength": 1, "type": "string", "key$": "name" } }, "required": ["name"], "type": "object", "x-ref": "#/components/schemas/UpdateOrgRequest" } } }, "required": true }, "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "org.update.1": "GET-only live run: needs PATCH /v1/orgs/{id}" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let org_ref01_data = Object.values(setup.data.existing.org)[0];
        // LIST
        const org_ref01_ent = client.Org();
        const org_ref01_match = {};
        const org_ref01_list = (await org_ref01_ent.list(org_ref01_match)).map((e) => e.data());
        // UPDATE
        const org_ref01_data_up0 = {};
        org_ref01_data_up0.id = org_ref01_data.id;
        const org_ref01_markdef_up0 = { name: 'cardMissingAt', value: 'Mark01-org_ref01_' + setup.now };
        org_ref01_data_up0[org_ref01_markdef_up0.name] = org_ref01_markdef_up0.value;
        const org_ref01_resdata_up0 = (await org_ref01_ent.update(org_ref01_data_up0)).data();
        (0, node_assert_1.default)(org_ref01_resdata_up0.id === org_ref01_data_up0.id);
        (0, node_assert_1.default)(org_ref01_resdata_up0[org_ref01_markdef_up0.name] === org_ref01_markdef_up0.value);
        // LOAD
        const org_ref01_match_dt0 = {};
        org_ref01_match_dt0.id = org_ref01_data.id;
        const org_ref01_data_dt0 = (await org_ref01_ent.load(org_ref01_match_dt0)).data();
        (0, node_assert_1.default)(org_ref01_data_dt0.id === org_ref01_data.id);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/org/OrgTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['org01', 'org02', 'org03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_ORG_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_ORG_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_ORG_ENTID'];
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
//# sourceMappingURL=OrgEntity.test.js.map