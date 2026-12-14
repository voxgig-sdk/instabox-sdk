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
(0, node_test_1.describe)('TemplateEntity', async () => {
    // Per-test live pacing. Delay is read from sdk-test-control.json's
    // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
    (0, node_test_1.afterEach)((0, utility_1.liveDelay)('INSTABOX_TEST_LIVE'));
    (0, node_test_1.test)('instance', async () => {
        const testsdk = __1.InstaboxSDK.test();
        const ent = testsdk.Template();
        (0, node_assert_1.default)(null != ent);
    });
    class FailHook extends __1.BaseFeature {
        name = 'failhook';
        version = '0.0.1';
        active = true;
        unexpected = 0;
        init() { }
        PreSpec() { throw new Error('template hook failed'); }
        PreUnexpected() { this.unexpected++; }
    }
    (0, node_test_1.test)('stream-error', async () => {
        const offline = { net: { offline: true } };
        await node_assert_1.default.rejects(async () => {
            for await (const _item of __1.InstaboxSDK.test(offline).Template().stream('list')) { }
        }, /offline/);
        for await (const _item of __1.InstaboxSDK.test(offline).Template()
            .stream('list', undefined, { ctrl: { throw: false } })) { }
        if (null != __1.config.feature?.rbac) {
            const denied = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { rbac: { active: true, deny: true } } }));
            await node_assert_1.default.rejects(async () => {
                for await (const _item of denied.Template().stream('list')) { }
            }, (err) => 'rbac_denied' === err.code);
        }
    });
    (0, node_test_1.test)('stream-ctrl', async () => {
        const explain = {};
        const ctrl = { explain };
        for await (const _item of __1.InstaboxSDK.test().Template().stream('list', undefined, { ctrl })) { }
        node_assert_1.default.deepStrictEqual(Object.keys(ctrl), ['explain']);
        (0, node_assert_1.default)(explain === ctrl.explain && 0 < Object.keys(explain).length);
    });
    (0, node_test_1.test)('unexpected', async () => {
        const hook = new FailHook();
        const client = (0, index_1.extendedClient)({ feature: { test: { active: true } }, extend: [hook] });
        await node_assert_1.default.rejects(client.Template().list(), /hook failed/);
        (0, node_assert_1.default)(0 < hook.unexpected);
        const fired = hook.unexpected;
        node_assert_1.default.strictEqual(await client.Template().list(undefined, { throw: false }), undefined);
        (0, node_assert_1.default)(fired < hook.unexpected);
    });
    (0, node_test_1.test)('validate', async (t) => {
        if (null == __1.config.feature?.validate) {
            t.skip('feature not present in this SDK: validate');
            return;
        }
        const client = __1.InstaboxSDK.test(undefined, (0, index_1.atPath)({ feature: { validate: { active: true } } }));
        await node_assert_1.default.rejects(client.Template().list({ "org_id": 1 }), (err) => 'validate_failed' === err.code);
    });
    (0, node_test_1.test)('basic', async (t) => {
        const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE;
        for (const op of ['list']) {
            if (!live && (0, utility_1.maybeSkipControl)(t, 'entityOp', 'template.' + op, live))
                return;
        }
        const setup = basicSetup();
        if (setup.live) {
            return (0, live_entity_1.runLiveEntity)(setup, { "active": true, "alias": { "field": {} }, "fields": { "arch": { "a": true, "h": "Arch", "n": "arch", "r": true, "t": "`$STRING`", "key$": "arch", "index$": 0 }, "capabilities": { "a": true, "h": "Capabilities", "n": "capabilities", "r": false, "sh": "`identity-reset`: its sandboxes can be snapshotted.", "t": "`$ARRAY`", "key$": "capabilities", "index$": 1 }, "creatable": { "a": true, "h": "Creatable", "n": "creatable", "r": false, "sh": "Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`.", "t": "`$BOOLEAN`", "key$": "creatable", "index$": 2 }, "default": { "a": true, "h": "Default", "n": "default", "r": false, "sh": "This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser).", "t": "`$BOOLEAN`", "key$": "default", "index$": 3 }, "defaultSpec": { "a": true, "h": "Default Spec", "n": "defaultSpec", "r": true, "sh": "A sandbox's size.", "t": "`$OBJECT`", "key$": "defaultSpec", "index$": 4 }, "description": { "a": true, "h": "Description", "n": "description", "r": false, "t": "`$STRING`", "key$": "description", "index$": 5 }, "digest": { "a": true, "h": "Digest", "n": "digest", "r": true, "sh": "sha256:<rootfs sha>", "t": "`$STRING`", "key$": "digest", "index$": 6 }, "gpu": { "a": true, "h": "Gpu", "n": "gpu", "r": false, "sh": "A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template.", "t": "`$BOOLEAN`", "key$": "gpu", "index$": 7 }, "gpuMode": { "a": true, "h": "Gpu Mode", "n": "gpuMode", "r": false, "sh": "On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal).", "t": "`$STRING`", "key$": "gpuMode", "index$": 8 }, "gpuTypes": { "a": true, "h": "Gpu Types", "n": "gpuTypes", "r": false, "sh": "On a GPU template, the GPU types a create from it may ask for.", "t": "`$ARRAY`", "key$": "gpuTypes", "index$": 9 }, "hidden": { "a": true, "h": "Hidden", "n": "hidden", "r": false, "sh": "This template is no longer offered for new sandboxes: a create naming it is refused.", "t": "`$BOOLEAN`", "key$": "hidden", "index$": 10 }, "id": { "a": true, "h": "Id", "n": "id", "r": true, "t": "`$STRING`", "key$": "id", "index$": 11 }, "kernel": { "a": true, "h": "Kernel", "n": "kernel", "r": false, "sh": "The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it.", "t": "`$STRING`", "key$": "kernel", "index$": 12 }, "latest": { "a": true, "h": "Latest", "n": "latest", "r": false, "sh": "This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id.", "t": "`$BOOLEAN`", "key$": "latest", "index$": 13 }, "minimumLease": { "a": true, "h": "Minimum Lease", "n": "minimumLease", "r": false, "sh": "On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest).", "t": "`$ANY`", "key$": "minimumLease", "index$": 14 }, "os": { "a": true, "h": "Os", "n": "os", "r": false, "sh": "The template's guest OS.", "t": "`$STRING`", "key$": "os", "index$": 15 }, "ownSize": { "a": true, "h": "Own Size", "n": "ownSize", "r": false, "sh": "This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes.", "t": "`$BOOLEAN`", "key$": "ownSize", "index$": 16 }, "pool": { "a": true, "h": "Pool", "n": "pool", "r": false, "sh": "Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit.", "t": "`$STRING`", "key$": "pool", "index$": 17 }, "preboot": { "a": true, "h": "Preboot", "n": "preboot", "r": false, "sh": "New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`).", "t": "`$BOOLEAN`", "key$": "preboot", "index$": 18 }, "prebootSpecs": { "a": true, "h": "Preboot Specs", "n": "prebootSpecs", "r": false, "sh": "The sizes `preboot` applies to.", "t": "`$ARRAY`", "key$": "prebootSpecs", "index$": 19 }, "restricted": { "a": true, "h": "Restricted", "n": "restricted", "r": false, "sh": "An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template).", "t": "`$BOOLEAN`", "key$": "restricted", "index$": 20 }, "runtime": { "a": true, "h": "Runtime", "n": "runtime", "r": false, "sh": "Software baked into the template, e.g.", "t": "`$OBJECT`", "key$": "runtime", "index$": 21 }, "sizes": { "a": true, "h": "Sizes", "n": "sizes", "r": false, "sh": "A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s).", "t": "`$ARRAY`", "key$": "sizes", "index$": 22 }, "staged": { "a": true, "h": "Staged", "n": "staged", "r": false, "sh": "A new version on its way to the hosts: a create may name it with `templateVersion`.", "t": "`$BOOLEAN`", "key$": "staged", "index$": 23 }, "version": { "a": true, "h": "Version", "n": "version", "r": true, "t": "`$STRING`", "key$": "version", "index$": 24 } }, "id": { "field": "id", "name": "id" }, "name": "template", "op": { "list": { "input": "data", "name": "list", "points": [{ "a": true, "co": { "id": "GET /v1/templates", "source": "openapi3", "version": 2 }, "cr": "required", "g": { "query": [{ "a": true, "explode": true, "k": "query", "n": "org_id", "or": "orgId", "r": false, "style": "form", "t": "`$STRING`", "index$": 0 }] }, "k": "http", "m": "GET", "o": "/v1/templates", "q": {}, "r": {}, "rs": { "kind": "json", "media": "application/json" }, "s": [{ "lit": "v1" }, { "lit": "templates" }], "t": { "req": "`reqdata`", "res": "`body.templates`" }, "index$": 0 }], "key$": "list" } }, "relations": { "ancestors": [] }, "key$": "template", "fact": { "desc": { "cell": "A template a sandbox can be created from.", "code": "`A template a sandbox can be created from.`", "codecell": "`A template a sandbox can be created from.`", "flat": "A template a sandbox can be created from.", "inline": "A template a sandbox can be created from.", "label": "A template a sandbox can be created from.", "link": "A%20template%20a%20sandbox%20can%20be%20created%20from.", "raw": "A template a sandbox can be created from.", "text": "A template a sandbox can be created from.", "vendor": false } }, "name__orig": "template", "Name": "Template", "name_": "template", "name-": "template", "NAME": "TEMPLATE", "index$": 33 }, { "active": true, "entity": "template", "key$": "BasicTemplateFlow", "kind": "basic", "name": "BasicTemplateFlow", "param": {}, "step": [{ "a": true, "d": {}, "i": {}, "m": {}, "o": "list", "s": [], "v": [{ "apply": "ItemExists", "def": { "ref": "template_ref01" } }], "index$": 0 }] }, 'Template', { "GET /v1/templates": { "protocol": "http", "parameters": [{ "description": "The org whose sizes the list shows (one of yours; `404` otherwise). Default: the API key's org, else your personal org. A template with its own size there (`ownSize`) lists that size as `defaultSpec`.", "in": "query", "name": "orgId", "required": false, "schema": { "maxLength": 128, "type": "string" }, "index$": 0 }] } }, { strict: LIVE_STRICT, t });
        }
        const client = setup.client;
        const struct = setup.struct;
        const isempty = struct.isempty;
        const select = struct.select;
        let template_ref01_data = Object.values(setup.data.existing.template)[0];
        // LIST
        const template_ref01_ent = client.Template();
        const template_ref01_match = {};
        const template_ref01_list = (await template_ref01_ent.list(template_ref01_match)).map((e) => e.data());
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
    const entityDataFile = node_path_1.default.resolve(__dirname, '../../../../.sdk/test/entity/template/TemplateTestData.json');
    // TODO: file ready util needed?
    const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8');
    // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
    const entityData = JSON.parse(entityDataSource);
    options.entity = entityData.existing;
    let client = __1.InstaboxSDK.test(options, (0, index_1.atPath)(extra));
    const struct = client.utility().struct;
    const merge = struct.merge;
    const transform = struct.transform;
    let idmap = transform(['template01', 'template02', 'template03'], {
        '`$PACK`': ['', {
                '`$KEY`': '`$COPY`',
                '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
            }]
    });
    const env = (0, utility_1.envOverride)({
        'INSTABOX_TEST_TEMPLATE_ENTID': idmap,
        'INSTABOX_TEST_LIVE': 'FALSE',
        'INSTABOX_TEST_EXPLAIN': 'FALSE',
        'INSTABOX_APIKEY': '',
    });
    idmap = env['INSTABOX_TEST_TEMPLATE_ENTID'];
    const live = 'TRUE' === env.INSTABOX_TEST_LIVE;
    const transport = (0, live_runner_1.createLiveTransport)();
    if (live) {
        const rawIds = process.env['INSTABOX_TEST_TEMPLATE_ENTID'];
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
//# sourceMappingURL=TemplateEntity.test.js.map