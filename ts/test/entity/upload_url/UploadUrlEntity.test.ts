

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


describe('UploadUrlEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.UploadUrl()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.UploadUrl().create({"machine_id":1,"path":"x"} as any),
      (err: any) => 'validate_failed' === err.code)
  })

  test('create-route', async () => {
    const client = InstaboxSDK.test()
    const given: any = { machine_id: "route101" }
    const dflt = InstaboxSDK.test(undefined, atPath({ params: given }))
    for (const [ent, data] of [[client.UploadUrl(given), {}], [client.UploadUrl(), given], [dflt.UploadUrl(), {}]] as any[]) {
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
      .prepare({ path: "/v1/machines/{id}/files/upload-url", method: 'GET' })
    for (const val of Object.values(given)) {
      assert(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef))
    }
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['create']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'upload_url.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"expiresAt":{"a":true,"fo":"date-time","h":"Expires At","n":"expiresAt","r":true,"t":"`$STRING`","key$":"expiresAt","index$":0},"expiresInSeconds":{"a":true,"h":"Expires In Seconds","n":"expiresInSeconds","r":false,"sh":"Lifetime; default 900.","t":"`$INTEGER`","key$":"expiresInSeconds","index$":1},"maxBytes":{"a":true,"fo":"int64","h":"Max Bytes","n":"maxBytes","r":true,"sh":"The largest body the URL takes (5 GiB).","t":"`$INTEGER`","key$":"maxBytes","index$":2},"method":{"a":true,"h":"Method","n":"method","r":true,"t":"`$STRING`","key$":"method","index$":3},"mode":{"a":true,"h":"Mode","n":"mode","r":false,"sh":"Octal permissions, for example 0755 (default an existing file's, else 0644).","t":"`$STRING`","key$":"mode","index$":4},"parents":{"a":true,"h":"Parents","n":"parents","r":false,"sh":"Create missing parent directories.","t":"`$BOOLEAN`","key$":"parents","index$":5},"path":{"a":true,"h":"Path","n":"path","r":true,"sh":"Absolute path of the file to write.","t":"`$STRING`","key$":"path","index$":6},"url":{"a":true,"h":"Url","n":"url","r":true,"sh":"PUT the file's raw bytes here; it carries its own credential.","t":"`$STRING`","key$":"url","index$":7}},"name":"upload_url","op":{"create":{"input":"data","name":"create","points":[{"a":true,"bf":["expiresInSeconds","mode","parents","path"],"co":{"id":"POST /v1/machines/{id}/files/upload-url","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"machine_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"POST","o":"/v1/machines/{id}/files/upload-url","q":{"exist":["machine_id"]},"r":{"param":{"id":"machine_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"machines"},{"var":"machine_id"},{"lit":"files"},{"lit":"upload-url"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"create"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.machine","kind":"param"},{"entity":"$.main.kit.entity.file","kind":"segment"}]]},"key$":"upload_url","fact":{"desc":{"cell":"A short-lived signed URL that uploads one file into a sandbox.","code":"`A short-lived signed URL that uploads one file into a sandbox.`","codecell":"`A short-lived signed URL that uploads one file into a sandbox.`","flat":"A short-lived signed URL that uploads one file into a sandbox.","inline":"A short-lived signed URL that uploads one file into a sandbox.","label":"A short-lived signed URL that uploads one file into a sandbox.","link":"A%20short-lived%20signed%20URL%20that%20uploads%20one%20file%20into%20a%20sandbox.","raw":"A short-lived signed URL that uploads one file into a sandbox.","text":"A short-lived signed URL that uploads one file into a sandbox.","vendor":false}},"name__orig":"upload_url","Name":"UploadUrl","name_":"upload_url","name-":"upload-url","NAME":"UPLOAD_URL","index$":34}, {"active":true,"entity":"upload_url","key$":"BasicUploadUrlFlow","kind":"basic","name":"BasicUploadUrlFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"upload_url_ref01"},"m":{"machine_id":"machine01"},"o":"create","s":[],"v":[],"index$":0}]}, 'UploadUrl', {"POST /v1/machines/{id}/files/upload-url":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"properties":{"expiresInSeconds":{"description":"Lifetime; default 900.","maximum":3600,"minimum":1,"type":"integer","key$":"expiresInSeconds"},"mode":{"description":"Octal permissions, for example 0755 (default an existing file's, else 0644).","type":"string","key$":"mode"},"parents":{"description":"Create missing parent directories.","type":"boolean","key$":"parents"},"path":{"description":"Absolute path of the file to write.","type":"string","key$":"path"}},"required":["path"],"type":"object","x-ref":"#/components/schemas/CreateUploadURLRequest"}}},"required":true},"parameters":[{"description":"Sandbox ID (`m_` + 26 lowercase base32 characters).","in":"path","name":"id","required":true,"schema":{"pattern":"^m_[a-z2-7]{26}$","type":"string"},"x-ref":"#/components/parameters/MachineID","index$":0}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"upload_url.create.0":"GET-only live run: needs POST /v1/machines/{id}/files/upload-url"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const upload_url_ref01_ent = client.UploadUrl()
    let upload_url_ref01_data = setup.data.new.upload_url['upload_url_ref01']
    upload_url_ref01_data['machine_id'] = setup.idmap['machine01']

    upload_url_ref01_data = (await upload_url_ref01_ent.create(upload_url_ref01_data)).data()
    assert(null != upload_url_ref01_data)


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
      '../../../../.sdk/test/entity/upload_url/UploadUrlTestData.json')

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
    ['upload_url01','upload_url02','upload_url03','machine01','machine02','machine03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_UPLOAD_URL_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_UPLOAD_URL_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_UPLOAD_URL_ENTID']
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
  
