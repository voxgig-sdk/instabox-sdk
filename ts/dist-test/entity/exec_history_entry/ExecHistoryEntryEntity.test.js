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
(0, node_test_1.describe)('ExecHistoryEntryEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.ExecHistoryEntry();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.ExecHistoryEntry().list({ "machine_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list', 'load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'exec_history_entry.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "command": { "a": true, "h": "Command", "n": "command", "r": true, "sh": "The request's `cmd`, its `argv` quoted for a shell, or its `historyCommand`; cut at 4096 bytes.", "t": "`$STRING`", "key$": "command", "index$": 0 }, "cwd": { "a": true, "h": "Cwd", "n": "cwd", "r": false, "sh": "The request's `cwd` (absent: HOME).", "t": "`$STRING`", "key$": "cwd", "index$": 1 }, "durationMs": { "a": true, "fo": "int64", "h": "Duration Ms", "n": "durationMs", "r": true, "t": "`$INTEGER`", "key$": "durationMs", "index$": 2 }, "endedAt": { "a": true, "fo": "date-time", "h": "Ended At", "n": "endedAt", "r": true, "t": "`$STRING`", "key$": "endedAt", "index$": 3 }, "exitCode": { "a": true, "h": "Exit Code", "n": "exitCode", "r": true, "sh": "The `ExecResult`'s exit code; -1 for `lost`, `cancelled` and `unreachable`.", "t": "`$INTEGER`", "key$": "exitCode", "index$": 4 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "sh": "Command ID (`ex_…`).", "t": "`$STRING`", "key$": "id", "index$": 5 }, "machineId": { "a": true, "h": "Machine Id", "n": "machineId", "r": true, "t": "`$STRING`", "key$": "machineId", "index$": 6 }, "outputTruncated": { "a": true, "h": "Output Truncated", "n": "outputTruncated", "r": true, "sh": "The stored output is cut: the history keeps the first 64 KiB of each stream.", "t": "`$BOOLEAN`", "key$": "outputTruncated", "index$": 7 }, "signal": { "a": true, "h": "Signal", "n": "signal", "r": false, "sh": "The signal that killed the command, as the sandbox named it (absent otherwise).", "t": "`$STRING`", "key$": "signal", "index$": 8 }, "startedAt": { "a": true, "fo": "date-time", "h": "Started At", "n": "startedAt", "r": true, "t": "`$STRING`", "key$": "startedAt", "index$": 9 }, "status": { "a": true, "h": "Status", "n": "status", "r": true, "sh": "How the command ended: `exited` (exit code reported; `signal` set if a signal killed it), `timed_out` (killed after `timeoutSeconds`), `lost` (the connection to the sandbox ended before the exit status; it may have run), `cancelled` (the…", "t": "`$STRING`", "key$": "status", "index$": 10 }, "stderr": { "a": true, "h": "Stderr", "n": "stderr", "r": false, "sh": "The stored stderr (`GET /v1/machines/{id}/history/{execId}` only).", "t": "`$STRING`", "key$": "stderr", "index$": 11 }, "stderrBytes": { "a": true, "h": "Stderr Bytes", "n": "stderrBytes", "r": true, "sh": "Size of the stored stderr.", "t": "`$INTEGER`", "key$": "stderrBytes", "index$": 12 }, "stdout": { "a": true, "h": "Stdout", "n": "stdout", "r": false, "sh": "The stored stdout (`GET /v1/machines/{id}/history/{execId}` only).", "t": "`$STRING`", "key$": "stdout", "index$": 13 }, "stdoutBytes": { "a": true, "h": "Stdout Bytes", "n": "stdoutBytes", "r": true, "sh": "Size of the stored stdout.", "t": "`$INTEGER`", "key$": "stdoutBytes", "index$": 14 }, "streamed": { "a": true, "h": "Streamed", "n": "streamed", "r": true, "sh": "The client streamed the output (`Accept: text/event-stream`).", "t": "`$BOOLEAN`", "key$": "streamed", "index$": 15 }, "timedOut": { "a": true, "h": "Timed Out", "n": "timedOut", "r": true, "t": "`$BOOLEAN`", "key$": "timedOut", "index$": 16 }, "truncated": { "a": true, "h": "Truncated", "n": "truncated", "r": true, "sh": "The exec's result had its output cut at 1 MiB per stream (never for a streamed exec).", "t": "`$BOOLEAN`", "key$": "truncated", "index$": 17 }, "userId": { "a": true, "fo": "int64", "h": "User Id", "n": "userId", "r": true, "sh": "The account that ran it.", "t": "`$INTEGER`", "key$": "userId", "index$": 18 } }, "id": { "field": "id", "name": "id" }, "name": "exec_history_entry", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/history", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "cursor", "or": "cursor", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }, { "a": true, "explode": true, "k": "query", "n": "limit", "or": "limit", "r": false, "style": "form", "t": "`$INTEGER`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/history", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "history" }], "t": { "page": { "cursor": "`body.nextCursor`" }, "req": "`reqdata`", "res": "`body.commands`" }, "index$": 0 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/history/{execId}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "execId", "r": true, "t": "`$STRING`", "index$": 0 }, { "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/history/{execId}", "q": { "exist": ["id", "machine_id"] }, "r": { "param": { "execId": "id", "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "history" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }]] }, "key$": "exec_history_entry", "fact": { "desc": { "cell": "A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.", "code": "`A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.`", "codecell": "`A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.`", "flat": "A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.", "inline": "A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.", "label": "A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.", "link": "A%20command%20run%20in%20a%20sandbox%20through%20exec,%20with%20its%20exit%20code%20and%20stored%20output.%20The%20list%20is%20newest%20first.", "raw": "A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.", "text": "A command run in a sandbox through exec, with its exit code and stored output. The list is newest first.", "vendor": false } }, "name__orig": "exec_history_entry", "Name": "ExecHistoryEntry", "name_": "exec_history_entry", "name-": "exec-history-entry", "NAME": "EXEC_HISTORY_ENTRY", "index$": 4 }, { "active": true, "entity": "exec_history_entry", "key$": "BasicExecHistoryEntryFlow", "kind": "basic", "name": "BasicExecHistoryEntryFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": { "machine_id": "machine01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "exec_history_entry_ref01" } }], "index$": 0 }, { "a": true, "d": {}, "i": { "ref": "exec_history_entry_ref01", "srcdatavar": "exec_history_entry_ref01_data", "suffix": "_dt0" }, "m": { "id": "exec_history_entry01", "machine_id": "machine01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-exec_history_entry_ref01" } }], "index$": 1, "route": "GET /v1/machines/{id}/history/{execId}", "record": {} }] }, 'ExecHistoryEntry', { "GET /v1/machines/{id}/history": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$", "type": "string" }, "x-ref": "#/components/parameters/MachineRef", "index$": 0 }, { "description": "Default 50.", "in": "query", "name": "limit", "schema": { "maximum": 200, "minimum": 1, "type": "integer" }, "index$": 1 }, { "description": "The previous page's nextCursor.", "in": "query", "name": "cursor", "schema": { "type": "string" }, "index$": 2 }] }, "GET /v1/machines/{id}/history/{execId}": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$", "type": "string" }, "x-ref": "#/components/parameters/MachineRef", "index$": 0 }, { "description": "A command ID (`ex_…`) from the history, or `latest` for the newest command.", "in": "path", "name": "execId", "required": true, "schema": { "type": "string" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let exec_history_entry_ref01_data = Object.values(setup.data.existing.exec_history_entry)[0];
        // LIST
        const exec_history_entry_ref01_ent = client.ExecHistoryEntry();
        const exec_history_entry_ref01_match = {};
        exec_history_entry_ref01_match['machine_id'] = setup.idmap['machine01'];
        const exec_history_entry_ref01_list = (await exec_history_entry_ref01_ent.list(exec_history_entry_ref01_match)).map((e) => e.data());
        // LOAD
        const exec_history_entry_ref01_match_dt0 = {};
        exec_history_entry_ref01_match_dt0.id = exec_history_entry_ref01_data.id;
        exec_history_entry_ref01_match_dt0['machine_id'] = setup.idmap['machine_id'] ?? setup.idmap['machine01'];
        const exec_history_entry_ref01_data_dt0 = (await exec_history_entry_ref01_ent.load(exec_history_entry_ref01_match_dt0)).data();
        (0, node_assert_1.default)(exec_history_entry_ref01_data_dt0.id === exec_history_entry_ref01_data.id);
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/exec_history_entry/ExecHistoryEntryTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['exec_history_entry01', 'exec_history_entry02', 'exec_history_entry03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_EXEC_HISTORY_ENTRY_ENTID'];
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
//# sourceMappingURL=ExecHistoryEntryEntity.test.js.map