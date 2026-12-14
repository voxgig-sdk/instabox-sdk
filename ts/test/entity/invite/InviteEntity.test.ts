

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


describe('InviteEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.Invite()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.Invite().list({"org_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })

  test('create-route', async () => {
    const client = InstaboxSDK.test()
    const given: any = { org_id: "route101" }
    const dflt = InstaboxSDK.test(undefined, atPath({ params: given }))
    for (const [ent, data] of [[client.Invite(given), {}], [client.Invite(), given], [dflt.Invite(), {}]] as any[]) {
      const explain: any = {}
      await ent.create({ ...data }, { explain })
      for (const val of Object.values(given)) {
        assert(String(explain.fetchdef?.url).includes(String(val)), String(explain.fetchdef?.url))
      }
    }
  })

  test('direct-route', async () => {
    const given = { org_id: "route101" }
    const fetchdef: any = await InstaboxSDK.test(undefined, atPath({ params: given }))
      .prepare({ path: "/v1/orgs/{id}/invites", method: 'GET' })
    for (const val of Object.values(given)) {
      assert(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef))
    }
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['create', 'list', 'remove']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'invite.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"createdAt":{"a":true,"fo":"date-time","h":"Created At","n":"createdAt","r":true,"t":"`$STRING`","key$":"createdAt","index$":0},"createdBy":{"a":true,"fo":"int64","h":"Created By","n":"createdBy","r":true,"t":"`$INTEGER`","key$":"createdBy","index$":1},"email":{"a":true,"fo":"email","h":"Email","n":"email","op":{"create":{"req":true,"type":"`$STRING`"}},"r":false,"sh":"Where the invite was emailed, lowercased.","t":"`$STRING`","key$":"email","index$":2},"expiresAt":{"a":true,"fo":"date-time","h":"Expires At","n":"expiresAt","r":true,"t":"`$STRING`","key$":"expiresAt","index$":3},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":4},"orgId":{"a":true,"h":"Org Id","n":"orgId","r":true,"t":"`$STRING`","key$":"orgId","index$":5},"redeemedAt":{"a":true,"fo":"date-time","h":"Redeemed At","n":"redeemedAt","r":false,"t":"`$STRING`","key$":"redeemedAt","index$":6},"redeemedBy":{"a":true,"fo":"int64","h":"Redeemed By","n":"redeemedBy","r":false,"t":"`$INTEGER`","key$":"redeemedBy","index$":7},"revokedAt":{"a":true,"fo":"date-time","h":"Revoked At","n":"revokedAt","r":false,"t":"`$STRING`","key$":"revokedAt","index$":8},"role":{"a":true,"h":"Role","n":"role","op":{"create":{"req":false,"type":"`$STRING`"}},"r":true,"sh":"The role the invitee joins with (default member).","t":"`$STRING`","key$":"role","index$":9}},"id":{"field":"id","name":"id"},"name":"invite","op":{"create":{"input":"data","name":"create","points":[{"a":true,"co":{"id":"POST /v1/orgs/{id}/invites/{inviteId}/resend","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"inviteId","r":true,"t":"`$STRING`","index$":0},{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"POST","o":"/v1/orgs/{id}/invites/{inviteId}/resend","q":{"$action":"resend","exist":["id","org_id"]},"r":{"param":{"id":"org_id","inviteId":"id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"invites"},{"var":"id"},{"lit":"resend"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0},{"a":true,"bf":["email","role"],"co":{"id":"POST /v1/orgs/{id}/invites","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"POST","o":"/v1/orgs/{id}/invites","q":{"exist":["org_id"]},"r":{"param":{"id":"org_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"invites"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":1}],"key$":"create"},"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/orgs/{id}/invites","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/orgs/{id}/invites","q":{"exist":["org_id"]},"r":{"param":{"id":"org_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"invites"}],"t":{"req":"`reqdata`","res":"`body.invites`"},"index$":0}],"key$":"list"},"remove":{"input":"data","name":"remove","points":[{"a":true,"co":{"id":"DELETE /v1/orgs/{id}/invites/{inviteId}","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"id","or":"inviteId","r":true,"t":"`$STRING`","index$":0},{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":1}]},"k":"http","m":"DELETE","o":"/v1/orgs/{id}/invites/{inviteId}","q":{"exist":["id","org_id"]},"r":{"param":{"id":"org_id","inviteId":"id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"invites"},{"var":"id"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"remove"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.org","kind":"param"}]]},"key$":"invite","fact":{"desc":{"cell":"An email invite to join a workspace; the resend action sends it again. For the owner and admins.","code":"`An email invite to join a workspace; the resend action sends it again. For the owner and admins.`","codecell":"`An email invite to join a workspace; the resend action sends it again. For the owner and admins.`","flat":"An email invite to join a workspace; the resend action sends it again. For the owner and admins.","inline":"An email invite to join a workspace; the resend action sends it again. For the owner and admins.","label":"An email invite to join a workspace; the resend action sends it again. For the owner and admins.","link":"An%20email%20invite%20to%20join%20a%20workspace;%20the%20resend%20action%20sends%20it%20again.%20For%20the%20owner%20and%20admins.","raw":"An email invite to join a workspace; the resend action sends it again. For the owner and admins.","text":"An email invite to join a workspace; the resend action sends it again. For the owner and admins.","vendor":false}},"name__orig":"invite","Name":"Invite","name_":"invite","name-":"invite","NAME":"INVITE","index$":13}, {"active":true,"entity":"invite","key$":"BasicInviteFlow","kind":"basic","name":"BasicInviteFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"invite_ref01"},"m":{"org_id":"org01"},"o":"create","s":[],"v":[],"index$":0},{"a":true,"d":{},"i":{},"m":{"org_id":"org01"},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"invite_ref01"}}],"index$":1},{"a":true,"d":{},"i":{"ref":"invite_ref01","suffix":"_rm0"},"m":{"id":"invite01","org_id":"org01"},"o":"remove","s":[],"v":[],"index$":2},{"a":true,"d":{},"i":{"suffix":"_rt0"},"m":{"org_id":"org01"},"o":"list","s":[],"v":[{"apply":"ItemNotExists","def":{"ref":"invite_ref01"}}],"index$":3}]}, 'Invite', {"POST /v1/orgs/{id}/invites/{inviteId}/resend":{"protocol":"http","parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0},{"description":"Invite ID (oi_...).","in":"path","name":"inviteId","required":true,"schema":{"type":"string"},"index$":1}]},"POST /v1/orgs/{id}/invites":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"properties":{"email":{"description":"Whom to invite; only an account with this email can join with it.","format":"email","type":"string","key$":"email"},"role":{"description":"The role the invitee joins with (default member).","enum":["admin","member"],"type":"string","key$":"role"}},"required":["email"],"type":"object","x-ref":"#/components/schemas/CreateOrgInviteRequest"}}},"required":true},"parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0}]},"GET /v1/orgs/{id}/invites":{"protocol":"http","parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0}]},"DELETE /v1/orgs/{id}/invites/{inviteId}":{"protocol":"http","parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0},{"description":"Invite ID (oi_...).","in":"path","name":"inviteId","required":true,"schema":{"type":"string"},"index$":1}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"invite.create.0":"GET-only live run: needs POST /v1/orgs/{id}/invites/{inviteId}/resend","invite.remove.2":"GET-only live run: needs DELETE /v1/orgs/{id}/invites/{inviteId}","invite.list.3":"GET-only live run: checks a removal this run does not make"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const invite_ref01_ent = client.Invite()
    let invite_ref01_data = setup.data.new.invite['invite_ref01']
    invite_ref01_data['org_id'] = setup.idmap['org01']

    invite_ref01_data = (await invite_ref01_ent.create(invite_ref01_data)).data()
    assert(null != invite_ref01_data.id)


    // LIST
    const invite_ref01_match: any = {}
    invite_ref01_match['org_id'] = setup.idmap['org01']

    const invite_ref01_list = (await invite_ref01_ent.list(invite_ref01_match)).map((e: any) => e.data())

    assert(!isempty(select(invite_ref01_list, { id: invite_ref01_data.id })))


    // REMOVE
    const invite_ref01_match_rm0: any = { id: invite_ref01_data.id }
    invite_ref01_match_rm0['org_id'] = setup.idmap['org_id'] ?? setup.idmap['org01']
    await invite_ref01_ent.remove(invite_ref01_match_rm0)
  

    // LIST
    const invite_ref01_match_rt0: any = {}
    invite_ref01_match_rt0['org_id'] = setup.idmap['org01']

    const invite_ref01_list_rt0 = (await invite_ref01_ent.list(invite_ref01_match_rt0)).map((e: any) => e.data())

    assert(isempty(select(invite_ref01_list_rt0, { id: invite_ref01_data.id })))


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
      '../../../../.sdk/test/entity/invite/InviteTestData.json')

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
    ['invite01','invite02','invite03','org01','org02','org03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_INVITE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_INVITE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_INVITE_ENTID']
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
  
