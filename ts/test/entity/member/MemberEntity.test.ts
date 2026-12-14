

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


describe('MemberEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.Member()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.Member().list({"org_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['list', 'update']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'member.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"createdAt":{"a":true,"fo":"date-time","h":"Created At","n":"createdAt","r":true,"sh":"When they joined.","t":"`$STRING`","key$":"createdAt","index$":0},"email":{"a":true,"fo":"email","h":"Email","n":"email","r":false,"sh":"Verified email, when available.","t":"`$STRING`","key$":"email","index$":1},"id":{"a":true,"h":"Id","n":"id","r":false,"syn":true,"t":"`$STRING`","key$":"id","index$":2},"login":{"a":true,"h":"Login","n":"login","r":true,"t":"`$STRING`","key$":"login","index$":3},"role":{"a":true,"h":"Role","n":"role","r":true,"t":"`$STRING`","key$":"role","index$":4},"userId":{"a":true,"fo":"int64","h":"User Id","n":"userId","r":true,"t":"`$INTEGER`","key$":"userId","index$":5}},"id":{"field":"id","name":"id"},"name":"member","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/orgs/{id}/members","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/orgs/{id}/members","q":{"exist":["org_id"]},"r":{"param":{"id":"org_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"members"}],"t":{"req":"`reqdata`","res":"`body.members`"},"index$":0}],"key$":"list"},"remove":{"input":"data","name":"remove","points":[{"a":true,"co":{"id":"DELETE /v1/orgs/{id}/members/{userId}","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"userId","r":true,"t":"`$INTEGER`","index$":0},{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"DELETE","o":"/v1/orgs/{id}/members/{userId}","q":{"exist":["id","org_id"]},"r":{"param":{"id":"org_id","userId":"id"}},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"members"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"remove"},"update":{"input":"data","name":"update","points":[{"a":true,"bf":["role"],"co":{"id":"PATCH /v1/orgs/{id}/members/{userId}","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"userId","r":true,"t":"`$INTEGER`","index$":0},{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"PATCH","o":"/v1/orgs/{id}/members/{userId}","q":{"exist":["id","org_id"]},"r":{"param":{"id":"org_id","userId":"id"}},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"members"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"update"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.org","kind":"param"}]]},"key$":"member","fact":{"desc":{"cell":"A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.","code":"`A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.`","codecell":"`A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.`","flat":"A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.","inline":"A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.","label":"A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.","link":"A%20member%20of%20a%20workspace,%20with%20their%20role.%20remove%20takes%20a%20member%20out;%20your%20own%20user%20ID%20leaves%20the%20workspace.","raw":"A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.","text":"A member of a workspace, with their role. remove takes a member out; your own user ID leaves the workspace.","vendor":false}},"name__orig":"member","Name":"Member","name_":"member","name-":"member","NAME":"MEMBER","index$":23}, {"active":true,"entity":"member","key$":"BasicMemberFlow","kind":"basic","name":"BasicMemberFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{"org_id":"org01"},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"member_ref01"}}],"index$":0},{"a":true,"d":{"org_id":"org01"},"i":{"ref":"member_ref01","srcdatavar":"member_ref01_data","suffix":"_up0","textfield":"createdAt"},"m":{},"o":"update","s":[{"apply":"TextFieldMark","def":{"mark":"Mark01-member_ref01"}}],"v":[],"index$":1}]}, 'Member', {"GET /v1/orgs/{id}/members":{"protocol":"http","parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0}]},"DELETE /v1/orgs/{id}/members/{userId}":{"protocol":"http","parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0},{"description":"The member's user ID.","in":"path","name":"userId","required":true,"schema":{"format":"int64","type":"integer"},"index$":1}]},"PATCH /v1/orgs/{id}/members/{userId}":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"properties":{"role":{"enum":["admin","member"],"type":"string","key$":"role"}},"required":["role"],"type":"object","x-ref":"#/components/schemas/UpdateOrgMemberRequest"}}},"required":true},"parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0},{"description":"The member's user ID.","in":"path","name":"userId","required":true,"schema":{"format":"int64","type":"integer"},"index$":1}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"member.update.1":"GET-only live run: needs PATCH /v1/orgs/{id}/members/{userId}"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let member_ref01_data = Object.values(setup.data.existing.member)[0] as any

    // LIST
    const member_ref01_ent = client.Member()
    const member_ref01_match: any = {}
    member_ref01_match['org_id'] = setup.idmap['org01']

    const member_ref01_list = (await member_ref01_ent.list(member_ref01_match)).map((e: any) => e.data())


    // UPDATE
    const member_ref01_data_up0: any = {}
    member_ref01_data_up0.id = member_ref01_data.id
    member_ref01_data_up0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01']

    const member_ref01_markdef_up0 = { name: 'createdAt', value: 'Mark01-member_ref01_' + setup.now }
    ;(member_ref01_data_up0 as any)[member_ref01_markdef_up0.name] = member_ref01_markdef_up0.value

    const member_ref01_resdata_up0 = (await member_ref01_ent.update(member_ref01_data_up0)).data()
    assert(member_ref01_resdata_up0.id === member_ref01_data_up0.id)

    assert((member_ref01_resdata_up0 as any)[member_ref01_markdef_up0.name] === member_ref01_markdef_up0.value)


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
      '../../../../.sdk/test/entity/member/MemberTestData.json')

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
    ['member01','member02','member03','org01','org02','org03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_MEMBER_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_MEMBER_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_MEMBER_ENTID']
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
  
