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
(0, node_test_1.describe)('SnapshotEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Snapshot();
        (0, node_assert_1.default)(null != ent);
    });
    class FailHook extends __1.BaseFeature {
        name = 'failhook';
        version = '0.0.1';
        active = true;
        unexpected = 0;
        init() { }
        PreSpec() { throw new Error('snapshot hook failed'); }
        PreUnexpected() { this.unexpected++; }
    }
    (0, node_test_1.test)('stream-error', async () => {
        const offline = { net: { offline: true } };
        await node_assert_1.default.rejects(async () => {
            for await (const _item of __1.InstaboxSDK.test(offline).Snapshot().stream('list')) { }
        }, /offline/);
        for await (const _item of __1.InstaboxSDK.test(offline).Snapshot()
            .stream('list', undefined, { ctrl: { throw: false } })) { }
        if (null != __1.config.feature?.rbac) {
            const denied = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { rbac: { active: true, deny: true } } }));
            await node_assert_1.default.rejects(async () => {
                for await (const _item of denied.Snapshot().stream('list')) { }
            }, (err) => 'rbac_denied' === err.code);
        }
    });
    (0, node_test_1.test)('stream-ctrl', async () => {
        const explain = {};
        const ctrl = { explain };
        for await (const _item of __1.InstaboxSDK.test().Snapshot().stream('list', undefined, { ctrl })) { }
        node_assert_1.default.deepStrictEqual(Object.keys(ctrl), ['explain']);
        (0, node_assert_1.default)(explain === ctrl.explain && 0 < Object.keys(explain).length);
    });
    (0, node_test_1.test)('unexpected', async () => {
        const hook = new FailHook();
        const client = (0, index_1.extendedClient)({ feature: { test: { active: true } }, extend: [hook] });
        await node_assert_1.default.rejects(client.Snapshot().list(), /hook failed/);
        (0, node_assert_1.default)(0 < hook.unexpected);
        const fired = hook.unexpected;
        node_assert_1.default.strictEqual(await client.Snapshot().list(undefined, { throw: false }), undefined);
        (0, node_assert_1.default)(fired < hook.unexpected);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Snapshot().list({ "createdAt": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.InstaboxSDK.test();
        const given = { machine_id: "route101" };
        const dflt = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }));
        for (const [ent, data] of [[client.Snapshot(given), {}], [client.Snapshot(), given], [dflt.Snapshot(), {}]]) {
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
            .prepare({ path: "/v1/machines/{id}/snapshots", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['create', 'list', 'load', 'remove']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'snapshot.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "t": "`$STRING`", "key$": "createdAt", "index$": 0 }, "dataSizeBytes": { "a": true, "fo": "int64", "h": "Data Size Bytes", "n": "dataSizeBytes", "r": false, "sh": "The logical size of the storage disk (`/data`) a sandbox created from it gets, not the bytes stored (the saved data is sparse and compressed); absent for system-files-only snapshots.", "t": "`$INTEGER`", "key$": "dataSizeBytes", "index$": 1 }, "defaultSpec": { "a": true, "h": "Default Spec", "n": "defaultSpec", "r": false, "sh": "The size a sandbox created from this snapshot gets when the create names none: with `sizeLocked`, the vCPUs and memory of the sandbox it was saved from, the only size a create from it may name; without (saved before this rule), the…", "t": "`$ANY`", "key$": "defaultSpec", "index$": 2 }, "description": { "a": true, "h": "Description", "n": "description", "r": false, "t": "`$STRING`", "key$": "description", "index$": 3 }, "error": { "a": true, "h": "Error", "n": "error", "r": false, "sh": "Why a `failed` snapshot failed.", "t": "`$STRING`", "key$": "error", "index$": 4 }, "exclusiveBytes": { "a": true, "de": true, "fo": "int64", "h": "Exclusive Bytes", "n": "exclusiveBytes", "r": false, "sh": "No longer computed; servers leave it out.", "t": "`$INTEGER`", "key$": "exclusiveBytes", "index$": 5 }, "forFork": { "a": true, "h": "For Fork", "n": "forFork", "r": false, "sh": "Saved to fork its source (`instabox fork`, when the native fork cannot run).", "t": "`$BOOLEAN`", "key$": "forFork", "index$": 6 }, "guestUser": { "a": true, "h": "Guest User", "n": "guestUser", "r": false, "sh": "The source sandbox's Linux user (`Machine.guestUser`), which a sandbox created from this snapshot keeps unless the create names another.", "t": "`$STRING`", "key$": "guestUser", "index$": 7 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "sh": "`sn_...` (`im_...` for older snapshots).", "t": "`$STRING`", "key$": "id", "index$": 8 }, "name": { "a": true, "h": "Name", "n": "name", "r": true, "sh": "Unique among the org's live snapshots.", "t": "`$STRING`", "key$": "name", "index$": 9 }, "orgId": { "a": true, "h": "Org Id", "n": "orgId", "r": true, "sh": "The org the snapshot belongs to (its source sandbox's).", "t": "`$STRING`", "key$": "orgId", "index$": 10 }, "publishedAt": { "a": true, "fo": "date-time", "h": "Published At", "n": "publishedAt", "r": false, "sh": "When the visibility became community or official.", "t": "`$STRING`", "key$": "publishedAt", "index$": 11 }, "publisherLogin": { "a": true, "h": "Publisher Login", "n": "publisherLogin", "r": false, "sh": "Who shared or published it.", "t": "`$STRING`", "key$": "publisherLogin", "index$": 12 }, "rootOnly": { "a": true, "h": "Root Only", "n": "rootOnly", "r": false, "sh": "Save the system files only, not the storage (`/data`).", "t": "`$BOOLEAN`", "key$": "rootOnly", "index$": 13 }, "rootSizeBytes": { "a": true, "fo": "int64", "h": "Root Size Bytes", "n": "rootSizeBytes", "r": true, "sh": "The logical size of the system disk a sandbox created from it gets (its provisioned capacity), not the bytes stored: a snapshot is saved sparse and compressed.", "t": "`$INTEGER`", "key$": "rootSizeBytes", "index$": 14 }, "sizeLocked": { "a": true, "h": "Size Locked", "n": "sizeLocked", "r": false, "sh": "True for a snapshot (not of a GPU sandbox) saved since a create from a snapshot gets its source's size one to one: a create from it gets `defaultSpec`'s vCPUs and memory only (another is `400 spec_not_allowed`).", "t": "`$BOOLEAN`", "key$": "sizeLocked", "index$": 15 }, "sourceMachineId": { "a": true, "h": "Source Machine Id", "n": "sourceMachineId", "r": true, "t": "`$STRING`", "key$": "sourceMachineId", "index$": 16 }, "sourceSnapshotSeq": { "a": true, "fo": "int64", "h": "Source Snapshot Seq", "n": "sourceSnapshotSeq", "r": true, "sh": "The source sandbox's saved state (`storage.snapshotSeq`) this snapshot was taken from; 0 for a live snapshot of a sandbox that was never stopped.", "t": "`$INTEGER`", "key$": "sourceSnapshotSeq", "index$": 17 }, "status": { "a": true, "h": "Status", "n": "status", "r": true, "sh": "`ready` can be used.", "t": "`$STRING`", "key$": "status", "index$": 18 }, "template": { "a": true, "h": "Template", "n": "template", "r": true, "t": "`$OBJECT`", "key$": "template", "index$": 19 }, "visibility": { "a": true, "h": "Visibility", "n": "visibility", "r": false, "sh": "Who can create from the snapshot (docs/community-templates.md): `private` (the default, its org's members), `community` (every signed-in account) or `official` (listed next to the built-in templates).", "t": "`$STRING`", "key$": "visibility", "index$": 20 } }, "id": { "field": "id", "name": "id" }, "name": "snapshot", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["description", "forFork", "name", "rootOnly"], "co": { "id": "POST /v1/machines/{id}/snapshots", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "header": [{ "a": true, "explode": false, "k": "header", "n": "idempotency_key", "or": "Idempotency-Key", "r": true, "style": "simple", "t": "`$STRING`", "index$": 0 }], "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/v1/machines/{id}/snapshots", "q": { "exist": ["idempotency_key", "machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "snapshots" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "create" }, "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/snapshots", "source": "openapi3", "version": 2 }, "cr": "required", "g": {}, "k": "http", "m": "GET", "o": "/v1/snapshots", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "snapshots" }], "t": { "req": "`reqdata`", "res": "`body.snapshots`" }, "index$": 0 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/snapshots/{id}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/snapshots/{id}", "q": { "exist": ["id"] }, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "snapshots" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /v1/snapshots/{id}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "header": [{ "a": true, "explode": false, "k": "header", "n": "idempotency_key", "or": "Idempotency-Key", "r": true, "style": "simple", "t": "`$STRING`", "index$": 0 }, { "a": true, "explode": false, "k": "header", "n": "x_confirm_delete", "or": "X-Confirm-Delete", "r": false, "style": "simple", "t": "`$STRING`", "index$": 1 }], "params": [{ "a": true, "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "DELETE", "o": "/v1/snapshots/{id}", "q": { "exist": ["id", "idempotency_key"] }, "r": {}, "s": [{ "lit": "v1" }, { "lit": "snapshots" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }], [{ "entity": "$.main.kit.entity.org", "kind": "field", "via": "orgId" }]] }, "key$": "snapshot", "fact": { "desc": { "cell": "A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.", "code": "`A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.`", "codecell": "`A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.`", "flat": "A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.", "inline": "A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.", "label": "A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.", "link": "A%20saved%20copy%20of%20a%20sandbox's%20system%20files%20and%20storage,%20to%20create%20or%20restore%20sandboxes%20from.", "raw": "A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.", "text": "A saved copy of a sandbox's system files and storage, to create or restore sandboxes from.", "vendor": false } }, "name__orig": "snapshot", "Name": "Snapshot", "name_": "snapshot", "name-": "snapshot", "NAME": "SNAPSHOT", "index$": 31 }, { "active": true, "entity": "snapshot", "key$": "BasicSnapshotFlow", "kind": "basic", "name": "BasicSnapshotFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "snapshot_ref01" }, "m": { "machine_id": "machine01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": {}, "m": {}, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "snapshot_ref01" } }], "index$": 1 }, { "a": true, "d": {}, "i": { "ref": "snapshot_ref01", "srcdatavar": "snapshot_ref01_data", "suffix": "_dt0" }, "m": { "id": "snapshot01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-snapshot_ref01" } }], "index$": 2, "route": "GET /v1/snapshots/{id}", "record": {} }, { "a": true, "d": {}, "i": { "ref": "snapshot_ref01", "suffix": "_rm0" }, "m": { "id": "snapshot01" }, "o": "remove", "s": [], "v": [], "index$": 3 }, { "a": true, "d": {}, "i": { "suffix": "_rt0" }, "m": {}, "o": "list", "s": [], "v": [{ "apply": "ItemNotExists", "def": { "ref": "snapshot_ref01" } }], "index$": 4 }] }, 'Snapshot', { "POST /v1/machines/{id}/snapshots": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "description": { "type": "string", "key$": "description" }, "forFork": { "default": false, "description": "Saved to fork its source (`instabox fork`, when the native fork cannot run). For a free source, the server records its max-run window as activity extended it, and a sandbox the same user creates from this snapshot in the next 30 minutes starts with that window, as a native fork does. Names no window.", "type": "boolean", "key$": "forFork" }, "name": { "description": "Unique among the workspace's snapshots; 1-128 letters, digits, '.', '_' or '-', starting with a letter or digit and not with sn_ or im_.", "type": "string", "key$": "name" }, "rootOnly": { "default": false, "description": "Save the system files only, not the storage (`/data`).", "type": "boolean", "key$": "rootOnly" } }, "required": ["name"], "type": "object", "x-ref": "#/components/schemas/CreateSnapshotRequest" } } }, "required": true }, "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }, { "description": "Client-generated key, 1-200 printable ASCII characters, scoped to the\nuser. Same key and same method+path+body returns the original response;\nsame key with a different request returns `409 idempotency_conflict`.\nRecords are kept for 7 days.\n", "in": "header", "name": "Idempotency-Key", "required": true, "schema": { "maxLength": 200, "minLength": 1, "pattern": "^[\\x21-\\x7e]+$", "type": "string" }, "x-ref": "#/components/parameters/IdempotencyKey", "index$": 1 }] }, "GET /v1/snapshots": { "protocol": "http", "parameters": [] }, "GET /v1/snapshots/{id}": { "protocol": "http", "parameters": [{ "description": "Snapshot ID (`sn_`, or `im_` for older snapshots, + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "x-ref": "#/components/parameters/SnapshotID", "index$": 0 }] }, "DELETE /v1/snapshots/{id}": { "protocol": "http", "parameters": [{ "description": "Snapshot ID (`sn_`, or `im_` for older snapshots, + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "x-ref": "#/components/parameters/SnapshotID", "index$": 0 }, { "description": "Client-generated key, 1-200 printable ASCII characters, scoped to the\nuser. Same key and same method+path+body returns the original response;\nsame key with a different request returns `409 idempotency_conflict`.\nRecords are kept for 7 days.\n", "in": "header", "name": "Idempotency-Key", "required": true, "schema": { "maxLength": 200, "minLength": 1, "pattern": "^[\\x21-\\x7e]+$", "type": "string" }, "x-ref": "#/components/parameters/IdempotencyKey", "index$": 1 }, { "description": "Guard against deleting the wrong resource: the ID or the exact name of\nthe sandbox or snapshot being deleted. When sent, any other value\n(empty, another resource's name or ID, or the header twice) is\n`409 delete_confirmation_required` and nothing is deleted; the\nIdempotency-Key can then be reused. A sandbox delete with an API key\ncreated on or after the server's `confirmDeleteKeysFrom` cutover must\nsend it (without it: the same 409, naming the ID to send); otherwise,\nwithout the header, the delete proceeds as before (an API key's\nresponse then carries a `Warning` header). The instabox CLI, the SDKs,\nthe hosted MCP server and the dashboard send it.\n", "in": "header", "name": "X-Confirm-Delete", "required": false, "schema": { "type": "string" }, "x-ref": "#/components/parameters/ConfirmDelete", "index$": 2 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "snapshot.create.0": "GET-only live run: needs POST /v1/machines/{id}/snapshots", "snapshot.remove.3": "GET-only live run: needs DELETE /v1/snapshots/{id}", "snapshot.list.4": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const snapshot_ref01_ent = client.Snapshot();
        let snapshot_ref01_data = setup.data.new.snapshot['snapshot_ref01'];
        snapshot_ref01_data['machine_id'] = setup.idmap['machine01'];
        snapshot_ref01_data = (await snapshot_ref01_ent.create(snapshot_ref01_data)).data();
        (0, node_assert_1.default)(null != snapshot_ref01_data.id);
        // LIST
        const snapshot_ref01_match = {};
        const snapshot_ref01_list = (await snapshot_ref01_ent.list(snapshot_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(snapshot_ref01_list, { id: snapshot_ref01_data.id })));
        // LOAD
        const snapshot_ref01_match_dt0 = {};
        snapshot_ref01_match_dt0.id = snapshot_ref01_data.id;
        const snapshot_ref01_data_dt0 = (await snapshot_ref01_ent.load(snapshot_ref01_match_dt0)).data();
        (0, node_assert_1.default)(snapshot_ref01_data_dt0.id === snapshot_ref01_data.id);
        // REMOVE
        const snapshot_ref01_match_rm0 = { id: snapshot_ref01_data.id };
        await snapshot_ref01_ent.remove(snapshot_ref01_match_rm0);
        // LIST
        const snapshot_ref01_match_rt0 = {};
        const snapshot_ref01_list_rt0 = (await snapshot_ref01_ent.list(snapshot_ref01_match_rt0)).map((e) => e.data());
        (0, node_assert_1.default)(isempty(select(snapshot_ref01_list_rt0, { id: snapshot_ref01_data.id })));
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/snapshot/SnapshotTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['snapshot01', 'snapshot02', 'snapshot03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_SNAPSHOT_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_SNAPSHOT_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_SNAPSHOT_ENTID'];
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
//# sourceMappingURL=SnapshotEntity.test.js.map