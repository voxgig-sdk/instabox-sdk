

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


describe('ProcessEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.Process()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.Process().list({"machine_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['list']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'process.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"command":{"a":true,"h":"Command","n":"command","r":true,"sh":"The full command line.","t":"`$STRING`","key$":"command","index$":0},"cpuPercent":{"a":true,"h":"Cpu Percent","n":"cpuPercent","r":true,"t":"`$NUMBER`","key$":"cpuPercent","index$":1},"elapsedSeconds":{"a":true,"fo":"int64","h":"Elapsed Seconds","n":"elapsedSeconds","r":true,"t":"`$INTEGER`","key$":"elapsedSeconds","index$":2},"memPercent":{"a":true,"h":"Mem Percent","n":"memPercent","r":true,"t":"`$NUMBER`","key$":"memPercent","index$":3},"pid":{"a":true,"h":"Pid","n":"pid","r":true,"t":"`$INTEGER`","key$":"pid","index$":4},"ppid":{"a":true,"h":"Ppid","n":"ppid","r":true,"t":"`$INTEGER`","key$":"ppid","index$":5},"user":{"a":true,"h":"User","n":"user","r":true,"t":"`$STRING`","key$":"user","index$":6}},"name":"process","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/machines/{id}/processes","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"machine_id","or":"id","r":true,"t":"`$STRING`","index$":0}],"query":[{"a":true,"explode":true,"k":"query","n":"all","or":"all","r":false,"style":"form","t":"`$BOOLEAN`","index$":0}]},"k":"http","m":"GET","o":"/v1/machines/{id}/processes","q":{"exist":["machine_id"]},"r":{"param":{"id":"machine_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"machines"},{"var":"machine_id"},{"lit":"processes"}],"t":{"req":"`reqdata`","res":"`body.processes`"},"index$":0}],"key$":"list"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.machine","kind":"param"}]]},"key$":"process","fact":{"desc":{"cell":"A process in a sandbox, live or as last seen.","code":"`A process in a sandbox, live or as last seen.`","codecell":"`A process in a sandbox, live or as last seen.`","flat":"A process in a sandbox, live or as last seen.","inline":"A process in a sandbox, live or as last seen.","label":"A process in a sandbox, live or as last seen.","link":"A%20process%20in%20a%20sandbox,%20live%20or%20as%20last%20seen.","raw":"A process in a sandbox, live or as last seen.","text":"A process in a sandbox, live or as last seen.","vendor":false}},"name__orig":"process","Name":"Process","name_":"process","name-":"process","NAME":"PROCESS","index$":28}, {"active":true,"entity":"process","key$":"BasicProcessFlow","kind":"basic","name":"BasicProcessFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{"machine_id":"machine01"},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"process_ref01"}}],"index$":0}]}, 'Process', {"GET /v1/machines/{id}/processes":{"protocol":"http","parameters":[{"description":"Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.","in":"path","name":"id","required":true,"schema":{"pattern":"^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$","type":"string"},"x-ref":"#/components/parameters/MachineRef","index$":0},{"description":"Also list kernel threads and the listing's own processes.","in":"query","name":"all","schema":{"type":"boolean"},"index$":1}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let process_ref01_data = Object.values(setup.data.existing.process)[0] as any

    // LIST
    const process_ref01_ent = client.Process()
    const process_ref01_match: any = {}
    process_ref01_match['machine_id'] = setup.idmap['machine01']

    const process_ref01_list = (await process_ref01_ent.list(process_ref01_match)).map((e: any) => e.data())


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
      '../../../../.sdk/test/entity/process/ProcessTestData.json')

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
    ['process01','process02','process03','machine01','machine02','machine03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_PROCESS_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_PROCESS_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_PROCESS_ENTID']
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
  
