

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


describe('InviteCodeEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.InviteCode()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.InviteCode().load({"org_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of []) {
      if (!live && maybeSkipControl(t, 'entityOp', 'invite_code.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"code":{"a":true,"h":"Code","n":"code","r":true,"sh":"The code to hand out.","t":"`$STRING`","key$":"code","index$":0},"createdAt":{"a":true,"fo":"date-time","h":"Created At","n":"createdAt","r":true,"t":"`$STRING`","key$":"createdAt","index$":1},"maxUses":{"a":true,"h":"Max Uses","n":"maxUses","r":true,"sh":"How many people the workspace's codes let in together.","t":"`$INTEGER`","key$":"maxUses","index$":2},"redeemers":{"a":true,"h":"Redeemers","n":"redeemers","r":true,"sh":"Who joined with any of the workspace's codes and when, oldest first.","t":"`$ARRAY`","key$":"redeemers","index$":3},"state":{"a":true,"h":"State","n":"state","r":true,"sh":"`used`: nobody else can join with it.","t":"`$STRING`","key$":"state","index$":4},"useCount":{"a":true,"h":"Use Count","n":"useCount","r":true,"sh":"How many people joined with any of the workspace's codes.","t":"`$INTEGER`","key$":"useCount","index$":5}},"name":"invite_code","op":{"load":{"input":"data","name":"load","points":[{"a":true,"co":{"id":"GET /v1/orgs/{id}/invite-code","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/orgs/{id}/invite-code","q":{"exist":["org_id"]},"r":{"param":{"id":"org_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"invite-code"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"load"},"update":{"input":"data","name":"update","points":[{"a":true,"co":{"id":"POST /v1/orgs/{id}/invite-code/regenerate","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"POST","o":"/v1/orgs/{id}/invite-code/regenerate","q":{"$action":"regenerate","exist":["org_id"]},"r":{"param":{"id":"org_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"invite-code"},{"lit":"regenerate"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"update"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.org","kind":"param"}]]},"key$":"invite_code","fact":{"desc":{"cell":"A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.","code":"`A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.`","codecell":"`A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.`","flat":"A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.","inline":"A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.","label":"A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.","link":"A%20paid%20workspace's%20invite%20code%20for%20people%20outside%20it;%20the%20regenerate%20action%20replaces%20it%20with%20a%20new%20code.","raw":"A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.","text":"A paid workspace's invite code for people outside it; the regenerate action replaces it with a new code.","vendor":false}},"name__orig":"invite_code","Name":"InviteCode","name_":"invite_code","name-":"invite-code","NAME":"INVITE_CODE","index$":14}, {"active":true,"entity":"invite_code","key$":"BasicInviteCodeFlow","kind":"basic","name":"BasicInviteCodeFlow","param":{},"step":[{"a":false,"d":{},"i":{"ref":"invite_code_ref01","srcdatavar":"invite_code_ref01_data","suffix":"_up0","textfield":"code"},"m":{},"o":"update","s":[{"apply":"TextFieldMark","def":{"mark":"Mark01-invite_code_ref01"}}],"v":[],"unreachable":true},{"a":false,"d":{},"i":{"ref":"invite_code_ref01","srcdatavar":"invite_code_ref01_data","suffix":"_dt0"},"m":{"id":"invite_code01"},"o":"load","s":[],"v":[{"apply":"TextFieldMark","def":{"mark":"Mark01-invite_code_ref01"}}],"unreachable":true}]}, 'InviteCode', {"GET /v1/orgs/{id}/invite-code":{"protocol":"http","parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0}]},"POST /v1/orgs/{id}/invite-code/regenerate":{"protocol":"http","parameters":[{"description":"Org ID (org_...).","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"invite_code.update.0":"GET-only live run: needs POST /v1/orgs/{id}/invite-code/regenerate"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let invite_code_ref01_data = Object.values(setup.data.existing.invite_code)[0] as any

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
      '../../../../.sdk/test/entity/invite_code/InviteCodeTestData.json')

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
    ['invite_code01','invite_code02','invite_code03','org01','org02','org03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_INVITE_CODE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_INVITE_CODE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_INVITE_CODE_ENTID']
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
  
