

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


describe('AppTemplateEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.AppTemplate()
    assert(null != ent)
  })


  class FailHook extends BaseFeature {
    name = 'failhook'
    version = '0.0.1'
    active = true
    unexpected = 0
    init() { }
    PreSpec() { throw new Error('app_template hook failed') }
    PreUnexpected() { this.unexpected++ }
  }

  test('stream-error', async () => {
    const offline = { net: { offline: true } }
    await assert.rejects(async () => {
      for await (const _item of InstaboxSDK.test(offline).AppTemplate().stream('list')) { }
    }, /offline/)

    for await (const _item of InstaboxSDK.test(offline).AppTemplate()
      .stream('list', undefined, { ctrl: { throw: false } })) { }

    if (null != (config as any).feature?.rbac) {
      const denied = InstaboxSDK.test(undefined, atPath({ feature: { rbac: { active: true, deny: true } } }))
      await assert.rejects(async () => {
        for await (const _item of denied.AppTemplate().stream('list')) { }
      }, (err: any) => 'rbac_denied' === err.code)
    }
  })

  test('stream-ctrl', async () => {
    const explain: any = {}
    const ctrl: any = { explain }
    for await (const _item of InstaboxSDK.test().AppTemplate().stream('list', undefined, { ctrl })) { }
    assert.deepStrictEqual(Object.keys(ctrl), ['explain'])
    assert(explain === ctrl.explain && 0 < Object.keys(explain).length)
  })

  test('unexpected', async () => {
    const hook = new FailHook()
    const client = extendedClient({ feature: { test: { active: true } }, extend: [hook] })
    await assert.rejects(client.AppTemplate().list(), /hook failed/)
    assert(0 < hook.unexpected)

    const fired = hook.unexpected
    assert.strictEqual(await client.AppTemplate().list(undefined, { throw: false }), undefined)
    assert(fired < hook.unexpected)
  })

  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.AppTemplate().list({"available_for":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['list']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'app_template.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"authorGithub":{"a":true,"fo":"uri","h":"Author Github","n":"authorGithub","r":false,"t":"`$STRING`","key$":"authorGithub","index$":0},"authors":{"a":true,"h":"Authors","n":"authors","r":false,"t":"`$ARRAY`","key$":"authors","index$":1},"availableGpu":{"a":true,"h":"Available Gpu","n":"availableGpu","r":false,"t":"`$STRING`","key$":"availableGpu","index$":2},"extras":{"a":true,"h":"Extras","n":"extras","r":false,"t":"`$ARRAY`","key$":"extras","index$":3},"gpus":{"a":true,"h":"Gpus","n":"gpus","r":true,"t":"`$ARRAY`","key$":"gpus","index$":4},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":5},"installCount":{"a":true,"fo":"int64","h":"Install Count","n":"installCount","r":false,"t":"`$INTEGER`","key$":"installCount","index$":6},"installScope":{"a":true,"h":"Install Scope","n":"installScope","r":false,"t":"`$STRING`","key$":"installScope","index$":7},"kind":{"a":true,"h":"Kind","n":"kind","r":false,"t":"`$STRING`","key$":"kind","index$":8},"recipeUrl":{"a":true,"fo":"uri","h":"Recipe Url","n":"recipeUrl","r":false,"t":"`$STRING`","key$":"recipeUrl","index$":9},"title":{"a":true,"h":"Title","n":"title","r":true,"t":"`$STRING`","key$":"title","index$":10}},"id":{"field":"id","name":"id"},"name":"app_template","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/app-templates","source":"openapi3","version":2},"cr":"required","g":{"query":[{"a":true,"explode":true,"k":"query","n":"available_for","or":"availableFor","r":false,"style":"form","t":"`$STRING`","index$":0},{"a":true,"explode":true,"k":"query","n":"org","or":"org","r":false,"style":"form","t":"`$STRING`","index$":1}]},"k":"http","m":"GET","o":"/v1/app-templates","q":{},"r":{},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"app-templates"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"list"}},"relations":{"ancestors":[]},"key$":"app_template","fact":{"desc":{"cell":"A released app template the workspace can give a sandbox's app.","code":"`A released app template the workspace can give a sandbox's app.`","codecell":"`A released app template the workspace can give a sandbox's app.`","flat":"A released app template the workspace can give a sandbox's app.","inline":"A released app template the workspace can give a sandbox's app.","label":"A released app template the workspace can give a sandbox's app.","link":"A%20released%20app%20template%20the%20workspace%20can%20give%20a%20sandbox's%20app.","raw":"A released app template the workspace can give a sandbox's app.","text":"A released app template the workspace can give a sandbox's app.","vendor":false}},"name__orig":"app_template","Name":"AppTemplate","name_":"app_template","name-":"app-template","NAME":"APP_TEMPLATE","index$":2}, {"active":true,"entity":"app_template","key$":"BasicAppTemplateFlow","kind":"basic","name":"BasicAppTemplateFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"app_template_ref01"}}],"index$":0}]}, 'AppTemplate', {"GET /v1/app-templates":{"protocol":"http","parameters":[{"in":"query","name":"org","schema":{"type":"string"},"index$":0},{"in":"query","name":"availableFor","schema":{"type":"string"},"index$":1}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let app_template_ref01_data = Object.values(setup.data.existing.app_template)[0] as any

    // LIST
    const app_template_ref01_ent = client.AppTemplate()
    const app_template_ref01_match: any = {}

    const app_template_ref01_list = (await app_template_ref01_ent.list(app_template_ref01_match)).map((e: any) => e.data())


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
      '../../../../.sdk/test/entity/app_template/AppTemplateTestData.json')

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
    ['app_template01','app_template02','app_template03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_APP_TEMPLATE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_APP_TEMPLATE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_APP_TEMPLATE_ENTID']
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
  
