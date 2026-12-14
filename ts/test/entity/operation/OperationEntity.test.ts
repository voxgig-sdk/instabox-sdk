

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


describe('OperationEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.Operation()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.Operation().load({"id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['load']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'operation.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"createdAt":{"a":true,"fo":"date-time","h":"Created At","n":"createdAt","r":true,"t":"`$STRING`","key$":"createdAt","index$":0},"error":{"a":true,"h":"Error","n":"error","r":true,"t":"`$ANY`","key$":"error","index$":1},"forkInherited":{"a":true,"h":"Fork Inherited","n":"forkInherited","r":false,"sh":"On the answer to `POST /v1/machines/{id}/fork`: the control host that took it keeps the source's delete deadline, idle auto-suspend, max run and metadata, and takes `autoSuspendAfterSeconds` and `maxRunMinutes`.","t":"`$BOOLEAN`","key$":"forkInherited","index$":2},"forkMade":{"a":true,"h":"Fork Made","n":"forkMade","r":false,"sh":"On the create of a fork that asked for `elsewhere`, once it succeeded: how it was made.","t":"`$STRING`","key$":"forkMade","index$":3},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":4},"machine":{"a":true,"h":"Machine","n":"machine","r":false,"sh":"The sandbox as it is when `GET /v1/operations/{id}` is read.","t":"`$ANY`","key$":"machine","index$":5},"machineId":{"a":true,"h":"Machine Id","n":"machineId","r":true,"t":"`$STRING`","key$":"machineId","index$":6},"phase":{"a":true,"h":"Phase","n":"phase","r":false,"sh":"Free text progress, e.g.","t":"`$STRING`","key$":"phase","index$":7},"scheduledAt":{"a":true,"fo":"date-time","h":"Scheduled At","n":"scheduledAt","r":false,"sh":"The stop or delete of a macOS sandbox inside its Mac lease's minimum is not done now but at this time (the sandbox's `archiveAt` or `deleteAt`); the operation is `succeeded`.","t":"`$STRING`","key$":"scheduledAt","index$":8},"state":{"a":true,"h":"State","n":"state","r":true,"sh":"`succeeded` and `failed` are terminal.","t":"`$STRING`","key$":"state","index$":9},"trigger":{"a":true,"h":"Trigger","n":"trigger","r":false,"sh":"Set when instabox started the operation itself: `idle` (paused when idle), `max_run` (maximum continuous runtime), `memory_pressure` (paused, its processes kept, because the host it ran on was running out of memory; the next use wakes it,…","t":"`$STRING`","key$":"trigger","index$":10},"twin":{"a":true,"h":"Twin","n":"twin","r":false,"sh":"On the answer to a half-size macOS create that opened a Mac: the second sandbox the create made on it (a Mac runs two sandboxes of half its size).","t":"`$ANY`","key$":"twin","index$":11},"type":{"a":true,"h":"Type","n":"type","r":true,"t":"`$STRING`","key$":"type","index$":12},"updatedAt":{"a":true,"fo":"date-time","h":"Updated At","n":"updatedAt","r":true,"t":"`$STRING`","key$":"updatedAt","index$":13}},"id":{"field":"id","name":"id"},"name":"operation","op":{"load":{"input":"data","name":"load","points":[{"a":true,"co":{"id":"GET /v1/operations/{id}","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"id","r":true,"t":"`$STRING`","index$":0}],"query":[{"a":true,"ex":"25s","explode":true,"k":"query","n":"wait","or":"wait","r":false,"style":"form","t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/operations/{id}","q":{"exist":["id"]},"r":{},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"operations"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"load"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.machine","kind":"field","via":"machineId"}]]},"key$":"operation","fact":{"desc":{"cell":"The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.","code":"`The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.`","codecell":"`The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.`","flat":"The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.","inline":"The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.","label":"The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.","link":"The%20progress%20of%20a%20sandbox%20change.%20Load%20it%20with%20wait%20to%20wait%20up%20to%2030%20seconds%20for%20it%20to%20change.","raw":"The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.","text":"The progress of a sandbox change. Load it with wait to wait up to 30 seconds for it to change.","vendor":false}},"name__orig":"operation","Name":"Operation","name_":"operation","name-":"operation","NAME":"OPERATION","index$":25}, {"active":true,"entity":"operation","key$":"BasicOperationFlow","kind":"basic","name":"BasicOperationFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"operation_ref01","srcdatavar":"operation_ref01_data","suffix":"_dt0"},"m":{"id":"operation01"},"o":"load","s":[],"v":[{"apply":"TextFieldMark","def":{"mark":"Mark01-operation_ref01"}}],"index$":0,"route":"GET /v1/operations/{id}","record":{}}]}, 'Operation', {"GET /v1/operations/{id}":{"protocol":"http","parameters":[{"description":"Operation ID (`op_…`).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0},{"description":"Long-poll for up to this long: a duration such as `25s` or `500ms`, or whole seconds (`25`). Capped at 30s; absent or `0` answers at once.","in":"query","name":"wait","required":false,"schema":{"example":"25s","type":"string"},"index$":1}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let operation_ref01_data = Object.values(setup.data.existing.operation)[0] as any

    // LOAD
    const operation_ref01_ent = client.Operation()
    const operation_ref01_match_dt0: any = {}
    operation_ref01_match_dt0.id = operation_ref01_data.id
    const operation_ref01_data_dt0 = (await operation_ref01_ent.load(operation_ref01_match_dt0)).data()
    assert(operation_ref01_data_dt0.id === operation_ref01_data.id)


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
      '../../../../.sdk/test/entity/operation/OperationTestData.json')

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
    ['operation01','operation02','operation03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_OPERATION_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_OPERATION_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_OPERATION_ENTID']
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
  
