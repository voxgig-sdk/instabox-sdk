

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


describe('ActivityLeaseEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.ActivityLease()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.ActivityLease().update({"id":1,"machine_id":"x"} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['update']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'activity_lease.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"expiresAt":{"a":true,"fo":"date-time","h":"Expires At","n":"expiresAt","r":true,"t":"`$STRING`","key$":"expiresAt","index$":0},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":1},"machineId":{"a":true,"h":"Machine Id","n":"machineId","r":true,"t":"`$STRING`","key$":"machineId","index$":2},"ttlSeconds":{"a":true,"h":"Ttl Seconds","n":"ttlSeconds","r":false,"sh":"30-3600 seconds; 0 or absent uses 300.","t":"`$INTEGER`","key$":"ttlSeconds","index$":3}},"id":{"field":"id","name":"id"},"name":"activity_lease","op":{"remove":{"input":"data","name":"remove","points":[{"a":true,"co":{"id":"DELETE /v1/machines/{id}/activity-leases/{leaseID}","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"leaseID","r":true,"t":"`$STRING`","index$":0},{"a":true,"k":"param","n":"machine_id","or":"id","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"DELETE","o":"/v1/machines/{id}/activity-leases/{leaseID}","q":{"exist":["id","machine_id"]},"r":{"param":{"id":"machine_id","leaseID":"id"}},"s":[{"lit":"v1"},{"lit":"machines"},{"var":"machine_id"},{"lit":"activity-leases"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"remove"},"update":{"input":"data","name":"update","points":[{"a":true,"bf":["ttlSeconds"],"co":{"id":"PUT /v1/machines/{id}/activity-leases/{leaseID}","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"leaseID","r":true,"t":"`$STRING`","index$":0},{"a":true,"k":"param","n":"machine_id","or":"id","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"PUT","o":"/v1/machines/{id}/activity-leases/{leaseID}","q":{"exist":["id","machine_id"]},"r":{"param":{"id":"machine_id","leaseID":"id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"machines"},{"var":"machine_id"},{"lit":"activity-leases"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"update"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.machine","kind":"param"}]]},"key$":"activity_lease","fact":{"desc":{"cell":"A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.","code":"`A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.`","codecell":"`A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.`","flat":"A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.","inline":"A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.","label":"A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.","link":"A%20lease%20that%20keeps%20a%20sandbox%20awake%20for%20a%20bounded%20time%20while%20a%20task%20runs%20in%20it:%20update%20sets%20or%20renews%20it,%20and%20remove%20releases%20it.","raw":"A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.","text":"A lease that keeps a sandbox awake for a bounded time while a task runs in it: update sets or renews it, and remove releases it.","vendor":false}},"name__orig":"activity_lease","Name":"ActivityLease","name_":"activity_lease","name-":"activity-lease","NAME":"ACTIVITY_LEASE","index$":0}, {"active":true,"entity":"activity_lease","key$":"BasicActivityLeaseFlow","kind":"basic","name":"BasicActivityLeaseFlow","param":{},"step":[{"a":true,"d":{"machine_id":"machine01"},"i":{"ref":"activity_lease_ref01","srcdatavar":"activity_lease_ref01_data","suffix":"_up0","textfield":"expiresAt"},"m":{},"o":"update","s":[{"apply":"TextFieldMark","def":{"mark":"Mark01-activity_lease_ref01"}}],"v":[],"index$":0}]}, 'ActivityLease', {"DELETE /v1/machines/{id}/activity-leases/{leaseID}":{"protocol":"http","parameters":[{"description":"Sandbox ID (`m_` + 26 lowercase base32 characters).","in":"path","name":"id","required":true,"schema":{"pattern":"^m_[a-z2-7]{26}$","type":"string"},"x-ref":"#/components/parameters/MachineID","index$":0},{"description":"Caller-chosen task identifier. Reusing it renews the same lease.","in":"path","name":"leaseID","required":true,"schema":{"maxLength":64,"minLength":1,"pattern":"^[A-Za-z0-9_-]+$","type":"string"},"index$":1}]},"PUT /v1/machines/{id}/activity-leases/{leaseID}":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"properties":{"ttlSeconds":{"default":300,"description":"30-3600 seconds; 0 or absent uses 300.","maximum":3600,"minimum":0,"type":"integer","key$":"ttlSeconds"}},"type":"object"}}},"required":true},"parameters":[{"description":"Sandbox ID (`m_` + 26 lowercase base32 characters).","in":"path","name":"id","required":true,"schema":{"pattern":"^m_[a-z2-7]{26}$","type":"string"},"x-ref":"#/components/parameters/MachineID","index$":0},{"description":"Caller-chosen task identifier. Reusing it renews the same lease.","in":"path","name":"leaseID","required":true,"schema":{"maxLength":64,"minLength":1,"pattern":"^[A-Za-z0-9_-]+$","type":"string"},"index$":1}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"activity_lease.update.0":"GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID}"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let activity_lease_ref01_data = Object.values(setup.data.existing.activity_lease)[0] as any

    // UPDATE
    const activity_lease_ref01_ent = client.ActivityLease()
    const activity_lease_ref01_data_up0: any = {}
    activity_lease_ref01_data_up0.id = activity_lease_ref01_data.id
    activity_lease_ref01_data_up0['machine_id'] = setup.idmap['machine_id'] ?? setup.idmap['machine01']

    const activity_lease_ref01_markdef_up0 = { name: 'expiresAt', value: 'Mark01-activity_lease_ref01_' + setup.now }
    ;(activity_lease_ref01_data_up0 as any)[activity_lease_ref01_markdef_up0.name] = activity_lease_ref01_markdef_up0.value

    const activity_lease_ref01_resdata_up0 = (await activity_lease_ref01_ent.update(activity_lease_ref01_data_up0)).data()
    assert(activity_lease_ref01_resdata_up0.id === activity_lease_ref01_data_up0.id)

    assert((activity_lease_ref01_resdata_up0 as any)[activity_lease_ref01_markdef_up0.name] === activity_lease_ref01_markdef_up0.value)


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
      '../../../../.sdk/test/entity/activity_lease/ActivityLeaseTestData.json')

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
    ['activity_lease01','activity_lease02','activity_lease03','machine01','machine02','machine03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_ACTIVITY_LEASE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_ACTIVITY_LEASE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_ACTIVITY_LEASE_ENTID']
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
  
