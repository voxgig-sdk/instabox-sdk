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
(0, node_test_1.describe)('PortEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Port();
        (0, node_assert_1.default)(null != ent);
    });
    class FailHook extends __1.BaseFeature {
        name = 'failhook';
        version = '0.0.1';
        active = true;
        unexpected = 0;
        init() { }
        PreSpec() { throw new Error('port hook failed'); }
        PreUnexpected() { this.unexpected++; }
    }
    (0, node_test_1.test)('stream-error', async () => {
        const offline = { net: { offline: true } };
        await node_assert_1.default.rejects(async () => {
            for await (const _item of __1.InstaboxSDK.test(offline).Port().stream('list')) { }
        }, /offline/);
        for await (const _item of __1.InstaboxSDK.test(offline).Port()
            .stream('list', undefined, { ctrl: { throw: false } })) { }
        if (null != __1.config.feature?.rbac) {
            const denied = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { rbac: { active: true, deny: true } } }));
            await node_assert_1.default.rejects(async () => {
                for await (const _item of denied.Port().stream('list')) { }
            }, (err) => 'rbac_denied' === err.code);
        }
    });
    (0, node_test_1.test)('stream-ctrl', async () => {
        const explain = {};
        const ctrl = { explain };
        for await (const _item of __1.InstaboxSDK.test().Port().stream('list', undefined, { ctrl })) { }
        node_assert_1.default.deepStrictEqual(Object.keys(ctrl), ['explain']);
        (0, node_assert_1.default)(explain === ctrl.explain && 0 < Object.keys(explain).length);
    });
    (0, node_test_1.test)('unexpected', async () => {
        const hook = new FailHook();
        const client = (0, index_1.extendedClient)({ feature: { test: { active: true } }, extend: [hook] });
        await node_assert_1.default.rejects(client.Port().list(), /hook failed/);
        (0, node_assert_1.default)(0 < hook.unexpected);
        const fired = hook.unexpected;
        node_assert_1.default.strictEqual(await client.Port().list(undefined, { throw: false }), undefined);
        (0, node_assert_1.default)(fired < hook.unexpected);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Port().list({ "access": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('create-route', async () => {
        const client = __1.InstaboxSDK.test();
        const given = { machine_id: "route101" };
        const dflt = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ params: given }));
        for (const [ent, data] of [[client.Port(given), {}], [client.Port(), given], [dflt.Port(), {}]]) {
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
            .prepare({ path: "/v1/machines/{id}/ports", method: 'GET' });
        for (const val of Object.values(given)) {
            (0, node_assert_1.default)(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef));
        }
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['create', 'list', 'remove']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'port.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "access": { "a": true, "h": "Access", "n": "access", "op": { "create": { "req": false, "type": "`$STRING`" } }, "r": true, "sh": "`public`: anyone with the URL.", "t": "`$STRING`", "key$": "access", "index$": 0 }, "address": { "a": true, "h": "Address", "n": "address", "r": false, "sh": "`tcp` only: the TLS endpoint `host:port`; the client must send the host as SNI.", "t": "`$STRING`", "key$": "address", "index$": 1 }, "createdAt": { "a": true, "fo": "date-time", "h": "Created At", "n": "createdAt", "r": true, "t": "`$STRING`", "key$": "createdAt", "index$": 2 }, "expiresAt": { "a": true, "de": true, "h": "Expires At", "n": "expiresAt", "r": false, "sh": "Always null (public ports do not expire); kept for older in-guest instabox-port agents.", "t": "`$NULL`", "key$": "expiresAt", "index$": 3 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "sh": "The publication's ID; a new one after an unpublish, an access change or a token rotation.", "t": "`$STRING`", "key$": "id", "index$": 4 }, "machineId": { "a": true, "h": "Machine Id", "n": "machineId", "r": true, "t": "`$STRING`", "key$": "machineId", "index$": 5 }, "name": { "a": true, "h": "Name", "n": "name", "op": { "create": { "req": false, "type": "`$STRING`" } }, "r": true, "sh": "Omitted: the current name, or \"Port N\" for a new port.", "t": "`$STRING`", "key$": "name", "index$": 6 }, "port": { "a": true, "h": "Port", "n": "port", "r": true, "sh": "Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved.", "t": "`$INTEGER`", "key$": "port", "index$": 7 }, "protocol": { "a": true, "h": "Protocol", "n": "protocol", "r": false, "sh": "`http`: an HTTPS URL.", "t": "`$STRING`", "key$": "protocol", "index$": 8 }, "rotateToken": { "a": true, "h": "Rotate Token", "n": "rotateToken", "r": false, "sh": "With a private port: a new token, returned in the response; connections that used the old one close.", "t": "`$BOOLEAN`", "key$": "rotateToken", "index$": 9 }, "token": { "a": true, "h": "Token", "n": "token", "r": false, "sh": "A private port's token (`ibp_...`), only in the publish response that created or rotated it.", "t": "`$STRING`", "key$": "token", "index$": 10 }, "tokenUrl": { "a": true, "fo": "uri", "h": "Token Url", "n": "tokenUrl", "r": false, "sh": "`url` with `?_token=<token>`: the link to share.", "t": "`$STRING`", "key$": "tokenUrl", "index$": 11 }, "url": { "a": true, "fo": "uri", "h": "Url", "n": "url", "r": true, "sh": "`https://<port>-<sandbox>.<domain>` for `http`, `tls://<address>` for `tcp`.", "t": "`$STRING`", "key$": "url", "index$": 12 } }, "id": { "field": "id", "name": "id" }, "name": "port", "op": { "create": { "input": "data", "name": "create", "points": [{ "a": true, "bf": ["access", "name", "port", "protocol", "rotateToken"], "co": { "id": "POST /v1/machines/{id}/ports", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "POST", "o": "/v1/machines/{id}/ports", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "ports" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "create" }, "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/machines/{id}/ports", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/machines/{id}/ports", "q": { "exist": ["machine_id"] }, "r": { "param": { "id": "machine_id" } }, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "ports" }], "t": { "req": "`reqdata`", "res": "`body.ports`" }, "index$": 0 }, { "a": true, "co": { "id": "GET /v1/ports", "source": "openapi3", "version": 2 }, "cr": "required", "g": {}, "k": "http", "m": "GET", "o": "/v1/ports", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "ports" }], "t": { "req": "`reqdata`", "res": "`body.ports`" }, "index$": 1 }], "key$": "list" }, "remove": { "input": "data", "name": "remove", "points": [{ "a": true, "co": { "id": "DELETE /v1/machines/{id}/ports/{port}", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "params": [{ "a": true, "k": "param", "n": "id", "or": "port", "r": true, "t": "`$INTEGER`", "index$": 0 }, { "a": true, "k": "param", "n": "machine_id", "or": "id", "r": true, "t": "`$STRING`", "index$": 1 }] }, "k": "http", "m": "DELETE", "o": "/v1/machines/{id}/ports/{port}", "q": { "exist": ["id", "machine_id"] }, "r": { "param": { "id": "machine_id", "port": "id" } }, "s": [{ "lit": "v1" }, { "lit": "machines" }, { "var": "machine_id" }, { "lit": "ports" }, { "var": "id" }], "t": { "req": "`reqdata`", "res": "`body`" }, "index$": 0 }], "key$": "remove" } }, "relations": { "ancestors": [[{ "entity": "$.main.kit.entity.machine", "kind": "param" }]] }, "key$": "port", "fact": { "desc": { "cell": "An HTTP port of a sandbox given an HTTPS URL, public or private.", "code": "`An HTTP port of a sandbox given an HTTPS URL, public or private.`", "codecell": "`An HTTP port of a sandbox given an HTTPS URL, public or private.`", "flat": "An HTTP port of a sandbox given an HTTPS URL, public or private.", "inline": "An HTTP port of a sandbox given an HTTPS URL, public or private.", "label": "An HTTP port of a sandbox given an HTTPS URL, public or private.", "link": "An%20HTTP%20port%20of%20a%20sandbox%20given%20an%20HTTPS%20URL,%20public%20or%20private.", "raw": "An HTTP port of a sandbox given an HTTPS URL, public or private.", "text": "An HTTP port of a sandbox given an HTTPS URL, public or private.", "vendor": false } }, "name__orig": "port", "Name": "Port", "name_": "port", "name-": "port", "NAME": "PORT", "index$": 27 }, { "active": true, "entity": "port", "key$": "BasicPortFlow", "kind": "basic", "name": "BasicPortFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": { "ref": "port_ref01" }, "m": { "machine_id": "machine01" }, "o": "create", "s": [], "v": [], "index$": 0 }, { "a": true, "d": {}, "i": {}, "m": {}, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "port_ref01" } }], "index$": 1 }, { "a": true, "d": {}, "i": { "ref": "port_ref01", "suffix": "_rm0" }, "m": { "id": "port01", "machine_id": "machine01" }, "o": "remove", "s": [], "v": [], "index$": 2 }, { "a": true, "d": {}, "i": { "suffix": "_rt0" }, "m": {}, "o": "list", "s": [], "v": [{ "apply": "ItemNotExists", "def": { "ref": "port_ref01" } }], "index$": 3 }] }, 'Port', { "POST /v1/machines/{id}/ports": { "protocol": "http", "requestBody": { "content": { "application/json": { "schema": { "properties": { "access": { "description": "Omitted: the current access, or public for a new port. Changing it ends the old publication's connections. `private` is for `http` ports only.", "enum": ["public", "private"], "type": "string", "key$": "access" }, "name": { "description": "Omitted: the current name, or \"Port N\" for a new port.", "maxLength": 100, "type": "string", "key$": "name" }, "port": { "description": "Desktop port 5901 and Orca port 6768 (plus the configured Orca port) are reserved.", "maximum": 65535, "minimum": 1024, "type": "integer", "key$": "port" }, "protocol": { "description": "Omitted: the current protocol, or `http` for a new port. `tcp` publishes a raw TCP service behind TLS when the server enables it (403 otherwise; admins only while in preview); paid plans only, at most 5 per org by default (429). A port already published with the other protocol answers 409 until it is unpublished. A `tcp` port cannot be private (400).", "enum": ["http", "tcp"], "type": "string", "key$": "protocol" }, "rotateToken": { "description": "With a private port: a new token, returned in the response; connections that used the old one close. 400 for a public port.", "type": "boolean", "key$": "rotateToken" } }, "required": ["port"], "type": "object", "x-ref": "#/components/schemas/PublishPortRequest" } } }, "required": true }, "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }] }, "GET /v1/machines/{id}/ports": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }] }, "GET /v1/ports": { "protocol": "http", "parameters": [] }, "DELETE /v1/machines/{id}/ports/{port}": { "protocol": "http", "parameters": [{ "description": "Sandbox ID (`m_` + 26 lowercase base32 characters).", "in": "path", "name": "id", "required": true, "schema": { "pattern": "^m_[a-z2-7]{26}$", "type": "string" }, "x-ref": "#/components/parameters/MachineID", "index$": 0 }, { "in": "path", "name": "port", "required": true, "schema": { "type": "integer" }, "index$": 1 }] } }, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? { "port.create.0": "GET-only live run: needs POST /v1/machines/{id}/ports", "port.remove.2": "GET-only live run: needs DELETE /v1/machines/{id}/ports/{port}", "port.list.3": "GET-only live run: checks a removal this run does not make" } : {});
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        // CREATE
        const port_ref01_ent = client.Port();
        let port_ref01_data = setup.data.new.port['port_ref01'];
        port_ref01_data['machine_id'] = setup.idmap['machine01'];
        port_ref01_data = (await port_ref01_ent.create(port_ref01_data)).data();
        (0, node_assert_1.default)(null != port_ref01_data.id);
        // LIST
        const port_ref01_match = {};
        const port_ref01_list = (await port_ref01_ent.list(port_ref01_match)).map((e) => e.data());
        (0, node_assert_1.default)(!isempty(select(port_ref01_list, { id: port_ref01_data.id })));
        // REMOVE
        const port_ref01_match_rm0 = { id: port_ref01_data.id };
        port_ref01_match_rm0['machine_id'] = setup.idmap['machine_id'] ?? setup.idmap['machine01'];
        await port_ref01_ent.remove(port_ref01_match_rm0);
        // LIST
        const port_ref01_match_rt0 = {};
        const port_ref01_list_rt0 = (await port_ref01_ent.list(port_ref01_match_rt0)).map((e) => e.data());
        (0, node_assert_1.default)(isempty(select(port_ref01_list_rt0, { id: port_ref01_data.id })));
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/port/PortTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['port01', 'port02', 'port03', 'machine01', 'machine02', 'machine03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_PORT_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_PORT_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_PORT_ENTID'];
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
//# sourceMappingURL=PortEntity.test.js.map