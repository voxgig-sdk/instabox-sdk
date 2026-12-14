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
(0, node_test_1.describe)('InviteEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Invite();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Invite().list({ "org_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.InstaboxSDK.test();
        const given = { org_id: "route101" };
        const dflt = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }));
        for (const [ent, data] of [[client.Invite(given), {}], [client.Invite(), given], [dflt.Invite(), {}]]) {
            const explain = {};
            await ent.create({ ...data }, { explain });
            for (const val of Object.values(given)) {
                (0, node_assert_1.default)(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url));
            }
        }
    });
    (0, node_test_1.test)('direct-route', async () => {
        const given = { org_id: "route101" };
        const fetchdef = await __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }))
            .prepare({ path: "/v1/orgs/{id}/invites", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['create', 'list', 'remove']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'invite.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "t": "`$STRING`", "key$": "createdAt", "index$": 0 }, "createdBy": { "a": true, "fo": "int64", "h": "Created By", "n": "createdBy", "r": true, "t": "`$INTEGER`", "key$": "createdBy", "index$": 1 }, "email": { "a": true, "fo": "email", "h": "Email", "n": "email", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "Where the invite was emailed, lowercased.", "t": "`$STRING`", "key$": "email", "index$": 2 }, "expiresAt": { "a": true, "fo": "date-time", "h": "Expires At", "n": "expiresAt", "r": true, "t": "`$STRING`", "key$": "expiresAt", "index$": 3 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "t": "`$STRING`", "key$": "id", "index$": 4 }, "orgId": { "a": true, "h": "Org Id", "n": "orgId", "r": true, "t": "`$STRING`", "key$": "orgId", "index$": 5 }, "redeemedAt": { "a": true, "fo": "date-time", "h": "Redeemed At", "n": "redeemedAt", "r": false, "t": "`$STRING`", "key$": "redeemedAt", "index$": 6 }, "redeemedBy": { "a": true, "fo": "int64", "h": "Redeemed By", "n": "redeemedBy", "r": false, "t": "`$INTEGER`", "key$": "redeemedBy", "index$": 7 }, "revokedAt": { "a": true, "fo": "date-time", "h": "Revoked At", "n": "revokedAt", "r": false, "t": "`$STRING`", "key$": "revokedAt", "index$": 8 }, "role": { "a": true, "h": "Role", "n": "role", "op": { "create": { "req": false, "type": "`$STRING`" } }, "r": true, "sh": "The role the invitee joins with (default member).", "t": "`$STRING`", "key$": "role", "index$": 9 } }, "id": { "field": "id", "name": "id" }, "name": "invite", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "co": { "id": "POST /v1/orgs/{id}/invites/{inviteId}/resend", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "inviteId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "POST", "o": "/v1/orgs/{id}/invites/{inviteId}/resend", "q": { "$action": "resend", "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "inviteId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "invites" }, { "var": "id" }, { "lit": "resend" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }, { "a": true, "bf": ["email", "role"], "co": { "id": "POST /v1/orgs/{id}/invites", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/v1/orgs/{id}/invites", "q": { "exist": ["org_id"] }, "r": { "param": { "id": "org_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "invites" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 1 }], "key$": "create" }, "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}/invites", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}/invites", "q": { "exist": ["org_id"] }, "r": { "param": { "id": "org_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "invites" }], "t": { "req": "`reqdata`", "res": "`body.invites`" }, "index$": 0 }], "key$": "list" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /v1/orgs/{id}/invites/{inviteId}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "inviteId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "DELETE", "o": "/v1/orgs/{id}/invites/{inviteId}", "q": { "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "inviteId": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "invites" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.org", "kind": "param" }]] }, "key$": "invite", "fact": { "desc": { "cell": "An email invite to join a workspace; the resend action sends it again. For the owner and admins.", "code": "`An email invite to join a workspace; the resend action sends it again. For the owner and admins.`", "codecell": "`An email invite to join a workspace; the resend action sends it again. For the owner and admins.`", "flat": "An email invite to join a workspace; the resend action sends it again. For the owner and admins.", "inline": "An email invite to join a workspace; the resend action sends it again. For the owner and admins.", "label": "An email invite to join a workspace; the resend action sends it again. For the owner and admins.", "link": "An%20email%20invite%20to%20join%20a%20workspace;%20the%20resend%20action%20sends%20it%20again.%20For%20the%20owner%20and%20admins.", "raw": "An email invite to join a workspace; the resend action sends it again. For the owner and admins.", "text": "An email invite to join a workspace; the resend action sends it again. For the owner and admins.", "vendor": false } }, "name__orig": "invite", "Name": "Invite", "name_": "invite", "name-": "invite", "NAME": "INVITE", "index$": 13 }, { "active": true, "entity": "invite", "key$": "BasicInviteFlow", "kind": "basic", "name": "BasicInviteFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "invite_ref01" }, "m": { "org_id": "org01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": {}, "m": { "org_id": "org01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "invite_ref01" } }], "index$": 1 }, { "a": true, "d": {}, "i": { "ref": "invite_ref01", "suffix": "_rm0" }, "m": { "id": "invite01", "org_id": "org01" }, "o": "remove", "s": [], "v": [], "index$": 2 }, { "a": true, "d": {}, "i": { "suffix": "_rt0" }, "m": { "org_id": "org01" }, "o": "list", "s": [], "v": [{ "apply": "ItemNotExists", "def": { "ref": "invite_ref01" } }], "index$": 3 }] }, 'Invite', { "POST /v1/orgs/{id}/invites/{inviteId}/resend": { "protocol": "http", "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "description": "Invite ID (oi_...).", "in": "path", "name": "inviteId", "required": true, "schema": { "type": "string" }, "index$": 1 }] }, "POST /v1/orgs/{id}/invites": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "email": { "description": "Whom to invite; only an account with this email can join with it.", "format": "email", "type": "string", "key$": "email" }, "role": { "description": "The role the invitee joins with (default member).", "enum": ["admin", "member"], "type": "string", "key$": "role" } }, "required": ["email"], "type": "object", "x-ref": "#/components/schemas/CreateOrgInviteRequest" } } }, "required": true }, "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] }, "GET /v1/orgs/{id}/invites": { "protocol": "http", "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] }, "DELETE /v1/orgs/{id}/invites/{inviteId}": { "protocol": "http", "parameters": [{ "description": "Org ID (org_...).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "description": "Invite ID (oi_...).", "in": "path", "name": "inviteId", "required": true, "schema": { "type": "string" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "invite.create.0": "GET-only live run: needs POST /v1/orgs/{id}/invites/{inviteId}/resend", "invite.remove.2": "GET-only live run: needs DELETE /v1/orgs/{id}/invites/{inviteId}", "invite.list.3": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const invite_ref01_ent = client.Invite();
        let invite_ref01_data = setup.data.new.invite['invite_ref01'];
        invite_ref01_data['org_id'] = setup.idmap['org01'];
        invite_ref01_data = (await invite_ref01_ent.create(invite_ref01_data)).data();
        (0, node_assert_1.default)(null != invite_ref01_data.id);
        // LIST
        const invite_ref01_match = {};
        invite_ref01_match['org_id'] = setup.idmap['org01'];
        const invite_ref01_list = (await invite_ref01_ent.list(invite_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(invite_ref01_list, { id: invite_ref01_data.id })));
        // REMOVE
        const invite_ref01_match_rm0 = { id: invite_ref01_data.id };
        invite_ref01_match_rm0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01'];
        await invite_ref01_ent.remove(invite_ref01_match_rm0);
        // LIST
        const invite_ref01_match_rt0 = {};
        invite_ref01_match_rt0['org_id'] = setup.idmap['org01'];
        const invite_ref01_list_rt0 = (await invite_ref01_ent.list(invite_ref01_match_rt0)).map((e) => e.data());
        (0, node_assert_1.default)(isempty(select(invite_ref01_list_rt0, { id: invite_ref01_data.id })));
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/invite/InviteTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['invite01', 'invite02', 'invite03', 'org01', 'org02', 'org03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_INVITE_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_INVITE_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_INVITE_ENTID'];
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
//# sourceMappingURL=InviteEntity.test.js.map