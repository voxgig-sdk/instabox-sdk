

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


describe('OomClaimEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.OomClaim()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.OomClaim().create({"machine_id":1,"bootId":"x","cgroup":true} as any),
      (err: any) => 'validate_failed' === err.code)
  })

  test('create-route', async () => {
    const client = InstaboxSDK.test()
    const given: any = { machine_id: "route101" }
    const dflt = InstaboxSDK.test(undefined, atPath({ params: given }))
    for (const [ent, data] of [[client.OomClaim(given), {}], [client.OomClaim(), given], [dflt.OomClaim(), {}]] as any[]) {
      const explain: any = {}
      await ent.create({ ...data }, { explain })
      for (const val of Object.values(given)) {
        assert(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url))
      }
    }
  })

  test('direct-route', async () => {
    const given = { machine_id: "route101" }
    const fetchdef: any = await InstaboxSDK.test(undefined, atPath({ params: given }))
      .prepare({ path: "/v1/machines/{id}/oom/claim", method: 'GET' })
    for (const val of Object.values(given)) {
      assert(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef))
    }
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['create']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'oom_claim.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"anonRssBytes":{"a":true,"fo":"int64","h":"Anon Rss Bytes","n":"anonRssBytes","r":true,"sh":"The anonymous part of rssBytes.","t":"`$INTEGER`","key$":"anonRssBytes","index$":0},"at":{"a":true,"fo":"date-time","h":"At","n":"at","r":true,"sh":"When it was killed (to about a second).","t":"`$STRING`","key$":"at","index$":1},"bootId":{"a":true,"h":"Boot Id","n":"bootId","op":{"create":{"req":true,"type":"`$STRING`"}},"r":false,"sh":"The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart.","t":"`$STRING`","key$":"bootId","index$":2},"cgroup":{"a":true,"h":"Cgroup","n":"cgroup","r":true,"sh":"A memory cgroup's limit killed it (a container, a unit's MemoryMax), not the sandbox running out of memory.","t":"`$BOOLEAN`","key$":"cgroup","index$":3},"pid":{"a":true,"h":"Pid","n":"pid","r":true,"t":"`$INTEGER`","key$":"pid","index$":4},"process":{"a":true,"h":"Process","n":"process","r":true,"sh":"The killed process's name: its comm (at most 15 bytes from the kernel), capped at 64 bytes.","t":"`$STRING`","key$":"process","index$":5},"rssBytes":{"a":true,"fo":"int64","h":"Rss Bytes","n":"rssBytes","r":true,"sh":"Its resident memory when it was killed (anonymous, file and shared).","t":"`$INTEGER`","key$":"rssBytes","index$":6},"uid":{"a":true,"h":"Uid","n":"uid","r":false,"sh":"The killed process's user ID, when the kernel logged it.","t":"`$INTEGER`","key$":"uid","index$":7}},"name":"oom_claim","op":{"create":{"input":"data","name":"create","points":[{"a":true,"bf":["bootId","cgroup"],"co":{"id":"POST /v1/machines/{id}/oom/claim","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"machine_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"POST","o":"/v1/machines/{id}/oom/claim","q":{"exist":["machine_id"]},"r":{"param":{"id":"machine_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"machines"},{"var":"machine_id"},{"lit":"oom"},{"lit":"claim"}],"t":{"req":{"bootId":"`reqdata.boot_id`","cgroup":"`reqdata.cgroup`"},"res":"`body.oomKill`"},"index$":0}],"key$":"create"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.machine","kind":"param"}]],"area":"$.main.kit.area.oom"},"key$":"oom_claim","fact":{"desc":{"cell":"The newest out-of-memory kill of a background job's processes in a sandbox.","code":"`The newest out-of-memory kill of a background job's processes in a sandbox.`","codecell":"`The newest out-of-memory kill of a background job's processes in a sandbox.`","flat":"The newest out-of-memory kill of a background job's processes in a sandbox.","inline":"The newest out-of-memory kill of a background job's processes in a sandbox.","label":"The newest out-of-memory kill of a background job's processes in a sandbox.","link":"The%20newest%20out-of-memory%20kill%20of%20a%20background%20job's%20processes%20in%20a%20sandbox.","raw":"The newest out-of-memory kill of a background job's processes in a sandbox.","text":"The newest out-of-memory kill of a background job's processes in a sandbox.","vendor":false}},"name__orig":"oom_claim","Name":"OomClaim","name_":"oom_claim","name-":"oom-claim","NAME":"OOM_CLAIM","index$":24}, {"active":true,"entity":"oom_claim","key$":"BasicOomClaimFlow","kind":"basic","name":"BasicOomClaimFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"oom_claim_ref01"},"m":{"machine_id":"machine01"},"o":"create","s":[],"v":[],"index$":0}]}, 'OomClaim', {"POST /v1/machines/{id}/oom/claim":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"additionalProperties":false,"properties":{"bootId":{"description":"The sandbox boot the job ran in (/proc/sys/kernel/random/boot_id): only that boot's kills are returned, since session scope names repeat after a restart.","maxLength":64,"type":"string","key$":"bootId"},"cgroup":{"description":"A background job's cgroup in the sandbox: a session scope such as /user.slice/user-1000.slice/session-3.scope.","maxLength":512,"type":"string","key$":"cgroup"}},"required":["cgroup","bootId"],"type":"object","x-ref":"#/components/schemas/OOMClaimRequest"}}},"required":true},"parameters":[{"description":"Sandbox ID (`m_` + 26 lowercase base32 characters).","in":"path","name":"id","required":true,"schema":{"pattern":"^m_[a-z2-7]{26}$","type":"string"},"x-ref":"#/components/parameters/MachineID","index$":0}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"oom_claim.create.0":"GET-only live run: needs POST /v1/machines/{id}/oom/claim"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const oom_claim_ref01_ent = client.OomClaim()
    let oom_claim_ref01_data = setup.data.new.oom_claim['oom_claim_ref01']
    oom_claim_ref01_data['machine_id'] = setup.idmap['machine01']

    oom_claim_ref01_data = (await oom_claim_ref01_ent.create(oom_claim_ref01_data)).data()
    assert(null != oom_claim_ref01_data)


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
      '../../../../.sdk/test/entity/oom_claim/OomClaimTestData.json')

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
    ['oom_claim01','oom_claim02','oom_claim03','machine01','machine02','machine03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_OOM_CLAIM_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_OOM_CLAIM_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_OOM_CLAIM_ENTID']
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
  
