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
(0, node_test_1.describe)('MeEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Me();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Me().load({ "activated": "x" }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'me.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "activated": { "a": true, "h": "Activated", "n": "activated", "r": false, "sh": "This account passed the invite gate (admins always have).", "t": "`$BOOLEAN`", "key$": "activated", "index$": 0 }, "admin": { "a": true, "h": "Admin", "n": "admin", "r": false, "sh": "The user is an admin and may use the admin-only endpoints (`/v1/admin`).", "t": "`$BOOLEAN`", "key$": "admin", "index$": 1 }, "adminUrl": { "a": true, "fo": "uri", "h": "Admin Url", "n": "adminUrl", "r": false, "sh": "Admins only: the origin of the admin console when it has its own (the server's `adminUrl`).", "t": "`$STRING`", "key$": "adminUrl", "index$": 2 }, "allowedSpecs": { "a": true, "h": "Allowed Specs", "n": "allowedSpecs", "r": false, "sh": "The sizes your new sandboxes may have in your personal org (no `rootDiskGiB`: the template's).", "t": "`$ARRAY`", "key$": "allowedSpecs", "index$": 3 }, "alwaysOnAllowed": { "a": true, "h": "Always On Allowed", "n": "alwaysOnAllowed", "r": false, "sh": "Whether 0 (off) is a choice too, on `org`'s plan (the personal org's for a sign-in session).", "t": "`$BOOLEAN`", "key$": "alwaysOnAllowed", "index$": 4 }, "avatarUrl": { "a": true, "fo": "uri", "h": "Avatar Url", "n": "avatarUrl", "r": false, "t": "`$STRING`", "key$": "avatarUrl", "index$": 5 }, "billingEnabled": { "a": true, "h": "Billing Enabled", "n": "billingEnabled", "r": false, "sh": "Paid plans can be subscribed: the server has Stripe configured.", "t": "`$BOOLEAN`", "key$": "billingEnabled", "index$": 6 }, "csrfToken": { "a": true, "h": "Csrf Token", "n": "csrfToken", "r": false, "sh": "Browser sessions only.", "t": "`$STRING`", "key$": "csrfToken", "index$": 7 }, "directSecretRefs": { "a": true, "h": "Direct Secret Refs", "n": "directSecretRefs", "r": false, "sh": "This site takes direct Secret file references and renamed variables (`directSecrets`) and exec `secretEnvs`.", "t": "`$BOOLEAN`", "key$": "directSecretRefs", "index$": 8 }, "disabled": { "a": true, "h": "Disabled", "n": "disabled", "r": false, "sh": "An administrator disabled the account.", "t": "`$BOOLEAN`", "key$": "disabled", "index$": 9 }, "diskResize": { "a": true, "h": "Disk Resize", "n": "diskResize", "r": false, "sh": "An admin's override of disk growth (`PATCH /v1/machines/{id}` `persistentDiskGiB`, `rootDiskGiB`): `allow` grows free sandboxes' disks too, `deny` none.", "t": "`$STRING`", "key$": "diskResize", "index$": 10 }, "email": { "a": true, "h": "Email", "n": "email", "r": false, "sh": "The account's email, which an org invite must be sent to for it to join.", "t": "`$STRING`", "key$": "email", "index$": 11 }, "emailInvites": { "a": true, "h": "Email Invites", "n": "emailInvites", "r": false, "sh": "This server emails workspace invites (server.json `email`).", "t": "`$BOOLEAN`", "key$": "emailInvites", "index$": 12 }, "exportOnly": { "a": true, "h": "Export Only", "n": "exportOnly", "r": false, "sh": "This session can only export the account's own data (docs/data-export.md, \"Disabled accounts\"): `GET /v1/orgs`, `GET` and `POST /v1/orgs/{id}/exports`, `GET /v1/exports/{id}` and its download.", "t": "`$BOOLEAN`", "key$": "exportOnly", "index$": 13 }, "fixedAutoSuspendSeconds": { "a": true, "h": "Fixed Auto Suspend Seconds", "n": "fixedAutoSuspendSeconds", "r": false, "sh": "The idle auto-suspend every sandbox of this account gets on a server that offers no choice; absent when the account chooses (`manualLifecycle`, or `idleChoicesSeconds`).", "t": "`$INTEGER`", "key$": "fixedAutoSuspendSeconds", "index$": 14 }, "idleChoicesSeconds": { "a": true, "h": "Idle Choices Seconds", "n": "idleChoicesSeconds", "r": false, "sh": "The idle times offered (300 to 1800, 5 to 30 minutes; docs/pricing.md): a request may send any whole minute from the first to the last.", "t": "`$ARRAY`", "key$": "idleChoicesSeconds", "index$": 15 }, "inviteRequired": { "a": true, "h": "Invite Required", "n": "inviteRequired", "r": false, "sh": "This server gates new accounts behind an invite code (docs/invites.md).", "t": "`$BOOLEAN`", "key$": "inviteRequired", "index$": 16 }, "liveResize": { "a": true, "h": "Live Resize", "n": "liveResize", "r": false, "sh": "The `apply` this account's workspace may send with `PATCH /v1/machines/{id}` to change a running sandbox's `vcpus` and `memMiB` without a restart: `move` or `live`.", "t": "`$STRING`", "key$": "liveResize", "index$": 17 }, "login": { "a": true, "h": "Login", "n": "login", "r": true, "sh": "GitHub login at last sign-in (display only).", "t": "`$STRING`", "key$": "login", "index$": 18 }, "macQueue": { "a": true, "h": "Mac Queue", "n": "macQueue", "r": false, "sh": "The server's Mac queue is on (`macQueue`): a macOS create or start that sends `queue` waits for a Mac when none is free.", "t": "`$BOOLEAN`", "key$": "macQueue", "index$": 19 }, "machineMetrics": { "a": true, "h": "Machine Metrics", "n": "machineMetrics", "r": false, "sh": "Clients show this account per-sandbox metrics (the dashboard's Metrics tab, `instabox metrics`): admins always, every account once the server sets `machineMetricsForAll`.", "t": "`$BOOLEAN`", "key$": "machineMetrics", "index$": 20 }, "manualLifecycle": { "a": true, "h": "Manual Lifecycle", "n": "manualLifecycle", "r": false, "sh": "An admin let this account manage its sandboxes' lifecycle (docs/idle-suspend.md): the `autoSuspendAfterSeconds` it sends applies (0: off).", "t": "`$BOOLEAN`", "key$": "manualLifecycle", "index$": 21 }, "movePersonal": { "a": true, "h": "Move Personal", "n": "movePersonal", "r": false, "sh": "This account may move its personal plan into a workspace it owns (`POST /v1/orgs/{id}/billing/move-personal`): admins always, every account once the server sets `movePersonalForAll`.", "t": "`$BOOLEAN`", "key$": "movePersonal", "index$": 22 }, "name": { "a": true, "h": "Name", "n": "name", "r": false, "t": "`$STRING`", "key$": "name", "index$": 23 }, "networkPolicy": { "a": true, "h": "Network Policy", "n": "networkPolicy", "r": false, "sh": "The server offers outbound network policies to this caller: `networkPolicy` is a field of create, fork and `PATCH /v1/machines/{id}`, and clients show the feature.", "t": "`$BOOLEAN`", "key$": "networkPolicy", "index$": 24 }, "oauthPublishing": { "a": true, "h": "Oauth Publishing", "n": "oauthPublishing", "r": false, "sh": "This account may create and edit OAuth apps (`/v1/orgs/{id}/oauth/apps`): admins always, every account once publishing is open to every workspace.", "t": "`$BOOLEAN`", "key$": "oauthPublishing", "index$": 25 }, "org": { "a": true, "h": "Org", "n": "org", "r": false, "sh": "The org `allowedSpecs`, `idleChoicesSeconds` and `alwaysOnAllowed` describe: your personal org, or a workspace key's workspace.", "t": "`$ANY`", "key$": "org", "index$": 26 }, "orgId": { "a": true, "h": "Org Id", "n": "orgId", "r": false, "sh": "Set for a workspace API key: its workspace.", "t": "`$STRING`", "key$": "orgId", "index$": 27 }, "paidActivation": { "a": true, "h": "Paid Activation", "n": "paidActivation", "r": false, "sh": "An account the invite gate holds back may buy a workspace (`POST /v1/orgs`) instead, and is activated once its plan takes effect (docs/invites.md).", "t": "`$BOOLEAN`", "key$": "paidActivation", "index$": 28 }, "plans": { "a": true, "h": "Plans", "n": "plans", "r": false, "sh": "The paid plans an org can go on (Pro, Builder, Team) as this server sells them, for plan pickers.", "t": "`$ARRAY`", "key$": "plans", "index$": 29 }, "resizeRestart": { "a": true, "h": "Resize Restart", "n": "resizeRestart", "r": false, "sh": "This server takes `PATCH /v1/machines/{id}` `apply: \"restart\"` (one stop, resize, start operation).", "t": "`$BOOLEAN`", "key$": "resizeRestart", "index$": 30 }, "termsVersion": { "a": true, "h": "Terms Version", "n": "termsVersion", "r": false, "sh": "The version of the rules of the road (the Terms of Service's acceptable use) this account last agreed to (`PUT /v1/me/terms`).", "t": "`$STRING`", "key$": "termsVersion", "index$": 31 }, "userId": { "a": true, "fo": "int64", "h": "User Id", "n": "userId", "r": true, "sh": "Instabox user ID.", "t": "`$INTEGER`", "key$": "userId", "index$": 32 }, "waitlist": { "a": true, "h": "Waitlist", "n": "waitlist", "r": false, "sh": "The account's place in the line invite codes go out from and its referral link (docs/invites.md, \"Referrals\").", "t": "`$OBJECT`", "key$": "waitlist", "index$": 33 }, "webhooksEnabled": { "a": true, "h": "Webhooks Enabled", "n": "webhooksEnabled", "r": false, "sh": "This server offers org webhooks (docs/webhooks.md).", "t": "`$BOOLEAN`", "key$": "webhooksEnabled", "index$": 34 }, "workspaces": { "a": true, "h": "Workspaces", "n": "workspaces", "r": false, "sh": "Your other orgs, each with its own plan and limits (`GET /v1/usage?org=ID`, `GET /v1/orgs/{id}`).", "t": "`$ARRAY`", "key$": "workspaces", "index$": 35 } }, "name": "me", "op": { "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/me", "source": "openapi3", "version": 2 }, "cr": "required", "g": {}, "k": "http", "m": "GET", "o": "/v1/me", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "me" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.org", "kind": "field", "via": "orgId" }]] }, "key$": "me", "fact": { "desc": { "cell": "The account the key belongs to, with the sandbox sizes it gets.", "code": "`The account the key belongs to, with the sandbox sizes it gets.`", "codecell": "`The account the key belongs to, with the sandbox sizes it gets.`", "flat": "The account the key belongs to, with the sandbox sizes it gets.", "inline": "The account the key belongs to, with the sandbox sizes it gets.", "label": "The account the key belongs to, with the sandbox sizes it gets.", "link": "The%20account%20the%20key%20belongs%20to,%20with%20the%20sandbox%20sizes%20it%20gets.", "raw": "The account the key belongs to, with the sandbox sizes it gets.", "text": "The account the key belongs to, with the sandbox sizes it gets.", "vendor": false } }, "name__orig": "me", "Name": "Me", "name_": "me", "name-": "me", "NAME": "ME", "index$": 22 }, { "active": true, "entity": "me", "key$": "BasicMeFlow", "kind": "basic", "name": "BasicMeFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "me_ref01", "srcdatavar": "me_ref01_data", "suffix": "_dt0" }, "m": {}, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-me_ref01" } }], "index$": 0 }] }, 'Me', { "GET /v1/me": { "protocol": "http", "parameters": [] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let me_ref01_data = Object.values(setup.data.existing.me)[0];
        // LOAD
        const me_ref01_ent = client.Me();
        const me_ref01_match_dt0 = {};
        const me_ref01_data_dt0 = (await me_ref01_ent.load(me_ref01_match_dt0)).data();
        (0, node_assert_1.default)(null != me_ref01_data_dt0);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/me/MeTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['me01', 'me02', 'me03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_ME_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_ME_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_ME_ENTID'];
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
//# sourceMappingURL=MeEntity.test.js.map