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
(0, node_test_1.describe)('ExportEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Export();
        (0, node_assert_1.default)(null != ent);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Export().load({ "id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.InstaboxSDK.test();
        const given = { org_id: "route101" };
        const dflt = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }));
        for (const [ent, data] of [[client.Export(given), {}], [client.Export(), given], [dflt.Export(), {}]]) {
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
            .prepare({ path: "/v1/orgs/{id}/exports", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['create', 'load']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'export.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "bytes": { "a": true, "fo": "int64", "h": "Bytes", "n": "bytes", "r": true, "sh": "The archive's size, once ready.", "t": "`$INTEGER`", "key$": "bytes", "index$": 0 }, "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "t": "`$STRING`", "key$": "createdAt", "index$": 1 }, "error": { "a": true, "h": "Error", "n": "error", "r": false, "t": "`$STRING`", "key$": "error", "index$": 2 }, "expiresAt": { "a": true, "fo": "date-time", "h": "Expires At", "n": "expiresAt", "r": false, "sh": "When a ready archive is deleted, 7 days after it was built and never after the workspace's data.", "t": "`$STRING`", "key$": "expiresAt", "index$": 3 }, "fileName": { "a": true, "h": "File Name", "n": "fileName", "r": true, "sh": "The archive's download name: `<name>-data-<date>.tar.gz`.", "t": "`$STRING`", "key$": "fileName", "index$": 4 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "sh": "`exp_...`", "t": "`$STRING`", "key$": "id", "index$": 5 }, "machineId": { "a": true, "h": "Machine Id", "n": "machineId", "r": false, "t": "`$STRING`", "key$": "machineId", "index$": 6 }, "name": { "a": true, "h": "Name", "n": "name", "r": true, "sh": "The sandbox's or snapshot's name when the export was asked for.", "t": "`$STRING`", "key$": "name", "index$": 7 }, "orgId": { "a": true, "h": "Org Id", "n": "orgId", "r": true, "t": "`$STRING`", "key$": "orgId", "index$": 8 }, "readyAt": { "a": true, "fo": "date-time", "h": "Ready At", "n": "readyAt", "r": false, "t": "`$STRING`", "key$": "readyAt", "index$": 9 }, "requestedBy": { "a": true, "fo": "int64", "h": "Requested By", "n": "requestedBy", "r": false, "t": "`$INTEGER`", "key$": "requestedBy", "index$": 10 }, "savedAt": { "a": true, "fo": "date-time", "h": "Saved At", "n": "savedAt", "r": false, "sh": "When the disk was saved: the sandbox's last stop or pause, or the snapshot.", "t": "`$STRING`", "key$": "savedAt", "index$": 11 }, "sha256": { "a": true, "h": "Sha256", "n": "sha256", "r": false, "sh": "The archive's SHA-256 (hex), once ready; also its download ETag.", "t": "`$STRING`", "key$": "sha256", "index$": 12 }, "snapshotId": { "a": true, "h": "Snapshot Id", "n": "snapshotId", "r": false, "t": "`$STRING`", "key$": "snapshotId", "index$": 13 }, "status": { "a": true, "h": "Status", "n": "status", "r": true, "sh": "`ready`: download it.", "t": "`$STRING`", "key$": "status", "index$": 14 } }, "id": { "field": "id", "name": "id" }, "name": "export", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["machineId", "snapshotId"], "co": { "id": "POST /v1/orgs/{id}/exports", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "org_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/v1/orgs/{id}/exports", "q": { "exist": ["org_id"] }, "r": { "param": { "id": "org_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "orgs" }, { "var": "org_id" }, { "lit": "exports" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "create" }, "load": { "input": "data", "name": "load", "points": [{ "a": true, "co": { "id": "GET /v1/exports/{id}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/exports/{id}", "q": { "exist": ["id"] }, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "exports" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }, { "a": true, "co": { "id": "GET /v1/exports/{id}/download", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/exports/{id}/download", "q": { "$action": "download", "exist": ["id"] }, "r": {}, "rs": { "binary": true, "kind": "raw", "media": "application/gzip" }, "s": [{ "lit": "v1" }, { "lit": "exports" }, { "var": "id" }, { "lit": "download" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 1 }], "key$": "load" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.org", "kind": "param" }], [{ "entity": "$.main.kit.entity.machine", "kind": "field", "via": "machineId" }], [{ "entity": "$.main.kit.entity.snapshot", "kind": "field", "via": "snapshotId" }]] }, "key$": "export", "fact": { "desc": { "cell": "An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.", "code": "`An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.`", "codecell": "`An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.`", "flat": "An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.", "inline": "An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.", "label": "An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.", "link": "An%20archive%20of%20a%20sandbox's%20or%20a%20snapshot's%20/data:%20create%20starts%20one,%20load%20reads%20its%20progress,%20and%20the%20download%20action%20reads%20the%20archive%20once%20it%20is%20ready.", "raw": "An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.", "text": "An archive of a sandbox's or a snapshot's /data: create starts one, load reads its progress, and the download action reads the archive once it is ready.", "vendor": false } }, "name__orig": "export", "Name": "Export", "name_": "export", "name-": "export", "NAME": "EXPORT", "index$": 5 }, { "active": true, "entity": "export", "key$": "BasicExportFlow", "kind": "basic", "name": "BasicExportFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "export_ref01" }, "m": { "org_id": "org01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": { "ref": "export_ref01", "srcdatavar": "export_ref01_data", "suffix": "_dt0" }, "m": { "id": "export01" }, "o": "load", "s": [], "v": [{ "apply": "TextFieldMark", "def": { "mark": "Mark01-export_ref01" } }], "index$": 1, "route": "GET /v1/exports/{id}", "record": {} }] }, 'Export', { "POST /v1/orgs/{id}/exports": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "description": "One of `machineId` and `snapshotId`.", "properties": { "machineId": { "type": "string", "key$": "machineId" }, "snapshotId": { "type": "string", "key$": "snapshotId" } }, "type": "object", "x-ref": "#/components/schemas/CreateExportRequest" } } }, "required": true }, "parameters": [{ "description": "Organization ID. The caller must be a member.", "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] }, "GET /v1/exports/{id}": { "protocol": "http", "parameters": [{ "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] }, "GET /v1/exports/{id}/download": { "protocol": "http", "parameters": [{ "in": "path", "name": "id", "required": true, "schema": { "type": "string" }, "index$": 0 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "export.create.0": "GET-only live run: needs POST /v1/orgs/{id}/exports", "export.load.1": "GET-only live run: reads a record only export.create.0 gives" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const export_ref01_ent = client.Export();
        let export_ref01_data = setup.data.new.export['export_ref01'];
        export_ref01_data['org_id'] = setup.idmap['org01'];
        export_ref01_data = (await export_ref01_ent.create(export_ref01_data)).data();
        (0, node_assert_1.default)(null != export_ref01_data.id);
        // LOAD
        const export_ref01_match_dt0 = {};
        export_ref01_match_dt0.id = export_ref01_data.id;
        const export_ref01_data_dt0 = (await export_ref01_ent.load(export_ref01_match_dt0)).data();
        (0, node_assert_1.default)(export_ref01_data_dt0.id === export_ref01_data.id);
    });
    (0, node_test_1.test)('file', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ["create", "load"]) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'export.' + op, live))
                return;
        }
        if (live && 'TRUE' === process.env.VOXGIG_GETONLY_GUARD) {
            t.skip('GET-only live run: the FileExportFlow flow writes');
            return;
        }
        const setup = basicSetup();
        const client = setup.client;
        let record = {};
        let moved = 0;
        let offline = 0;
        // Each step addresses its record afresh: a read of text replaces an entity's data.
        const at = (match) => {
            const ent = client.Export();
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
            "export": {
                [match.id ?? Object.keys(setup.data.existing.export ?? {}).sort()[0]]: { ['' === slot ? '$body' : slot]: (0, utility_1.fileContent)('bytes', 64, 0) },
            },
        });
        // CREATE
        const create = { ...setup.data.new.export["export_ref01"] };
        create["org_id"] = setup.idmap["org01"];
        record = (await client.Export().create(create)).data();
        (0, node_assert_1.default)(null != record.id);
        moved += 0;
        // LOAD: slot download get
        if (!setup.live)
            seed({ id: record.id }, "download");
        const got_tf0 = await at({ id: record.id }).binary("download").bytes();
        (0, node_assert_1.default)(0 < got_tf0.length);
        moved++;
        console.log('file: FileExportFlow moved ' + moved + ' transfer(s), ' + offline + ' left to a live run');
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/export/ExportTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['export01', 'export02', 'export03', 'org01', 'org02', 'org03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_EXPORT_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_EXPORT_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_EXPORT_ENTID'];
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
//# sourceMappingURL=ExportEntity.test.js.map