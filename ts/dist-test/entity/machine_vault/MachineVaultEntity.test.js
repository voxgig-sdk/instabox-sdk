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
(0, node_test_1.describe)('MachineVaultEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.MachineVault();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.MachineVault().load({ "machine_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of []) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'machine_vault.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "applied": { "a": true, "h": "Applied", "n": "applied", "op": { "load": { "req": true, "type": "`$ANY`" } }, "r": false, "sh": "The last write into the machine; null: none yet.", "t": "`$ANY`", "key$": "applied", "index$": 0 }, "at": { "a": true, "fo": "date-time", "h": "At", "n": "at", "op": { "update": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "at", "index$": 1 }, "enabled": { "a": true, "h": "Enabled", "n": "enabled", "op": { "load": { "req": true, "type": "`$BOOLEAN`" } }, "r": false, "sh": "The machine takes the Vault.", "t": "`$BOOLEAN`", "key$": "enabled", "index$": 2 }, "env": { "a": true, "h": "Env", "n": "env", "op": { "update": { "req": true, "type": "`$ARRAY`" } }, "r": false, "sh": "The variables exported.", "t": "`$ARRAY`", "key$": "env", "index$": 3 }, "error": { "a": true, "h": "Error", "n": "error", "r": false, "sh": "Why the write failed, when it did.", "t": "`$STRING`", "key$": "error", "index$": 4 }, "files": { "a": true, "h": "Files", "n": "files", "op": { "update": { "req": true, "type": "`$ARRAY`" } }, "r": false, "sh": "The files written (or, when the write failed, those of the last write, kept for the next reconciliation).", "t": "`$ARRAY`", "key$": "files", "index$": 5 }, "items": { "a": true, "h": "Items", "n": "items", "op": { "load": { "req": true, "type": "`$ARRAY`" } }, "r": false, "sh": "The items that apply with the machine's current metadata (none when enabled is false).", "t": "`$ARRAY`", "key$": "items", "index$": 6 }, "kept": { "a": true, "h": "Kept", "n": "kept", "r": false, "sh": "Files that no longer apply but were left (changed in the machine since, or not writable).", "t": "`$ARRAY`", "key$": "kept", "index$": 7 }, "removed": { "a": true, "h": "Removed", "n": "removed", "r": false, "sh": "Files of an earlier write removed because they no longer apply.", "t": "`$ARRAY`", "key$": "removed", "index$": 8 } }, "name": "machine_vault", "op": { "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/vault", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/vault", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "vault" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "co": { "id": "POST /v1/machines/{id}/vault", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/v1/machines/{id}/vault", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "vault" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }]] }, "key$": "machine_vault", "fact": { "desc": { "cell": "What the Vault writes into a sandbox; update writes the current items into it now.", "code": "`What the Vault writes into a sandbox; update writes the current items into it now.`", "codecell": "`What the Vault writes into a sandbox; update writes the current items into it now.`", "flat": "What the Vault writes into a sandbox; update writes the current items into it now.", "inline": "What the Vault writes into a sandbox; update writes the current items into it now.", "label": "What the Vault writes into a sandbox; update writes the current items into it now.", "link": "What%20the%20Vault%20writes%20into%20a%20sandbox;%20update%20writes%20the%20current%20items%20into%20it%20now.", "raw": "What the Vault writes into a sandbox; update writes the current items into it now.", "text": "What the Vault writes into a sandbox; update writes the current items into it now.", "vendor": false } }, "name__orig": "machine_vault", "Name": "MachineVault", "name_": "machine_vault", "name-": "machine-vault", "NAME": "MACHINE_VAULT", "index$": 21 }, { "active": true, "entity": "machine_vault", "key$": "BasicMachineVaultFlow", "kind": "basic", "name": "BasicMachineVaultFlow", "param": {}, "step": [{ "a": false, "d": {}, "i": { "ref": "machine_vault_ref01", "srcdatavar": "machine_vault_ref01_data", "suffix": "_up0", "textfield": "at" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-machine_vault_ref01" } }], "v": [], "unreachable": true }, { "a": false, "d": {}, "i": { "ref": "machine_vault_ref01", "srcdatavar": "machine_vault_ref01_data", "suffix": "_dt0" }, "m": { "id": "machine_vault01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-machine_vault_ref01" } }], "unreachable": true }] }, 'MachineVault', { "GET /v1/machines/{id}/vault": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$", "type": "string" }, "x-ref": "#/components/parameters/MachineRef", "index$": 0 }] }, "POST /v1/machines/{id}/vault": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$", "type": "string" }, "x-ref": "#/components/parameters/MachineRef", "index$": 0 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "machine_vault.update.0": "GET-only live run: needs POST /v1/machines/{id}/vault" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let machine_vault_ref01_data = Object.values(setup.data.existing.machine_vault)[0];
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/machine_vault/MachineVaultTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['machine_vault01', 'machine_vault02', 'machine_vault03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_MACHINE_VAULT_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_MACHINE_VAULT_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_MACHINE_VAULT_ENTID'];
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
//# sourceMappingURL=MachineVaultEntity.test.js.map