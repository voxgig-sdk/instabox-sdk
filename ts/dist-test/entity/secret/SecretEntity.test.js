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
(0, node_test_1.describe)('SecretEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Secret();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Secret().list({ "org_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list', 'update']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'secret.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "t": "`$STRING`", "key$": "createdAt", "index$": 0 }, "delivery": { "a": true, "h": "Delivery", "n": "delivery", "r": true, "sh": "Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443).", "t": "`$STRING`", "key$": "delivery", "index$": 1 }, "hosts": { "a": true, "h": "Hosts", "n": "hosts", "op": { "update": { "req": false, "type": "`$ARRAY`" } }, "r": true, "sh": "Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination.", "t": "`$ARRAY`", "key$": "hosts", "index$": 2 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "sh": "Stable identity retained by replacements; deletion and recreation makes a new ID.", "t": "`$STRING`", "key$": "id", "index$": 3 }, "name": { "a": true, "h": "Name", "n": "name", "r": true, "sh": "A unique environment variable name within an org.", "t": "`$STRING`", "key$": "name", "index$": 4 }, "orgId": { "a": true, "h": "Org Id", "n": "orgId", "r": true, "t": "`$STRING`", "key$": "orgId", "index$": 5 }, "size": { "a": true, "h": "Size", "n": "size", "r": true, "sh": "Raw value size in bytes.", "t": "`$INTEGER`", "key$": "size", "index$": 6 }, "updatedAt": { "a": true, "fo": "date-time", "h": "Updated At", "n": "updatedAt", "r": true, "t": "`$STRING`", "key$": "updatedAt", "index$": 7 }, "value": { "a": true, "h": "Value", "n": "value", "op": { "update": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "UTF-8 text without NUL, at most 65536 bytes.", "t": "`$STRING`", "wo": true, "key$": "value", "index$": 8 }, "version": { "a": true, "h": "Version", "n": "version", "r": true, "t": "`$INTEGER`", "key$": "version", "index$": 9 } }, "id": { "field": "id", "name": "id" }, "name": "secret", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/orgs/{id}/secrets", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/orgs/{id}/secrets", "q": { "exist": ["org_id"] }, "r": { "param": { "id": "org_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "secrets" }], "t": { "req": "`reqdata`", "res": "`body.items`" }, "index$": 0 }], "key$": "list" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /v1/orgs/{id}/secrets/{name}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "name", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "DELETE", "o": "/v1/orgs/{id}/secrets/{name}", "q": { "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "name": "id" } }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "secrets" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "bf": ["delivery", "hosts", "value"], "co": { "id": "PUT /v1/orgs/{id}/secrets/{name}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "name", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "PUT", "o": "/v1/orgs/{id}/secrets/{name}", "q": { "exist": ["id", "org_id"] }, "r": { "param": { "id": "org_id", "name": "id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "secrets" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.org", "kind": "param" }]] }, "key$": "secret", "fact": { "desc": { "cell": "A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.", "code": "`A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.`", "codecell": "`A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.`", "flat": "A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.", "inline": "A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.", "label": "A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.", "link": "A%20workspace%20secret.%20Only%20its%20metadata%20is%20read%20back,%20never%20its%20value.%20update%20creates%20or%20replaces%20one%20by%20name.", "raw": "A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.", "text": "A workspace secret. Only its metadata is read back, never its value. update creates or replaces one by name.", "vendor": false } }, "name__orig": "secret", "Name": "Secret", "name_": "secret", "name-": "secret", "NAME": "SECRET", "index$": 29 }, { "active": true, "entity": "secret", "key$": "BasicSecretFlow", "kind": "basic", "name": "BasicSecretFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": { "org_id": "org01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "secret_ref01" } }], "index$": 0 }, { "a": true, "d": { "org_id": "org01" }, "i": { "ref": "secret_ref01", "srcdatavar": "secret_ref01_data", "suffix": "_up0", "textfield": "createdAt" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-secret_ref01" } }], "v": [], "index$": 1 }] }, 'Secret', { "GET /v1/orgs/{id}/secrets": { "protocol": "http", "parameters": [{ "description": "Organization ID. The caller must be a member.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] }, "DELETE /v1/orgs/{id}/secrets/{name}": { "protocol": "http", "parameters": [{ "description": "Organization ID.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "name", "required": true, "schema": { "description": "A unique environment variable name within an org. The names a sandbox's env reserves are reserved (shell variables such as PATH, HOME, BASH_ENV, ENV and IFS, session and trust-store variables, and INSTABOX_ and SSH_ prefixes). A Secret saved under a name before it was reserved is not delivered: the machine's guest status names it.", "pattern": "^[A-Za-z_][A-Za-z0-9_]{0,127}$", "type": "string", "x-ref": "#/components/schemas/SecretName" }, "index$": 1 }] }, "PUT /v1/orgs/{id}/secrets/{name}": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "allOf": [{ "if": { "properties": { "delivery": { "const": "env" } } }, "then": { "properties": { "hosts": { "maxItems": 0 } } } }], "properties": { "delivery": { "description": "Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). Env supplies the real value, including credentials needed by native database clients. Unsupported traffic never falls back from proxy to env.", "enum": ["proxy", "env"], "type": "string", "x-ref": "#/components/schemas/SecretDelivery", "key$": "delivery" }, "hosts": { "description": "Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. Required for proxy delivery: omitted or empty is 400. No scheme, port, path, partial wildcard, IP literal, or local hostname. Destination checks also reject private and restricted resolved addresses. This scopes credential use, not all sandbox network access.", "items": { "maxLength": 253, "type": "string" }, "maxItems": 32, "type": "array", "x-ref": "#/components/schemas/SecretHosts", "key$": "hosts" }, "value": { "description": "UTF-8 text without NUL, at most 65536 bytes. Empty values are valid. Proxy values must also be valid HTTP header values without CR or LF.", "type": "string", "writeOnly": true, "x-ref": "#/components/schemas/SecretValue", "key$": "value" } }, "required": ["value", "delivery"], "type": "object", "x-ref": "#/components/schemas/PutSecretRequest" } } }, "required": true }, "parameters": [{ "description": "Organization ID.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }, { "in": "path", "name": "name", "required": true, "schema": { "description": "A unique environment variable name within an org. The names a sandbox's env reserves are reserved (shell variables such as PATH, HOME, BASH_ENV, ENV and IFS, session and trust-store variables, and INSTABOX_ and SSH_ prefixes). A Secret saved under a name before it was reserved is not delivered: the machine's guest status names it.", "pattern": "^[A-Za-z_][A-Za-z0-9_]{0,127}$", "type": "string", "x-ref": "#/components/schemas/SecretName" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "secret.update.1": "GET-only live run: needs PUT /v1/orgs/{id}/secrets/{name}" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let secret_ref01_data = Object.values(setup.data.existing.secret)[0];
        // LIST
        const secret_ref01_ent = client.Secret();
        const secret_ref01_match = {};
        secret_ref01_match['org_id'] = setup.idmap['org01'];
        const secret_ref01_list = (await secret_ref01_ent.list(secret_ref01_match)).map((e) => e.data());
        // UPDATE
        const secret_ref01_data_up0 = {};
        secret_ref01_data_up0.id = secret_ref01_data.id;
        secret_ref01_data_up0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01'];
        const secret_ref01_markdef_up0 = { name: 'createdAt', value: 'Mark01-secret_ref01_' + setup.now };
        secret_ref01_data_up0[secret_ref01_markdef_up0.name] = secret_ref01_markdef_up0.value;
        const secret_ref01_resdata_up0 = (await secret_ref01_ent.update(secret_ref01_data_up0)).data();
        (0, node_assert_1.default)(secret_ref01_resdata_up0.id === secret_ref01_data_up0.id);
        (0, node_assert_1.default)(secret_ref01_resdata_up0[secret_ref01_markdef_up0.name] === secret_ref01_markdef_up0.value);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/secret/SecretTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['secret01', 'secret02', 'secret03', 'org01', 'org02', 'org03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_SECRET_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_SECRET_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_SECRET_ENTID'];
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
//# sourceMappingURL=SecretEntity.test.js.map