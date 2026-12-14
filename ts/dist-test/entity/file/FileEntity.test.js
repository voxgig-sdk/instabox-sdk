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
const node_crypto_1 = require("node:crypto");
const node_test_1 = require("node:test");
const node_assert_1 = __importDefault(require("node:assert"));
const live_runner_1 = require("../../live-runner");
const live_entity_1 = require("../../live-entity");
const __1 = require("../../..");
const utility_1 = require("../../utility");
const index_1 = require("../../utility/index");
(0, utility_1.loadEnvLocal)(__dirname + '/../../../../.env.local');
(0, node_test_1.describe)('FileEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.File();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.File().list({ "machine_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'file.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "binary": { "a": true, "h": "Binary", "n": "binary", "r": false, "sh": "The file is not UTF-8 text; content is empty.", "t": "`$BOOLEAN`", "key$": "binary", "index$": 0 }, "content": { "a": true, "h": "Content", "n": "content", "r": false, "sh": "A text file's content (UTF-8).", "t": "`$STRING`", "key$": "content", "index$": 1 }, "created": { "a": true, "h": "Created", "n": "created", "op": { "update": { "req": true, "type": "`$BOOLEAN`" } }, "r": false, "sh": "The file is new (201); false when it replaced one (200).", "t": "`$BOOLEAN`", "key$": "created", "index$": 2 }, "entries": { "a": true, "h": "Entries", "n": "entries", "r": false, "sh": "A directory's entries, directories first, then by name.", "t": "`$ARRAY`", "key$": "entries", "index$": 3 }, "modTime": { "a": true, "fo": "date-time", "h": "Mod Time", "n": "modTime", "op": { "list": { "req": true, "type": "`$STRING`" }, "load": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "modTime", "index$": 4 }, "mode": { "a": true, "h": "Mode", "n": "mode", "r": true, "sh": "As ls -l, for example drwxr-xr-x.", "t": "`$STRING`", "key$": "mode", "index$": 5 }, "name": { "a": true, "h": "Name", "n": "name", "op": { "list": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "name", "index$": 6 }, "path": { "a": true, "h": "Path", "n": "path", "op": { "load": { "req": true, "type": "`$STRING`" }, "update": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "The path read, with symbolic links resolved.", "t": "`$STRING`", "key$": "path", "index$": 7 }, "sha256": { "a": true, "h": "Sha256", "n": "sha256", "op": { "update": { "req": true, "type": "`$STRING`" } }, "r": false, "sh": "Hex SHA-256 of the bytes the server received and wrote.", "t": "`$STRING`", "key$": "sha256", "index$": 8 }, "size": { "a": true, "fo": "int64", "h": "Size", "n": "size", "r": true, "sh": "Bytes; 0 for a directory.", "t": "`$INTEGER`", "key$": "size", "index$": 9 }, "target": { "a": true, "h": "Target", "n": "target", "r": false, "sh": "A symbolic link's target, as stored.", "t": "`$STRING`", "key$": "target", "index$": 10 }, "truncated": { "a": true, "h": "Truncated", "n": "truncated", "r": false, "sh": "The directory has more entries, or the file more bytes, than returned.", "t": "`$BOOLEAN`", "key$": "truncated", "index$": 11 }, "type": { "a": true, "h": "Type", "n": "type", "op": { "list": { "req": true, "type": "`$STRING`" }, "load": { "req": true, "type": "`$STRING`" } }, "r": false, "t": "`$STRING`", "key$": "type", "index$": 12 } }, "name": "file", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/files", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "ex": "/", "explode": true, "k": "query", "n": "path", "or": "path", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/files", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "files" }], "t": { "req": "`reqdata`", "res": "`body.entries`" }, "index$": 0 }, { "a": true, "co": { "id": "GET /v1/snapshots/{id}/files", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "snapshot_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "ex": "/", "explode": true, "k": "query", "n": "path", "or": "path", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/snapshots/{id}/files", "q": { "exist": ["snapshot_id"] }, "r": { "param": { "id": "snapshot_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "snapshots" }, { "var": "snapshot_id" }, { "lit": "files" }], "t": { "req": "`reqdata`", "res": "`body.entries`" }, "index$": 1 }], "key$": "list" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/files", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "ex": "/", "explode": true, "k": "query", "n": "path", "or": "path", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/files", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "files" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "load" }, "update": { "input": "data", "name": "update", "points": [{ "a": true, "co": { "id": "PUT /v1/machines/{id}/files", "source": "openapi3", "version": 2 }, "cr": "optional", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }], "query": [{ "a": true, "explode": true, "k": "query", "n": "mode", "or": "mode", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }, { "a": true, "ex": false, "explode": true, "k": "query", "n": "parent", "or": "parents", "r": false, "style": "form", "t": "`$BOOLEAN`", "index$": 1 }, { "a": true, "explode": true, "k": "query", "n": "path", "or": "path", "r": true, "style": "form", "t": "`$STRING`", "index$": 2 }, { "a": true, "explode": true, "k": "query", "n": "token", "or": "token", "r": false, "style": "form", "t": "`$STRING`", "index$": 3 }] }, "k": "http", "m": "PUT", "o": "/v1/machines/{id}/files", "q": { "exist": ["machine_id", "path"] }, "r": { "param": { "id": "machine_id" } }, "rb": { "binary": true, "kind": "raw", "media": "application/octet-stream" }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "files" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "update" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }], [{ "entity": "$.main.kit.entity.snapshot", "kind": "param" }]] }, "key$": "file", "fact": { "desc": { "cell": "A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.", "code": "`A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.`", "codecell": "`A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.`", "flat": "A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.", "inline": "A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.", "label": "A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.", "link": "A%20file%20or%20directory%20in%20a%20running%20sandbox,%20or%20in%20a%20snapshot.%20list%20reads%20a%20directory's%20entries,%20load%20reads%20a%20path%20whole%20%28a%20file's%20text,%20up%20to%20256%20KiB%29,%20and%20update%20writes%20a%20file's%20bytes.", "raw": "A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.", "text": "A file or directory in a running sandbox, or in a snapshot. list reads a directory's entries, load reads a path whole (a file's text, up to 256 KiB), and update writes a file's bytes.", "vendor": false } }, "name__orig": "file", "Name": "File", "name_": "file", "name-": "file", "NAME": "FILE", "index$": 8 }, { "active": true, "entity": "file", "key$": "BasicFileFlow", "kind": "basic", "name": "BasicFileFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": { "snapshot_id": "snapshot01" }, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "file_ref01" } }], "index$": 0 }, { "a": false, "d": {}, "i": { "ref": "file_ref01", "srcdatavar": "file_ref01_data", "suffix": "_up0", "textfield": "content" }, "m": {}, "o": "update", "s": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-file_ref01" } }], "v": [] }, { "a": false, "d": {}, "i": { "ref": "file_ref01", "srcdatavar": "file_ref01_data", "suffix": "_dt0" }, "m": { "id": "file01" }, "o": "load", "s": [], "v": [], "unreachable": true }] }, 'File', { "GET /v1/machines/{id}/files": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }, { "description": "Absolute path, at most 4096 bytes (default \"/\").", "in": "query", "name": "path", "schema": { "default": "/", "type": "string" }, "index$": 1 }] }, "GET /v1/snapshots/{id}/files": { "protocol": "http", "parameters": [{ "description": "Snapshot ID (`sn_`, or `im_` for older snapshots, + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "x-ref": "#/components/parameters/SnapshotID", "index$": 0 }, { "description": "Absolute path, at most 4096 bytes (default \"/\").", "in": "query", "name": "path", "schema": { "default": "/", "type": "string" }, "x-ref": "#/components/parameters/FilesPath", "index$": 1 }] }, "PUT /v1/machines/{id}/files": { "protocol": "http", "requestBody": { "content": { "application/octet-stream": { "schema": { "format": "binary", "type": "string" } } }, "required": true }, "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }, { "description": "Absolute path of the file, at most 4096 bytes; not ending in \"/\".", "in": "query", "name": "path", "required": true, "schema": { "type": "string" }, "index$": 1 }, { "description": "Octal permissions, for example 0755 (default an existing file's, else 0644).", "in": "query", "name": "mode", "schema": { "pattern": "^0?[0-7]{3}$", "type": "string" }, "index$": 2 }, { "description": "Create missing parent directories (mkdir -p).", "in": "query", "name": "parents", "schema": { "default": false, "type": "boolean" }, "index$": 3 }, { "description": "An upload URL's signed token; replaces the credential.", "in": "query", "name": "token", "schema": { "type": "string" }, "index$": 4 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let file_ref01_data = Object.values(setup.data.existing.file)[0];
        // LIST
        const file_ref01_ent = client.File();
        const file_ref01_match = {};
        file_ref01_match['snapshot_id'] = setup.idmap['snapshot01'];
        const file_ref01_list = (await file_ref01_ent.list(file_ref01_match)).map((e) => e.data());
    });
    (0, node_test_1.test)('file', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of []) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'file.' + op, live))
                return;
        }
        const setup = basicSetup();
        const client = setup.client;
        let record = {};
        let moved = 0;
        let offline = 0;
        // Each step addresses its record afresh: a read of text replaces an entity's data.
        const at = (match) => {
            const ent = client.File();
            ent.data({ ...record, ...match });
            ent.match(match);
            return ent;
        };
        // The model's digest of what a read must return, independent of fileContent.
        const sha256 = (data) => (0, node_crypto_1.createHash)('sha256').update(data).digest('hex');
        // Offline, a read of content the flow did not write reads what the mock is
        // seeded with, under the record it names, or with no id the first by key.
        const seed = (match, slot) => client._features
            .find((f) => 'test' === f.name)?._seedSlots({
            "file": {
                [match.id ?? Object.keys(setup.data.existing.file ?? {}).sort()[0]]: { ['' === slot ? '$body' : slot]: (0, utility_1.fileContent)('bytes', 64, 0) },
            },
        });
        console.log('file: FileFileFlow moved ' + moved + ' transfer(s), ' + offline + ' left to a live run');
    });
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/file/FileTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['file01', 'file02', 'file03', 'machine01', 'machine02', 'machine03', 'snapshot01', 'snapshot02', 'snapshot03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_FILE_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_FILE_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_FILE_ENTID'];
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
//# sourceMappingURL=FileEntity.test.js.map