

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


describe('GpuQueueEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.GpuQueue()
    assert(null != ent)
  })


  class FailHook extends BaseFeature {
    name = 'failhook'
    version = '0.0.1'
    active = true
    unexpected = 0
    init() { }
    PreSpec() { throw new Error('gpu_queue hook failed') }
    PreUnexpected() { this.unexpected++ }
  }

  test('stream-error', async () => {
    const offline = { net: { offline: true } }
    await assert.rejects(async () => {
      for await (const _item of InstaboxSDK.test(offline).GpuQueue().stream('list')) { }
    }, /offline/)

    for await (const _item of InstaboxSDK.test(offline).GpuQueue()
      .stream('list', undefined, { ctrl: { throw: false } })) { }

    if (null != (config as any).feature?.rbac) {
      const denied = InstaboxSDK.test(undefined, atPath({ feature: { rbac: { active: true, deny: true } } }))
      await assert.rejects(async () => {
        for await (const _item of denied.GpuQueue().stream('list')) { }
      }, (err: any) => 'rbac_denied' === err.code)
    }
  })

  test('stream-ctrl', async () => {
    const explain: any = {}
    const ctrl: any = { explain }
    for await (const _item of InstaboxSDK.test().GpuQueue().stream('list', undefined, { ctrl })) { }
    assert.deepStrictEqual(Object.keys(ctrl), ['explain'])
    assert(explain === ctrl.explain && 0 < Object.keys(explain).length)
  })

  test('unexpected', async () => {
    const hook = new FailHook()
    const client = extendedClient({ feature: { test: { active: true } }, extend: [hook] })
    await assert.rejects(client.GpuQueue().list(), /hook failed/)
    assert(0 < hook.unexpected)

    const fired = hook.unexpected
    assert.strictEqual(await client.GpuQueue().list(undefined, { throw: false }), undefined)
    assert(fired < hook.unexpected)
  })

  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.GpuQueue().list({"cursor":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['list']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'gpu_queue.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"cancelling":{"a":true,"h":"Cancelling","n":"cancelling","r":false,"sh":"As in `MachineQueue`.","t":"`$BOOLEAN`","key$":"cancelling","index$":0},"enqueuedAt":{"a":true,"fo":"date-time","h":"Enqueued At","n":"enqueuedAt","r":true,"t":"`$STRING`","key$":"enqueuedAt","index$":1},"expiresAt":{"a":true,"fo":"date-time","h":"Expires At","n":"expiresAt","r":true,"t":"`$STRING`","key$":"expiresAt","index$":2},"gpuType":{"a":true,"h":"Gpu Type","n":"gpuType","r":true,"t":"`$STRING`","key$":"gpuType","index$":3},"gpus":{"a":true,"h":"Gpus","n":"gpus","r":true,"t":"`$INTEGER`","key$":"gpus","index$":4},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":5},"kind":{"a":true,"h":"Kind","n":"kind","r":true,"sh":"As in `MachineQueue`.","t":"`$STRING`","key$":"kind","index$":6},"machineId":{"a":true,"h":"Machine Id","n":"machineId","r":true,"t":"`$STRING`","key$":"machineId","index$":7},"machineName":{"a":true,"h":"Machine Name","n":"machineName","r":false,"sh":"The sandbox's name; absent once it is deleted.","t":"`$STRING`","key$":"machineName","index$":8},"orgId":{"a":true,"h":"Org Id","n":"orgId","r":true,"t":"`$STRING`","key$":"orgId","index$":9},"position":{"a":true,"h":"Position","n":"position","r":false,"sh":"As in `MachineQueue`; absent unless queued.","t":"`$INTEGER`","key$":"position","index$":10},"reason":{"a":true,"h":"Reason","n":"reason","r":false,"sh":"Why an ended entry ended: `queue_expired`; `user` (a cancel or a stop) or `machine_deleted` for a cancel; for `failed`, the refusal's error code.","t":"`$STRING`","key$":"reason","index$":11},"resolvedAt":{"a":true,"fo":"date-time","h":"Resolved At","n":"resolvedAt","r":false,"sh":"When the entry ended; absent while live.","t":"`$STRING`","key$":"resolvedAt","index$":12},"state":{"a":true,"h":"State","n":"state","r":true,"sh":"`queued` and `dispatched` are live; `placed` (the sandbox ran), `expired`, `cancelled` and `failed` are ends.","t":"`$STRING`","key$":"state","index$":13}},"id":{"field":"id","name":"id"},"name":"gpu_queue","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/gpu-queue","source":"openapi3","version":2},"cr":"required","g":{"query":[{"a":true,"explode":true,"k":"query","n":"cursor","or":"cursor","r":false,"style":"form","t":"`$STRING`","index$":0},{"a":true,"explode":true,"k":"query","n":"limit","or":"limit","r":false,"style":"form","t":"`$INTEGER`","index$":1},{"a":true,"explode":true,"k":"query","n":"org_id","or":"orgId","r":false,"style":"form","t":"`$STRING`","index$":2},{"a":true,"explode":true,"k":"query","n":"state","or":"state","r":false,"style":"form","t":"`$STRING`","index$":3}]},"k":"http","m":"GET","o":"/v1/gpu-queue","q":{},"r":{},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"gpu-queue"}],"t":{"page":{"cursor":"`body.nextCursor`"},"req":"`reqdata`","res":"`body.entries`"},"index$":0}],"key$":"list"},"remove":{"input":"data","name":"remove","points":[{"a":true,"co":{"id":"DELETE /v1/gpu-queue/{id}","source":"openapi3","version":2},"cr":"required","g":{"header":[{"a":true,"explode":false,"k":"header","n":"idempotency_key","or":"Idempotency-Key","r":true,"style":"simple","t":"`$STRING`","index$":0}],"params":[{"a":true,"k":"param","n":"id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"DELETE","o":"/v1/gpu-queue/{id}","q":{"exist":["id","idempotency_key"]},"r":{},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"gpu-queue"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"remove"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.machine","kind":"field","via":"machineId"}],[{"entity":"$.main.kit.entity.org","kind":"field","via":"orgId"}]]},"key$":"gpu_queue","fact":{"desc":{"cell":"A request waiting in the queue for a GPU sandbox; remove cancels it.","code":"`A request waiting in the queue for a GPU sandbox; remove cancels it.`","codecell":"`A request waiting in the queue for a GPU sandbox; remove cancels it.`","flat":"A request waiting in the queue for a GPU sandbox; remove cancels it.","inline":"A request waiting in the queue for a GPU sandbox; remove cancels it.","label":"A request waiting in the queue for a GPU sandbox; remove cancels it.","link":"A%20request%20waiting%20in%20the%20queue%20for%20a%20GPU%20sandbox;%20remove%20cancels%20it.","raw":"A request waiting in the queue for a GPU sandbox; remove cancels it.","text":"A request waiting in the queue for a GPU sandbox; remove cancels it.","vendor":false}},"name__orig":"gpu_queue","Name":"GpuQueue","name_":"gpu_queue","name-":"gpu-queue","NAME":"GPU_QUEUE","index$":11}, {"active":true,"entity":"gpu_queue","key$":"BasicGpuQueueFlow","kind":"basic","name":"BasicGpuQueueFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"gpu_queue_ref01"}}],"index$":0}]}, 'GpuQueue', {"GET /v1/gpu-queue":{"protocol":"http","parameters":[{"description":"The org whose entries to list.","in":"query","name":"orgId","required":false,"schema":{"type":"string"},"index$":0},{"description":"Only the entries in this state.","in":"query","name":"state","required":false,"schema":{"enum":["queued","dispatched","placed","expired","cancelled","failed"],"type":"string"},"index$":1},{"description":"Page size (1-200, default 50).","in":"query","name":"limit","required":false,"schema":{"maximum":200,"minimum":1,"type":"integer"},"index$":2},{"description":"Opaque `nextCursor` from a previous page.","in":"query","name":"cursor","required":false,"schema":{"type":"string"},"index$":3}]},"DELETE /v1/gpu-queue/{id}":{"protocol":"http","parameters":[{"description":"The entry's ID (`gq_...`).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0},{"description":"Client-generated key, 1-200 printable ASCII characters, scoped to the\nuser. Same key and same method+path+body returns the original response;\nsame key with a different request returns `409 idempotency_conflict`.\nRecords are kept for 7 days.\n","in":"header","name":"Idempotency-Key","required":true,"schema":{"maxLength":200,"minLength":1,"pattern":"^[\\x21-\\x7e]+$","type":"string"},"x-ref":"#/components/parameters/IdempotencyKey","index$":1}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let gpu_queue_ref01_data = Object.values(setup.data.existing.gpu_queue)[0] as any

    // LIST
    const gpu_queue_ref01_ent = client.GpuQueue()
    const gpu_queue_ref01_match: any = {}

    const gpu_queue_ref01_list = (await gpu_queue_ref01_ent.list(gpu_queue_ref01_match)).map((e: any) => e.data())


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
      '../../../../.sdk/test/entity/gpu_queue/GpuQueueTestData.json')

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
    ['gpu_queue01','gpu_queue02','gpu_queue03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_GPU_QUEUE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_GPU_QUEUE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_GPU_QUEUE_ENTID']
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
  
