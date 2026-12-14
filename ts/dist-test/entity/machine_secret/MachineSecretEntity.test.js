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
(0, node_test_1.describe)('MachineSecretEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.MachineSecret();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.MachineSecret().load({ "machine_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.InstaboxSDK.test();
        const given = { machine_id: "route101" };
        const dflt = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }));
        for (const [ent, data] of [[client.MachineSecret(given), {}], [client.MachineSecret(), given], [dflt.MachineSecret(), {}]]) {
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
            .prepare({ path: "/v1/machines/{id}/secrets", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['create', 'update', 'load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'machine_secret.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "directSecrets": { "a": true, "h": "Direct Secrets", "n": "directSecrets", "op": { "update": { "req": false, "type": "`$ARRAY`" } }, "r": true, "sh": "Direct references (names and paths, never values), envSecrets included.", "t": "`$ARRAY`", "key$": "directSecrets", "index$": 0 }, "envSecrets": { "a": true, "h": "Env Secrets", "n": "envSecrets", "op": { "update": { "req": false, "type": "`$ARRAY`" } }, "r": true, "sh": "Direct references that are exactly the same-name shorthand ({secret X, env X}, no file).", "t": "`$ARRAY`", "key$": "envSecrets", "index$": 1 }, "guest": { "a": true, "h": "Guest", "n": "guest", "r": false, "sh": "Managed environment and public CA installation.", "t": "`$OBJECT`", "key$": "guest", "index$": 2 }, "items": { "a": true, "h": "Items", "n": "items", "r": true, "sh": "Effective selected Secrets, including proxy all.", "t": "`$ARRAY`", "key$": "items", "index$": 3 }, "proxy": { "a": true, "h": "Proxy", "n": "proxy", "r": false, "sh": "Last node acknowledgement, not continuous health.", "t": "`$OBJECT`", "key$": "proxy", "index$": 4 }, "secrets": { "a": true, "h": "Secrets", "n": "secrets", "op": { "update": { "req": false, "type": "`$ANY`" } }, "r": true, "sh": "Proxy selection only.", "t": "`$ANY`", "union": { "branches": 2, "count": 1, "depth": 0 }, "key$": "secrets", "index$": 5 }, "usage": { "a": true, "h": "Usage", "n": "usage", "r": false, "sh": "Present when the server records proxied request counts: one entry per selected proxy Secret.", "t": "`$ARRAY`", "key$": "usage", "index$": 6 }, "version": { "a": true, "h": "Version", "n": "version", "r": true, "sh": "Version of this sandbox's selection configuration.", "t": "`$INTEGER`", "key$": "version", "index$": 7 } }, "name": "machine_secret", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "co": { "id": "POST /v1/machines/{id}/secrets", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/v1/machines/{id}/secrets", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "secrets" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "create" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/secrets", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/secrets", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "secrets" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "bf": ["directSecrets", "envSecrets", "secrets"], "co": { "id": "PATCH /v1/machines/{id}/secrets", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "PATCH", "o": "/v1/machines/{id}/secrets", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "secrets" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }]] }, "key$": "machine_secret", "fact": { "desc": { "cell": "A sandbox's selection of workspace secrets and their delivery status; create delivers them again.", "code": "`A sandbox's selection of workspace secrets and their delivery status; create delivers them again.`", "codecell": "`A sandbox's selection of workspace secrets and their delivery status; create delivers them again.`", "flat": "A sandbox's selection of workspace secrets and their delivery status; create delivers them again.", "inline": "A sandbox's selection of workspace secrets and their delivery status; create delivers them again.", "label": "A sandbox's selection of workspace secrets and their delivery status; create delivers them again.", "link": "A%20sandbox's%20selection%20of%20workspace%20secrets%20and%20their%20delivery%20status;%20create%20delivers%20them%20again.", "raw": "A sandbox's selection of workspace secrets and their delivery status; create delivers them again.", "text": "A sandbox's selection of workspace secrets and their delivery status; create delivers them again.", "vendor": false } }, "name__orig": "machine_secret", "Name": "MachineSecret", "name_": "machine_secret", "name-": "machine-secret", "NAME": "MACHINE_SECRET", "index$": 20 }, { "active": true, "entity": "machine_secret", "key$": "BasicMachineSecretFlow", "kind": "basic", "name": "BasicMachineSecretFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "machine_secret_ref01" }, "m": { "machine_id": "machine01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": { "ref": "machine_secret_ref01", "srcdatavar": "machine_secret_ref01_data", "suffix": "_up0" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-machine_secret_ref01" } }], "v": [], "index$": 1 }, { "a": true, "d": {}, "i": { "ref": "machine_secret_ref01", "srcdatavar": "machine_secret_ref01_data", "suffix": "_dt0" }, "m": { "id": "machine_secret01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-machine_secret_ref01" } }], "index$": 2 }] }, 'MachineSecret', { "POST /v1/machines/{id}/secrets": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$", "type": "string" }, "x-ref": "#/components/parameters/MachineRef", "index$": 0 }] }, "GET /v1/machines/{id}/secrets": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$", "type": "string" }, "x-ref": "#/components/parameters/MachineRef", "index$": 0 }] }, "PATCH /v1/machines/{id}/secrets": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "directSecrets": { "description": "Replaces the direct references in full; [] clears. Not sent together with envSecrets. Null is rejected.", "items": { "description": "A reference to a direct (delivery env) Secret: its real value as the variable `env` (exported by login shells), as a file at `file` (home-relative; the value stays on tmpfs at /run/instabox/secrets/files and the home path is a symlink to it), or both. Names and paths only; values are never returned.", "properties": { "env": { "description": "Not reserved (PATH, HOME, BASH_ENV, IFS, CA variables, ...) and no INSTABOX_ or SSH_ prefix.", "pattern": "^[A-Za-z_][A-Za-z0-9_]{0,127}$", "type": "string" }, "file": { "description": "Clean path relative to the home directory, without .. components.", "maxLength": 255, "type": "string" }, "secret": { "description": "A unique environment variable name within an org. The names a sandbox's env reserves are reserved (shell variables such as PATH, HOME, BASH_ENV, ENV and IFS, session and trust-store variables, and INSTABOX_ and SSH_ prefixes). A Secret saved under a name before it was reserved is not delivered: the machine's guest status names it.", "pattern": "^[A-Za-z_][A-Za-z0-9_]{0,127}$", "type": "string", "x-ref": "#/components/schemas/SecretName" } }, "required": ["secret"], "type": "object", "x-ref": "#/components/schemas/DirectSecret" }, "maxItems": 64, "type": "array", "key$": "directSecrets" }, "envSecrets": { "description": "Explicit env names; [] clears. Omission keeps the prior list. Null and all are rejected.", "items": { "description": "A unique environment variable name within an org. The names a sandbox's env reserves are reserved (shell variables such as PATH, HOME, BASH_ENV, ENV and IFS, session and trust-store variables, and INSTABOX_ and SSH_ prefixes). A Secret saved under a name before it was reserved is not delivered: the machine's guest status names it.", "pattern": "^[A-Za-z_][A-Za-z0-9_]{0,127}$", "type": "string", "x-ref": "#/components/schemas/SecretName" }, "type": "array", "key$": "envSecrets" }, "secrets": { "description": "Proxy selection only. All includes current and future proxy Secrets in the sandbox's org. Explicit names resolve to stable IDs. An empty array selects none. Deleting and recreating a name does not restore an explicit grant. Null is rejected.", "oneOf": [{ "const": "all", "type": "string" }, { "items": { "description": "A unique environment variable name within an org. The names a sandbox's env reserves are reserved (shell variables such as PATH, HOME, BASH_ENV, ENV and IFS, session and trust-store variables, and INSTABOX_ and SSH_ prefixes). A Secret saved under a name before it was reserved is not delivered: the machine's guest status names it.", "pattern": "^[A-Za-z_][A-Za-z0-9_]{0,127}$", "type": "string", "x-ref": "#/components/schemas/SecretName" }, "type": "array" }], "x-ref": "#/components/schemas/SecretSelection", "key$": "secrets" } }, "type": "object", "x-ref": "#/components/schemas/UpdateMachineSecretsRequest" } } }, "required": true }, "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$", "type": "string" }, "x-ref": "#/components/parameters/MachineRef", "index$": 0 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "machine_secret.create.0": "GET-only live run: needs POST /v1/machines/{id}/secrets", "machine_secret.update.1": "GET-only live run: needs PATCH /v1/machines/{id}/secrets" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const machine_secret_ref01_ent = client.MachineSecret();
        let machine_secret_ref01_data = setup.data.new.machine_secret['machine_secret_ref01'];
        machine_secret_ref01_data['machine_id'] = setup.idmap['machine01'];
        machine_secret_ref01_data = (await machine_secret_ref01_ent.create(machine_secret_ref01_data)).data();
        (0, node_assert_1.default)(null != machine_secret_ref01_data);
        // UPDATE
        const machine_secret_ref01_data_up0 = {};
        const machine_secret_ref01_resdata_up0 = (await machine_secret_ref01_ent.update(machine_secret_ref01_data_up0)).data();
        (0, node_assert_1.default)(null != machine_secret_ref01_resdata_up0);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/machine_secret/MachineSecretTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['machine_secret01', 'machine_secret02', 'machine_secret03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_MACHINE_SECRET_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_MACHINE_SECRET_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_MACHINE_SECRET_ENTID'];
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
//# sourceMappingURL=MachineSecretEntity.test.js.map