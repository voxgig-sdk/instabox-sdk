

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


describe('SecretImportEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.SecretImport()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.SecretImport().create({"org_id":1,"delivery":"x","values":"x"} as any),
      (err: any) => 'validate_failed' === err.code)
  })

  test('create-route', async () => {
    const client = InstaboxSDK.test()
    const given: any = { org_id: "route101" }
    const dflt = InstaboxSDK.test(undefined, atPath({ params: given }))
    for (const [ent, data] of [[client.SecretImport(given), {}], [client.SecretImport(), given], [dflt.SecretImport(), {}]] as any[]) {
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
      .prepare({ path: "/v1/orgs/{id}/secrets/import", method: 'GET' })
    for (const val of Object.values(given)) {
      assert(String(fetchdef?.url).includes(String(val)), String(fetchdef?.url ?? fetchdef))
    }
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['create']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'secret_import.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"delivery":{"a":true,"h":"Delivery","n":"delivery","op":{"create":{"req":true,"type":"`$STRING`"}},"r":false,"sh":"Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443).","t":"`$STRING`","key$":"delivery","index$":0},"hosts":{"a":true,"h":"Hosts","n":"hosts","r":false,"sh":"Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination.","t":"`$ARRAY`","key$":"hosts","index$":1},"items":{"a":true,"h":"Items","n":"items","r":true,"t":"`$ARRAY`","key$":"items","index$":2},"values":{"a":true,"h":"Values","n":"values","op":{"create":{"req":true,"type":"`$OBJECT`"}},"r":false,"sh":"Names and values to replace atomically; omitted names stay unchanged.","t":"`$OBJECT`","key$":"values","index$":3}},"name":"secret_import","op":{"create":{"input":"data","name":"create","points":[{"a":true,"bf":["delivery","hosts","values"],"co":{"id":"POST /v1/orgs/{id}/secrets/import","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"POST","o":"/v1/orgs/{id}/secrets/import","q":{"exist":["org_id"]},"r":{"param":{"id":"org_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"secrets"},{"lit":"import"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"create"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.org","kind":"param"},{"entity":"$.main.kit.entity.secret","kind":"segment"}]]},"key$":"secret_import","fact":{"desc":{"cell":"A batch of workspace secrets created or replaced in one call.","code":"`A batch of workspace secrets created or replaced in one call.`","codecell":"`A batch of workspace secrets created or replaced in one call.`","flat":"A batch of workspace secrets created or replaced in one call.","inline":"A batch of workspace secrets created or replaced in one call.","label":"A batch of workspace secrets created or replaced in one call.","link":"A%20batch%20of%20workspace%20secrets%20created%20or%20replaced%20in%20one%20call.","raw":"A batch of workspace secrets created or replaced in one call.","text":"A batch of workspace secrets created or replaced in one call.","vendor":false}},"name__orig":"secret_import","Name":"SecretImport","name_":"secret_import","name-":"secret-import","NAME":"SECRET_IMPORT","index$":30}, {"active":true,"entity":"secret_import","key$":"BasicSecretImportFlow","kind":"basic","name":"BasicSecretImportFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"secret_import_ref01"},"m":{"org_id":"org01"},"o":"create","s":[],"v":[],"index$":0}]}, 'SecretImport', {"POST /v1/orgs/{id}/secrets/import":{"protocol":"http","requestBody":{"content":{"application/json":{"schema":{"allOf":[{"if":{"properties":{"delivery":{"const":"env"}}},"then":{"properties":{"hosts":{"maxItems":0}}}}],"properties":{"delivery":{"description":"Proxy supplies an opaque sandbox-specific placeholder for substitution in ordinary HTTPS headers on allowed hosts (port 443). Env supplies the real value, including credentials needed by native database clients. Unsupported traffic never falls back from proxy to env.","enum":["proxy","env"],"type":"string","x-ref":"#/components/schemas/SecretDelivery","key$":"delivery"},"hosts":{"description":"Exact ASCII DNS hostnames, normalized to lowercase without a trailing dot, or a standalone `*` for every public HTTPS destination. Required for proxy delivery: omitted or empty is 400. No scheme, port, path, partial wildcard, IP literal, or local hostname. Destination checks also reject private and restricted resolved addresses. This scopes credential use, not all sandbox network access.","items":{"maxLength":253,"type":"string"},"maxItems":32,"type":"array","x-ref":"#/components/schemas/SecretHosts","key$":"hosts"},"values":{"additionalProperties":{"description":"UTF-8 text without NUL, at most 65536 bytes. Empty values are valid. Proxy values must also be valid HTTP header values without CR or LF.","type":"string","writeOnly":true,"x-ref":"#/components/schemas/SecretValue"},"description":"Names and values to replace atomically; omitted names stay unchanged. Null values are rejected.","minProperties":1,"propertyNames":{"description":"A unique environment variable name within an org. The names a sandbox's env reserves are reserved (shell variables such as PATH, HOME, BASH_ENV, ENV and IFS, session and trust-store variables, and INSTABOX_ and SSH_ prefixes). A Secret saved under a name before it was reserved is not delivered: the machine's guest status names it.","pattern":"^[A-Za-z_][A-Za-z0-9_]{0,127}$","type":"string","x-ref":"#/components/schemas/SecretName"},"type":"object","key$":"values"}},"required":["values","delivery"],"type":"object","x-ref":"#/components/schemas/ImportSecretsRequest"}}},"required":true},"parameters":[{"description":"Organization ID.","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0}]}}, { strict: LIVE_STRICT, t }, 'TRUE' === process.env.VOXGIG_GETONLY_GUARD ? {"secret_import.create.0":"GET-only live run: needs POST /v1/orgs/{id}/secrets/import"} : {})
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select


    // CREATE
    const secret_import_ref01_ent = client.SecretImport()
    let secret_import_ref01_data = setup.data.new.secret_import['secret_import_ref01']
    secret_import_ref01_data['org_id'] = setup.idmap['org01']

    secret_import_ref01_data = (await secret_import_ref01_ent.create(secret_import_ref01_data)).data()
    assert(null != secret_import_ref01_data)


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
      '../../../../.sdk/test/entity/secret_import/SecretImportTestData.json')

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
    ['secret_import01','secret_import02','secret_import03','org01','org02','org03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_SECRET_IMPORT_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_SECRET_IMPORT_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_SECRET_IMPORT_ENTID']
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
  
