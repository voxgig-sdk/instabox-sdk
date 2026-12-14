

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


describe('IdentityEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.Identity()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.Identity().list({"org_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['list', 'update']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'identity.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"audience":{"a":true,"h":"Audience","n":"audience","r":true,"sh":"The tokens' aud claim.","t":"`$STRING`","key$":"audience","index$":0},"claimMetadata":{"a":true,"h":"Claim Metadata","n":"claimMetadata","op":{"update":{"req":false,"type":"`$ARRAY`"}},"r":true,"sh":"Sandbox metadata keys copied into the token's md claim.","t":"`$ARRAY`","key$":"claimMetadata","index$":1},"createdAt":{"a":true,"fo":"date-time","h":"Created At","n":"createdAt","r":true,"t":"`$STRING`","key$":"createdAt","index$":2},"header":{"a":true,"h":"Header","n":"header","op":{"update":{"req":false,"type":"`$STRING`"}},"r":true,"sh":"The request header that carries the token (default Instabox-Machine-Identity).","t":"`$STRING`","key$":"header","index$":3},"hosts":{"a":true,"h":"Hosts","n":"hosts","r":true,"sh":"Exact host names (no wildcard, IP or port) of the service's own API the proxy adds the token to, lowercase and sorted.","t":"`$ARRAY`","key$":"hosts","index$":4},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":5},"name":{"a":true,"h":"Name","n":"name","r":true,"sh":"A machine identity's name, unique within an org.","t":"`$STRING`","key$":"name","index$":6},"orgId":{"a":true,"h":"Org Id","n":"orgId","r":true,"t":"`$STRING`","key$":"orgId","index$":7},"updatedAt":{"a":true,"fo":"date-time","h":"Updated At","n":"updatedAt","r":true,"t":"`$STRING`","key$":"updatedAt","index$":8},"version":{"a":true,"fo":"int64","h":"Version","n":"version","r":true,"t":"`$INTEGER`","key$":"version","index$":9}},"id":{"field":"id","name":"id"},"name":"identity","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/orgs/{id}/identities","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/orgs/{id}/identities","q":{"exist":["org_id"]},"r":{"param":{"id":"org_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"identities"}],"t":{"req":"`reqdata`","res":"`body.items`"},"index$":0}],"key$":"list"},"remove":{"input":"data","name":"remove","points":[{"a":true,"co":{"id":"DELETE /v1/orgs/{id}/identities/{name}","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"name","r":true,"t":"`$STRING`","index$":0},{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"DELETE","o":"/v1/orgs/{id}/identities/{name}","q":{"exist":["id","org_id"]},"r":{"param":{"id":"org_id","name":"id"}},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"identities"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"remove"},"update":{"input":"data","name":"update","points":[{"a":true,"bf":["audience","claimMetadata","header","hosts"],"co":{"id":"PUT /v1/orgs/{id}/identities/{name}","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"name","r":true,"t":"`$STRING`","index$":0},{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"PUT","o":"/v1/orgs/{id}/identities/{name}","q":{"exist":["id","org_id"]},"r":{"param":{"id":"org_id","name":"id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"identities"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"update"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.org","kind":"param"}]]},"key$":"identity","fact":{"desc":{"cell":"A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.","code":"`A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.`","codecell":"`A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.`","flat":"A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.","inline":"A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.","label":"A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.","link":"A%20workspace's%20machine%20identity,%20which%20its%20sandboxes%20can%20be%20given.%20update%20creates%20or%20replaces%20one%20by%20name.","raw":"A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.","text":"A workspace's machine identity, which its sandboxes can be given. update creates or replaces one by name.","vendor":false}},"name__orig":"identity","Name":"Identity","name_":"identity","name-":"identity","NAME":"IDENTITY","index$":12}, {"active":true,"entity":"identity","key$":"BasicIdentityFlow","kind":"basic","name":"BasicIdentityFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{"org_id":"org01"},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"identity_ref01"}}],"index$":0},{"a":true,"d":{"org_id":"org01"},"i":{"ref":"identity_ref01","srcdatavar":"identity_ref01_data","suffix":"_up0","textfield":"audience"},"m":{},"o":"update","s":[{"apply":"TextFieldMark","def":{"mark":"Mark01-identity_ref01"}}],"v":[],"index$":1}]}, 'Identity', {"GET /v1/orgs/{id}/identities":{"protocol":"http","parameters":[{"description":"Organization ID. The caller must be a member.","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0}]},"DELETE /v1/orgs/{id}/identities/{name}":{"protocol":"http","parameters":[{"description":"Organization ID.","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0},{"in":"path","name":"name","required":true,"schema":{"description":"A machine identity's name, unique within an org.","pattern":"^[a-z0-9][a-z0-9_-]{0,63}$","type":"string","x-ref":"#/components/schemas/IdentityName"},"index$":1}]},"PUT /v1/orgs/{id}/identities/{name}":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"properties":{"audience":{"maxLength":128,"minLength":1,"type":"string","key$":"audience"},"claimMetadata":{"items":{"type":"string"},"maxItems":8,"type":"array","key$":"claimMetadata"},"header":{"description":"Default Instabox-Machine-Identity. Not Host, Authorization, Cookie, a proxy, forwarding, hop-by-hop or framing header; at most 64 characters.","type":"string","key$":"header"},"hosts":{"items":{"type":"string"},"maxItems":8,"minItems":1,"type":"array","key$":"hosts"}},"required":["audience","hosts"],"type":"object","x-ref":"#/components/schemas/PutIdentityRequest"}}},"required":true},"parameters":[{"description":"Organization ID.","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0},{"in":"path","name":"name","required":true,"schema":{"description":"A machine identity's name, unique within an org.","pattern":"^[a-z0-9][a-z0-9_-]{0,63}$","type":"string","x-ref":"#/components/schemas/IdentityName"},"index$":1}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"identity.update.1":"GET-only live run: needs PUT /v1/orgs/{id}/identities/{name}"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let identity_ref01_data = Object.values(setup.data.existing.identity)[0] as any

    // LIST
    const identity_ref01_ent = client.Identity()
    const identity_ref01_match: any = {}
    identity_ref01_match['org_id'] = setup.idmap['org01']

    const identity_ref01_list = (await identity_ref01_ent.list(identity_ref01_match)).map((e: any) => e.data())


    // UPDATE
    const identity_ref01_data_up0: any = {}
    identity_ref01_data_up0.id = identity_ref01_data.id
    identity_ref01_data_up0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01']

    const identity_ref01_markdef_up0 = { name: 'audience', value: 'Mark01-identity_ref01_' + setup.now }
    ;(identity_ref01_data_up0 as any)[identity_ref01_markdef_up0.name] = identity_ref01_markdef_up0.value

    const identity_ref01_resdata_up0 = (await identity_ref01_ent.update(identity_ref01_data_up0)).data()
    assert(identity_ref01_resdata_up0.id === identity_ref01_data_up0.id)

    assert((identity_ref01_resdata_up0 as any)[identity_ref01_markdef_up0.name] === identity_ref01_markdef_up0.value)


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
      '../../../../.sdk/test/entity/identity/IdentityTestData.json')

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
    ['identity01','identity02','identity03','org01','org02','org03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_IDENTITY_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_IDENTITY_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_IDENTITY_ENTID']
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
  
