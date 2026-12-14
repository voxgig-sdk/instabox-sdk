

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


describe('MachineIdentityEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.MachineIdentity()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.MachineIdentity().load({"machine_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of []) {
      if (!live && maybeSkipControl(t, 'entityOp', 'machine_identity.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"identities":{"a":true,"h":"Identities","n":"identities","r":true,"t":"`$ARRAY`","key$":"identities","index$":0},"items":{"a":true,"h":"Items","n":"items","r":true,"t":"`$ARRAY`","key$":"items","index$":1},"state":{"a":true,"h":"State","n":"state","r":true,"sh":"none: no selection.","t":"`$STRING`","key$":"state","index$":2}},"name":"machine_identity","op":{"load":{"input":"data","name":"load","points":[{"a":true,"co":{"id":"GET /v1/machines/{id}/identities","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"machine_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/machines/{id}/identities","q":{"exist":["machine_id"]},"r":{"param":{"id":"machine_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"machines"},{"var":"machine_id"},{"lit":"identities"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"load"},"update":{"input":"data","name":"update","points":[{"a":true,"bf":["identities"],"co":{"id":"PUT /v1/machines/{id}/identities","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"machine_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"PUT","o":"/v1/machines/{id}/identities","q":{"exist":["machine_id"]},"r":{"param":{"id":"machine_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"machines"},{"var":"machine_id"},{"lit":"identities"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"update"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.machine","kind":"param"}]]},"key$":"machine_identity","fact":{"desc":{"cell":"Which of the workspace's machine identities a sandbox uses.","code":"`Which of the workspace's machine identities a sandbox uses.`","codecell":"`Which of the workspace's machine identities a sandbox uses.`","flat":"Which of the workspace's machine identities a sandbox uses.","inline":"Which of the workspace's machine identities a sandbox uses.","label":"Which of the workspace's machine identities a sandbox uses.","link":"Which%20of%20the%20workspace's%20machine%20identities%20a%20sandbox%20uses.","raw":"Which of the workspace's machine identities a sandbox uses.","text":"Which of the workspace's machine identities a sandbox uses.","vendor":false}},"name__orig":"machine_identity","Name":"MachineIdentity","name_":"machine_identity","name-":"machine-identity","NAME":"MACHINE_IDENTITY","index$":17}, {"active":true,"entity":"machine_identity","key$":"BasicMachineIdentityFlow","kind":"basic","name":"BasicMachineIdentityFlow","param":{},"step":[{"a":false,"d":{},"i":{"ref":"machine_identity_ref01","srcdatavar":"machine_identity_ref01_data","suffix":"_up0","textfield":"state"},"m":{},"o":"update","s":[{"apply":"TextFieldMark","def":{"mark":"Mark01-machine_identity_ref01"}}],"v":[],"unreachable":true},{"a":false,"d":{},"i":{"ref":"machine_identity_ref01","srcdatavar":"machine_identity_ref01_data","suffix":"_dt0"},"m":{"id":"machine_identity01"},"o":"load","s":[],"v":[{"apply":"TextFieldMark","def":{"mark":"Mark01-machine_identity_ref01"}}],"unreachable":true}]}, 'MachineIdentity', {"GET /v1/machines/{id}/identities":{"protocol":"http","parameters":[{"description":"Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.","in":"path","name":"id","required":true,"schema":{"pattern":"^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$","type":"string"},"x-ref":"#/components/parameters/MachineRef","index$":0}]},"PUT /v1/machines/{id}/identities":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"properties":{"identities":{"items":{"description":"A machine identity's name, unique within an org.","pattern":"^[a-z0-9][a-z0-9_-]{0,63}$","type":"string","x-ref":"#/components/schemas/IdentityName"},"maxItems":4,"type":"array","key$":"identities"}},"required":["identities"],"type":"object","x-ref":"#/components/schemas/UpdateMachineIdentitiesRequest"}}},"required":true},"parameters":[{"description":"Sandbox ID (`m_` + 26 lowercase base32 characters) or the sandbox's name (unique among your sandboxes; names never contain `_`, so the two never collide; a name's ASCII capitals are read as lowercase, so `MyBox` finds `mybox`). Older servers take only the ID and answer `404` for a name.","in":"path","name":"id","required":true,"schema":{"pattern":"^(m_[a-z2-7]{26}|[A-Za-z0-9][A-Za-z0-9-]{0,62})$","type":"string"},"x-ref":"#/components/parameters/MachineRef","index$":0}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"machine_identity.update.0":"GET-only live run: needs PUT /v1/machines/{id}/identities"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let machine_identity_ref01_data = Object.values(setup.data.existing.machine_identity)[0] as any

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
      '../../../../.sdk/test/entity/machine_identity/MachineIdentityTestData.json')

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
    ['machine_identity01','machine_identity02','machine_identity03','machine01','machine02','machine03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_MACHINE_IDENTITY_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_MACHINE_IDENTITY_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_MACHINE_IDENTITY_ENTID']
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
  
