

import Path from 'node:path'
import * as Fs from 'node:fs'
import { createHash } from 'node:crypto'

import { test, describe, afterEach } from 'node:test'
import assert from 'node:assert'
import { createLiveTransport } from '../../live-runner'
import { runLiveEntity } from '../../live-entity'


import { InstaboxSDK, BaseFeature, config, stdutil } from '../../..'

import {
  envOverride,
  fileContent,
  liveClientOptions,
  liveDelay,
  loadEnvLocal,
  makeCtrl,
  makeMatch,
  makeReqdata,
  makeStepData,
  makeValid,
  maybeSkipControl,
} from '../../utility'
import { atPath, extendedClient } from '../../utility/index'


loadEnvLocal(__dirname + '/../../../../.env.local')


describe('TemplateEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.Template()
    assert(null != ent)
  })


  class FailHook extends BaseFeature {
    name = 'failhook'
    version = '0.0.1'
    active = true
    unexpected = 0
    init() { }
    PreSpec() { throw new Error('template hook failed') }
    PreUnexpected() { this.unexpected++ }
  }

  test('stream-error', async () => {
    const offline = { net: { offline: true } }
    await assert.rejects(async () => {
      for await (const _item of InstaboxSDK.test(offline).Template().stream('list')) { }
    }, /offline/)

    for await (const _item of InstaboxSDK.test(offline).Template()
      .stream('list', undefined, { ctrl: { throw: false } })) { }

    if (null != (config as any).feature?.rbac) {
      const denied = InstaboxSDK.test(undefined, atPath({ feature: { rbac: { active: true, deny: true } } }))
      await assert.rejects(async () => {
        for await (const _item of denied.Template().stream('list')) { }
      }, (err: any) => 'rbac_denied' === err.code)
    }
  })

  test('stream-ctrl', async () => {
    const explain: any = {}
    const ctrl: any = { explain }
    for await (const _item of InstaboxSDK.test().Template().stream('list', undefined, { ctrl })) { }
    assert.deepStrictEqual(Object.keys(ctrl), ['explain'])
    assert(explain === ctrl.explain && 0 < Object.keys(explain).length)
  })

  test('unexpected', async () => {
    const hook = new FailHook()
    const client = extendedClient({ feature: { test: { active: true } }, extend: [hook] })
    await assert.rejects(client.Template().list(), /hook failed/)
    assert(0 < hook.unexpected)

    const fired = hook.unexpected
    assert.strictEqual(await client.Template().list(undefined, { throw: false }), undefined)
    assert(fired < hook.unexpected)
  })

  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.Template().list({"org_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['list']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'template.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"arch":{"a":true,"h":"Arch","n":"arch","r":true,"t":"`$STRING`","key$":"arch","index$":0},"capabilities":{"a":true,"h":"Capabilities","n":"capabilities","r":false,"sh":"`identity-reset`: its sandboxes can be snapshotted.","t":"`$ARRAY`","key$":"capabilities","index$":1},"creatable":{"a":true,"h":"Creatable","n":"creatable","r":false,"sh":"Whether a create may name this template (`POST /v1/machines` `templateId`): false for a `hidden` one, which is refused with `400`.","t":"`$BOOLEAN`","key$":"creatable","index$":2},"default":{"a":true,"h":"Default","n":"default","r":false,"sh":"This is the version a create naming neither `templateId` nor `snapshotId` gets (the `latest` agent-browser).","t":"`$BOOLEAN`","key$":"default","index$":3},"defaultSpec":{"a":true,"h":"Default Spec","n":"defaultSpec","r":true,"sh":"A sandbox's size.","t":"`$OBJECT`","key$":"defaultSpec","index$":4},"description":{"a":true,"h":"Description","n":"description","r":false,"t":"`$STRING`","key$":"description","index$":5},"digest":{"a":true,"h":"Digest","n":"digest","r":true,"sh":"sha256:<rootfs sha>","t":"`$STRING`","key$":"digest","index$":6},"gpu":{"a":true,"h":"Gpu","n":"gpu","r":false,"sh":"A GPU template: a create from it needs `gpu` (CreateMachineRequest), and a create with `gpu` takes only a GPU template.","t":"`$BOOLEAN`","key$":"gpu","index$":7},"gpuMode":{"a":true,"h":"Gpu Mode","n":"gpuMode","r":false,"sh":"On a GPU template, how its sandboxes run: `vm` (gVisor on a cloud GPU VM) or `metal` (a VM with whole GPUs on bare metal).","t":"`$STRING`","key$":"gpuMode","index$":8},"gpuTypes":{"a":true,"h":"Gpu Types","n":"gpuTypes","r":false,"sh":"On a GPU template, the GPU types a create from it may ask for.","t":"`$ARRAY`","key$":"gpuTypes","index$":9},"hidden":{"a":true,"h":"Hidden","n":"hidden","r":false,"sh":"This template is no longer offered for new sandboxes: a create naming it is refused.","t":"`$BOOLEAN`","key$":"hidden","index$":10},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":11},"kernel":{"a":true,"h":"Kernel","n":"kernel","r":false,"sh":"The guest kernel this version runs, `sha256:<hex>`: every sandbox created from it is pinned to that kernel for its whole life (cold boots, snapshots, restores and moves never use another) and is placed only on hosts that have it.","t":"`$STRING`","key$":"kernel","index$":12},"latest":{"a":true,"h":"Latest","n":"latest","r":false,"sh":"This is the version a create naming this `templateId` without a `templateVersion` gets: set on one creatable version per id.","t":"`$BOOLEAN`","key$":"latest","index$":13},"minimumLease":{"a":true,"h":"Minimum Lease","n":"minimumLease","r":false,"sh":"On a macOS template: a sandbox from it leases a whole Mac to its org for at least `hours`, and a create needs `acceptMinimumLease` (CreateMachineRequest).","t":"`$ANY`","key$":"minimumLease","index$":14},"os":{"a":true,"h":"Os","n":"os","r":false,"sh":"The template's guest OS.","t":"`$STRING`","key$":"os","index$":15},"ownSize":{"a":true,"h":"Own Size","n":"ownSize","r":false,"sh":"This template has its own size: `defaultSpec` is the only size a sandbox created from it gets in the org listed for (`orgId`), whatever the plan's sizes.","t":"`$BOOLEAN`","key$":"ownSize","index$":16},"pool":{"a":true,"h":"Pool","n":"pool","r":false,"sh":"Where every sandbox of this version runs (`mac` for macOS); its `defaultSpec` and `sizes` are then the sizes such a sandbox gets, whatever the plan's sizes and vCPU limit.","t":"`$STRING`","key$":"pool","index$":17},"preboot":{"a":true,"h":"Preboot","n":"preboot","r":false,"sh":"New sandboxes of this template version start faster: they come from an already booted copy, one per `prebootSpecs` entry (absent: its `defaultSpec`).","t":"`$BOOLEAN`","key$":"preboot","index$":18},"prebootSpecs":{"a":true,"h":"Preboot Specs","n":"prebootSpecs","r":false,"sh":"The sizes `preboot` applies to.","t":"`$ARRAY`","key$":"prebootSpecs","index$":19},"restricted":{"a":true,"h":"Restricted","n":"restricted","r":false,"sh":"An internal test: only the accounts the operator listed, and admins, see it in this list or can create from it (a create by anyone else answers as for an unknown template).","t":"`$BOOLEAN`","key$":"restricted","index$":20},"runtime":{"a":true,"h":"Runtime","n":"runtime","r":false,"sh":"Software baked into the template, e.g.","t":"`$OBJECT`","key$":"runtime","index$":21},"sizes":{"a":true,"h":"Sizes","n":"sizes","r":false,"sh":"A pool template's sizes besides `defaultSpec` (`vcpus` and `memMiB`; the disks are `defaultSpec`'s).","t":"`$ARRAY`","key$":"sizes","index$":22},"staged":{"a":true,"h":"Staged","n":"staged","r":false,"sh":"A new version on its way to the hosts: a create may name it with `templateVersion`.","t":"`$BOOLEAN`","key$":"staged","index$":23},"version":{"a":true,"h":"Version","n":"version","r":true,"t":"`$STRING`","key$":"version","index$":24}},"id":{"field":"id","name":"id"},"name":"template","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/templates","source":"openapi3","version":2},"cr":"required","g":{"query":[{"a":true,"explode":true,"k":"query","n":"org_id","or":"orgId","r":false,"style":"form","t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/templates","q":{},"r":{},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"templates"}],"t":{"req":"`reqdata`","res":"`body.templates`"},"index$":0}],"key$":"list"}},"relations":{"ancestors":[]},"key$":"template","fact":{"desc":{"cell":"A template a sandbox can be created from.","code":"`A template a sandbox can be created from.`","codecell":"`A template a sandbox can be created from.`","flat":"A template a sandbox can be created from.","inline":"A template a sandbox can be created from.","label":"A template a sandbox can be created from.","link":"A%20template%20a%20sandbox%20can%20be%20created%20from.","raw":"A template a sandbox can be created from.","text":"A template a sandbox can be created from.","vendor":false}},"name__orig":"template","Name":"Template","name_":"template","name-":"template","NAME":"TEMPLATE","index$":33}, {"active":true,"entity":"template","key$":"BasicTemplateFlow","kind":"basic","name":"BasicTemplateFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"template_ref01"}}],"index$":0}]}, 'Template', {"GET /v1/templates":{"protocol":"http","parameters":[{"description":"The org whose sizes the list shows (one of yours; `404` otherwise). Default: the API key's org, else your personal org. A template with its own size there (`ownSize`) lists that size as `defaultSpec`.","in":"query","name":"orgId","required":false,"schema":{"maxLength":128,"type":"string"},"index$":0}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let template_ref01_data = Object.values(setup.data.existing.template)[0] as any

    // LIST
    const template_ref01_ent = client.Template()
    const template_ref01_match: any = {}

    const template_ref01_list = (await template_ref01_ent.list(template_ref01_match)).map((e: any) => e.data())


  })

  // <[SLOT:file]>
})



