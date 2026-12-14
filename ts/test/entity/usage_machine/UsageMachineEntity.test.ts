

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


describe('UsageMachineEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.UsageMachine()
    assert(null != ent)
  })


  class FailHook extends BaseFeature {
    name = 'failhook'
    version = '0.0.1'
    active = true
    unexpected = 0
    init() { }
    PreSpec() { throw new Error('usage_machine hook failed') }
    PreUnexpected() { this.unexpected++ }
  }

  test('stream-error', async () => {
    const offline = { net: { offline: true } }
    await assert.rejects(async () => {
      for await (const _item of InstaboxSDK.test(offline).UsageMachine().stream('list')) { }
    }, /offline/)

    for await (const _item of InstaboxSDK.test(offline).UsageMachine()
      .stream('list', undefined, { ctrl: { throw: false } })) { }

    if (null != (config as any).feature?.rbac) {
      const denied = InstaboxSDK.test(undefined, atPath({ feature: { rbac: { active: true, deny: true } } }))
      await assert.rejects(async () => {
        for await (const _item of denied.UsageMachine().stream('list')) { }
      }, (err: any) => 'rbac_denied' === err.code)
    }
  })

  test('stream-ctrl', async () => {
    const explain: any = {}
    const ctrl: any = { explain }
    for await (const _item of InstaboxSDK.test().UsageMachine().stream('list', undefined, { ctrl })) { }
    assert.deepStrictEqual(Object.keys(ctrl), ['explain'])
    assert(explain === ctrl.explain && 0 < Object.keys(explain).length)
  })

  test('unexpected', async () => {
    const hook = new FailHook()
    const client = extendedClient({ feature: { test: { active: true } }, extend: [hook] })
    await assert.rejects(client.UsageMachine().list(), /hook failed/)
    assert(0 < hook.unexpected)

    const fired = hook.unexpected
    assert.strictEqual(await client.UsageMachine().list(undefined, { throw: false }), undefined)
    assert(fired < hook.unexpected)
  })

  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.UsageMachine().list({"from":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['list']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'usage_machine.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"computeUSD":{"a":true,"h":"Compute Usd","n":"computeUSD","r":true,"sh":"vCPU and memory at list prices, before the plan's allowance; 0 for a free sandbox.","t":"`$NUMBER`","key$":"computeUSD","index$":0},"deletedAt":{"a":true,"fo":"date-time","h":"Deleted At","n":"deletedAt","r":false,"sh":"When the sandbox was deleted; absent for a live one.","t":"`$STRING`","key$":"deletedAt","index$":1},"diskGiBSeconds":{"a":true,"fo":"int64","h":"Disk Gi B Seconds","n":"diskGiBSeconds","r":true,"sh":"Disk (`/data`) size times the seconds the sandbox existed at that size in the window.","t":"`$INTEGER`","key$":"diskGiBSeconds","index$":2},"diskUSD":{"a":true,"h":"Disk Usd","n":"diskUSD","r":true,"sh":"That disk at the list price per GiB-hour, before the plan's included disk; 0 for a free sandbox and on the free plan.","t":"`$NUMBER`","key$":"diskUSD","index$":3},"egressBytes":{"a":true,"fo":"int64","h":"Egress Bytes","n":"egressBytes","r":true,"sh":"Bytes the sandbox sent to the public internet, by whole hour: every hour from the one `from` falls in up to `to`.","t":"`$INTEGER`","key$":"egressBytes","index$":4},"egressUSD":{"a":true,"h":"Egress Usd","n":"egressUSD","r":true,"sh":"Those bytes at the list price per GiB, before the plan's free egress; 0 for a free sandbox.","t":"`$NUMBER`","key$":"egressUSD","index$":5},"free":{"a":true,"h":"Free","n":"free","r":true,"sh":"A free sandbox; its compute, disk and egress are not billed.","t":"`$BOOLEAN`","key$":"free","index$":6},"gpuSeconds":{"a":true,"fo":"int64","h":"Gpu Seconds","n":"gpuSeconds","r":false,"sh":"GPUs times running seconds in the window; absent without GPUs.","t":"`$INTEGER`","key$":"gpuSeconds","index$":7},"gpuType":{"a":true,"h":"Gpu Type","n":"gpuType","r":false,"sh":"Their GPU type; absent without one.","t":"`$STRING`","key$":"gpuType","index$":8},"gpuUSD":{"a":true,"h":"Gpu Usd","n":"gpuUSD","r":false,"sh":"Its GPU time at the type's price per GPU-hour; absent without GPUs.","t":"`$NUMBER`","key$":"gpuUSD","index$":9},"gpus":{"a":true,"h":"Gpus","n":"gpus","r":false,"sh":"The sandbox's GPUs; absent without one.","t":"`$INTEGER`","key$":"gpus","index$":10},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":11},"memGiBSeconds":{"a":true,"h":"Mem Gi B Seconds","n":"memGiBSeconds","r":true,"sh":"Memory GiB times running seconds.","t":"`$NUMBER`","key$":"memGiBSeconds","index$":12},"metadata":{"a":true,"h":"Metadata","n":"metadata","r":true,"sh":"The sandbox's metadata; `{}` without any.","t":"`$OBJECT`","key$":"metadata","index$":13},"name":{"a":true,"h":"Name","n":"name","r":true,"sh":"The sandbox's name; null for a sandbox since moved to another workspace.","t":["`$ONE`",["`$STRING`","`$NULL`"]],"key$":"name","index$":14},"runningSeconds":{"a":true,"fo":"int64","h":"Running Seconds","n":"runningSeconds","r":true,"sh":"Seconds the sandbox was running in the window.","t":"`$INTEGER`","key$":"runningSeconds","index$":15},"vcpuSeconds":{"a":true,"fo":"int64","h":"Vcpu Seconds","n":"vcpuSeconds","r":true,"sh":"vCPUs times running seconds.","t":"`$INTEGER`","key$":"vcpuSeconds","index$":16}},"id":{"field":"id","name":"id"},"name":"usage_machine","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/usage/machines","source":"openapi3","version":2},"cr":"required","g":{"query":[{"a":true,"explode":true,"k":"query","n":"from","or":"from","r":false,"style":"form","t":"`$STRING`","index$":0},{"a":true,"ex":20,"explode":true,"k":"query","n":"limit","or":"limit","r":false,"style":"form","t":"`$INTEGER`","index$":1},{"a":true,"explode":true,"k":"query","n":"metadata","or":"metadata","r":false,"style":"form","t":"`$ARRAY`","index$":2},{"a":true,"ex":0,"explode":true,"k":"query","n":"offset","or":"offset","r":false,"style":"form","t":"`$INTEGER`","index$":3},{"a":true,"ex":"desc","explode":true,"k":"query","n":"order","or":"order","r":false,"style":"form","t":"`$STRING`","index$":4},{"a":true,"explode":true,"k":"query","n":"org","or":"org","r":false,"style":"form","t":"`$STRING`","index$":5},{"a":true,"explode":true,"k":"query","n":"q","or":"q","r":false,"style":"form","t":"`$STRING`","index$":6},{"a":true,"ex":"computeUSD","explode":true,"k":"query","n":"sort","or":"sort","r":false,"style":"form","t":"`$STRING`","index$":7},{"a":true,"explode":true,"k":"query","n":"to","or":"to","r":false,"style":"form","t":"`$STRING`","index$":8}]},"k":"http","m":"GET","o":"/v1/usage/machines","q":{},"r":{},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"usage"},{"lit":"machines"}],"t":{"page":{"total":"`body.total`"},"req":"`reqdata`","res":"`body.machines`"},"index$":0}],"key$":"list"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.usage","kind":"segment"}]]},"key$":"usage_machine","fact":{"desc":{"cell":"One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.","code":"`One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.`","codecell":"`One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.`","flat":"One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.","inline":"One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.","label":"One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.","link":"One%20sandbox's%20compute,%20disk%20and%20egress%20use%20and%20list%20price%20over%20a%20time%20window,%20deleted%20sandboxes%20included.","raw":"One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.","text":"One sandbox's compute, disk and egress use and list price over a time window, deleted sandboxes included.","vendor":false}},"name__orig":"usage_machine","Name":"UsageMachine","name_":"usage_machine","name-":"usage-machine","NAME":"USAGE_MACHINE","index$":36}, {"active":true,"entity":"usage_machine","key$":"BasicUsageMachineFlow","kind":"basic","name":"BasicUsageMachineFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"usage_machine_ref01"}}],"index$":0}]}, 'UsageMachine', {"GET /v1/usage/machines":{"protocol":"http","parameters":[{"description":"As in `GET /v1/usage`.","in":"query","name":"org","required":false,"schema":{"type":"string"},"index$":0},{"description":"Only the sandboxes whose ID or name contains this, ignoring case. `total` counts the matches.","in":"query","name":"q","required":false,"schema":{"type":"string"},"index$":1},{"description":"`key:value` (split at the first `:`); only sandboxes whose metadata has the key with exactly that value. Repeatable; all terms must match (AND). `total` counts the matches.","explode":true,"in":"query","name":"metadata","required":false,"schema":{"items":{"type":"string"},"type":"array"},"style":"form","index$":2},{"description":"Start of the window (RFC 3339). Default the start of this month (UTC).","in":"query","name":"from","required":false,"schema":{"format":"date-time","type":"string"},"index$":3},{"description":"End of the window (RFC 3339), after `from`. Default now.","in":"query","name":"to","required":false,"schema":{"format":"date-time","type":"string"},"index$":4},{"in":"query","name":"sort","required":false,"schema":{"default":"computeUSD","enum":["computeUSD","vcpuSeconds","memGiBSeconds"],"type":"string"},"index$":5},{"in":"query","name":"order","required":false,"schema":{"default":"desc","enum":["asc","desc"],"type":"string"},"index$":6},{"in":"query","name":"limit","required":false,"schema":{"default":20,"maximum":100,"minimum":1,"type":"integer"},"index$":7},{"in":"query","name":"offset","required":false,"schema":{"default":0,"minimum":0,"type":"integer"},"index$":8}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let usage_machine_ref01_data = Object.values(setup.data.existing.usage_machine)[0] as any

    // LIST
    const usage_machine_ref01_ent = client.UsageMachine()
    const usage_machine_ref01_match: any = {}

    const usage_machine_ref01_list = (await usage_machine_ref01_ent.list(usage_machine_ref01_match)).map((e: any) => e.data())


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
      '../../../../.sdk/test/entity/usage_machine/UsageMachineTestData.json')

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
    ['usage_machine01','usage_machine02','usage_machine03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_USAGE_MACHINE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_USAGE_MACHINE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_USAGE_MACHINE_ENTID']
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
  
