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
(0, node_test_1.describe)('SshTokenEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.SshToken();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.SshToken().list({ "machine_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.InstaboxSDK.test();
        const given = { machine_id: "route101" };
        const dflt = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }));
        for (const [ent, data] of [[client.SshToken(given), {}], [client.SshToken(), given], [dflt.SshToken(), {}]]) {
            const explain = {};
            await ent.create({ ...data }, { explain });
            for (const val of Object.values(given)) {
                (0, node_assert_1.default)(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url));
            }
        }
    });
    (0, node_test_1.test)('direct-route', async () => {
        const given = { machine_id: "route101" };
        const fetchdef = await __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }))
            .prepare({ path: "/v1/machines/{id}/ssh-tokens", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['create', 'list', 'remove']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'ssh_token.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "background": { "a": true, "h": "Background", "n": "background", "r": false, "sh": "True for a background token.", "t": "`$BOOLEAN`", "key$": "background", "index$": 0 }, "backgroundActive": { "a": true, "h": "Background Active", "n": "backgroundActive", "r": false, "sh": "True when instabox applies background tokens to this sandbox now, so this token's connections do not wake it or keep it awake.", "t": "`$BOOLEAN`", "key$": "backgroundActive", "index$": 1 }, "command": { "a": true, "h": "Command", "n": "command", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "`ssh -p <port> <token>@<host>` (without `-p` on port 22).", "t": "`$STRING`", "key$": "command", "index$": 2 }, "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "op": { "list": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "createdAt", "index$": 3 }, "expiresAt": { "a": true, "fo": "date-time", "h": "Expires At", "n": "expiresAt", "r": false, "sh": "Absent: the token does not expire (`noExpiry`).", "t": "`$STRING`", "key$": "expiresAt", "index$": 4 }, "host": { "a": true, "h": "Host", "n": "host", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "With `port`, `token`, `command` and `moshCommand`: set only in a sign-in session, for a valid token the caller made, when the server kept it (a vault key is configured).", "t": "`$STRING`", "key$": "host", "index$": 5 }, "hostKeyFingerprint": { "a": true, "h": "Host Key Fingerprint", "n": "hostKeyFingerprint", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "SHA256 fingerprint of the SSH server's host key, which ssh asks to confirm on the first connection.", "t": "`$STRING`", "key$": "hostKeyFingerprint", "index$": 6 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "sh": "Connection ID (`cn_…`) of the token's grant.", "t": "`$STRING`", "key$": "id", "index$": 7 }, "machineId": { "a": true, "h": "Machine Id", "n": "machineId", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "machineId", "index$": 8 }, "moshCommand": { "a": true, "h": "Mosh Command", "n": "moshCommand", "r": false, "sh": "The same login with mosh: `mosh --ssh=\"ssh -p <port>\" <token>@<host>` (`mosh <token>@<host>` on port 22).", "t": "`$STRING`", "key$": "moshCommand", "index$": 9 }, "name": { "a": true, "h": "Name", "n": "name", "op": { "create": { "req": false, "type": "`$STRING`" } }, "r": true, "sh": "Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes.", "t": "`$STRING`", "key$": "name", "index$": 10 }, "noExpiry": { "a": true, "h": "No Expiry", "n": "noExpiry", "r": false, "sh": "A token that works until it is revoked: the reply has no `expiresAt`.", "t": "`$BOOLEAN`", "key$": "noExpiry", "index$": 11 }, "port": { "a": true, "h": "Port", "n": "port", "op": { "create": { "req": true, "type": "`$INTEGER`" } }, "r": false, "t": "`$INTEGER`", "key$": "port", "index$": 12 }, "revokedAt": { "a": true, "fo": "date-time", "h": "Revoked At", "n": "revokedAt", "r": false, "t": "`$STRING`", "key$": "revokedAt", "index$": 13 }, "token": { "a": true, "h": "Token", "n": "token", "op": { "create": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "`ibssh_` and 26 lowercase base32 characters (128 bits): the SSH user name.", "t": "`$STRING`", "key$": "token", "index$": 14 }, "ttlSeconds": { "a": true, "h": "Ttl Seconds", "n": "ttlSeconds", "r": false, "sh": "Default 604800 (7 days), max 2592000 (30 days).", "t": "`$INTEGER`", "key$": "ttlSeconds", "index$": 15 } }, "id": { "field": "id", "name": "id" }, "name": "ssh_token", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["background", "name", "noExpiry", "ttlSeconds"], "co": { "id": "POST /v1/machines/{id}/ssh-tokens", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/v1/machines/{id}/ssh-tokens", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "ssh-tokens" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "create" }, "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/ssh-tokens", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/ssh-tokens", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "ssh-tokens" }], "t": { "req": "`reqdata`", "res": "`body.tokens`" }, "index$": 0 }], "key$": "list" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /v1/machines/{id}/ssh-tokens/{tokenID}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "tokenID", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "DELETE", "o": "/v1/machines/{id}/ssh-tokens/{tokenID}", "q": { "exist": ["id", "machine_id"] }, "r": { "param": { "id": "machine_id", "tokenID": "id" } }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "ssh-tokens" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }]] }, "key$": "ssh_token", "fact": { "desc": { "cell": "A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.", "code": "`A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.`", "codecell": "`A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.`", "flat": "A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.", "inline": "A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.", "label": "A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.", "link": "A%20token%20for%20a%20plain%20ssh%20command%20into%20a%20sandbox,%20without%20a%20key.%20remove%20revokes%20one;%20the%20sandbox's%20remove%20with%20the%20action%20ssh_tokens%20revokes%20them%20all.", "raw": "A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.", "text": "A token for a plain ssh command into a sandbox, without a key. remove revokes one; the sandbox's remove with the action ssh_tokens revokes them all.", "vendor": false } }, "name__orig": "ssh_token", "Name": "SshToken", "name_": "ssh_token", "name-": "ssh-token", "NAME": "SSH_TOKEN", "index$": 32 }, { "active": true, "entity": "ssh_token", "key$": "BasicSshTokenFlow", "kind": "basic", "name": "BasicSshTokenFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "ssh_token_ref01" }, "m": { "machine_id": "machine01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": {}, "m": { "machine_id": "machine01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "ssh_token_ref01" } }], "index$": 1 }, { "a": true, "d": {}, "i": { "ref": "ssh_token_ref01", "suffix": "_rm0" }, "m": { "id": "ssh_token01", "machine_id": "machine01" }, "o": "remove", "s": [], "v": [], "index$": 2 }, { "a": true, "d": {}, "i": { "suffix": "_rt0" }, "m": { "machine_id": "machine01" }, "o": "list", "s": [], "v": [{ "apply": "ItemNotExists", "def": { "ref": "ssh_token_ref01" } }], "index$": 3 }] }, 'SshToken', { "POST /v1/machines/{id}/ssh-tokens": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "background": { "description": "A token only for an ADE app that stays connected and sends heartbeats (cmux, Orca, Paseo). Everything else, an editor such as VS Code Remote-SSH included, should use an ordinary token. While instabox applies background tokens to the sandbox (`backgroundActive` in the reply), its SSH connections never wake the sandbox and never count as activity, so they do not keep it awake, and while the sandbox is not running a client that logs in is told it is unavailable. Typing in a terminal and CPU work still keep the sandbox awake, file edits over the connection do not. Otherwise it behaves as an ordinary token. Default false.", "type": "boolean", "key$": "background" }, "name": { "description": "Optional display name; whitespace is trimmed, at most 100 UTF-8 bytes. Existing callers may omit it.", "type": "string", "key$": "name" }, "noExpiry": { "description": "A token that works until it is revoked: the reply has no `expiresAt`. Does not go with `ttlSeconds`.", "type": "boolean", "key$": "noExpiry" }, "ttlSeconds": { "description": "Default 604800 (7 days), max 2592000 (30 days).", "maximum": 2592000, "minimum": 1, "type": "integer", "key$": "ttlSeconds" } }, "type": "object", "x-ref": "#/components/schemas/CreateSSHTokenRequest" } } }, "required": false }, "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }] }, "GET /v1/machines/{id}/ssh-tokens": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }] }, "DELETE /v1/machines/{id}/ssh-tokens/{tokenID}": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }, { "in": "path", "name": "tokenID", "required": true, "schema": { "type": "string" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "ssh_token.create.0": "GET-only live run: needs POST /v1/machines/{id}/ssh-tokens", "ssh_token.remove.2": "GET-only live run: needs DELETE /v1/machines/{id}/ssh-tokens/{tokenID}", "ssh_token.list.3": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const ssh_token_ref01_ent = client.SshToken();
        let ssh_token_ref01_data = setup.data.new.ssh_token['ssh_token_ref01'];
        ssh_token_ref01_data['machine_id'] = setup.idmap['machine01'];
        ssh_token_ref01_data = (await ssh_token_ref01_ent.create(ssh_token_ref01_data)).data();
        (0, node_assert_1.default)(null != ssh_token_ref01_data.id);
        // LIST
        const ssh_token_ref01_match = {};
        ssh_token_ref01_match['machine_id'] = setup.idmap['machine01'];
        const ssh_token_ref01_list = (await ssh_token_ref01_ent.list(ssh_token_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(ssh_token_ref01_list, { id: ssh_token_ref01_data.id })));
        // REMOVE
        const ssh_token_ref01_match_rm0 = { id: ssh_token_ref01_data.id };
        ssh_token_ref01_match_rm0['machine_id'] = setup.idmap['machine_id'] ?? setup.idmap['machine01'];
        await ssh_token_ref01_ent.remove(ssh_token_ref01_match_rm0);
        // LIST
        const ssh_token_ref01_match_rt0 = {};
        ssh_token_ref01_match_rt0['machine_id'] = setup.idmap['machine01'];
        const ssh_token_ref01_list_rt0 = (await ssh_token_ref01_ent.list(ssh_token_ref01_match_rt0)).map((e) => e.data());
        (0, node_assert_1.default)(isempty(select(ssh_token_ref01_list_rt0, { id: ssh_token_ref01_data.id })));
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/ssh_token/SshTokenTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['ssh_token01', 'ssh_token02', 'ssh_token03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_SSH_TOKEN_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_SSH_TOKEN_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_SSH_TOKEN_ENTID'];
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
//# sourceMappingURL=SshTokenEntity.test.js.map