// main.kit.test.live.strict is true (the default is true): a live
// request that fails, or a live test missing an input it needs,
// fails the test.
// An account with no record for a test to read skips it either way.
const LIVE_STRICT = true

function basicSetup(extra?: any) {
  // TODO: fix test def options
  const options: any = {} // null

  // TODO: needs test utility to resolve path
  const entityDataFile =
    Path.resolve(__dirname, 
      '../../../../.sdk/test/entity/template/TemplateTestData.json')

  // TODO: file ready util needed?
  const entityDataSource = Fs.readFileSync(entityDataFile).toString('utf8')

  // TODO: need a xlang JSON parse utility in voxgig/struct with better error msgs
  const entityData = JSON.parse(entityDataSource)

  options.entity = entityData.existing

  let client = InstaboxSDK.test(options, atPath(extra))
  const struct = client.utility().struct
  const merge = struct.merge
  const transform = struct.transform

  let idmap = transform(
    ['template01','template02','template03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_TEMPLATE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_TEMPLATE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_TEMPLATE_ENTID']
    idmap = rawIds && rawIds.trim() ? JSON.parse(rawIds) : {}
    if (!idmap || Array.isArray(idmap) || typeof idmap !== 'object') {
      throw new Error('Live ENTID must be a JSON object')
    }
    client = new InstaboxSDK(atPath(merge([
      // FIRST, so the generated fields below win: sdk-test-control.json's
      // test.client.options adds to the live client, it does not redirect it.
      liveClientOptions(),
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
    ])))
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
  }

  return setup
}
  
