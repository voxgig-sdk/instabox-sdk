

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


describe('ExportSourceEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.ExportSource()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.ExportSource().list({"org_id":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['list']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'export_source.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"dataSizeBytes":{"a":true,"fo":"int64","h":"Data Size Bytes","n":"dataSizeBytes","r":true,"sh":"The size of its `/data` disk.","t":"`$INTEGER`","key$":"dataSizeBytes","index$":0},"export":{"a":true,"h":"Export","n":"export","r":false,"sh":"A `.tar.gz` of a sandbox's or a snapshot's `/data` disk (home and workspace), built from the disk's saved copy while its workspace is paused or disabled.","t":"`$OBJECT`","key$":"export","index$":1},"exportable":{"a":true,"h":"Exportable","n":"exportable","r":false,"sh":"True when it can be exported now: its workspace can (the list's `exportable`), or, for a sandbox, an abuse check locked it.","t":"`$BOOLEAN`","key$":"exportable","index$":2},"id":{"a":true,"h":"Id","n":"id","r":true,"t":"`$STRING`","key$":"id","index$":3},"kind":{"a":true,"h":"Kind","n":"kind","r":true,"t":"`$STRING`","key$":"kind","index$":4},"name":{"a":true,"h":"Name","n":"name","r":true,"t":"`$STRING`","key$":"name","index$":5}},"id":{"field":"id","name":"id"},"name":"export_source","op":{"list":{"input":"data","name":"list","points":[{"a":true,"co":{"id":"GET /v1/orgs/{id}/exports","source":"openapi3","version":2},"cr":"required","g":{"params":[{"a":true,"k":"param","n":"org_id","or":"id","r":true,"t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/orgs/{id}/exports","q":{"exist":["org_id"]},"r":{"param":{"id":"org_id"}},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"orgs"},{"var":"org_id"},{"lit":"exports"}],"t":{"req":"`reqdata`","res":"`body.sources`"},"index$":0}],"key$":"list"}},"relations":{"ancestors":[[{"entity":"$.main.kit.entity.org","kind":"param"}]]},"key$":"export_source","fact":{"desc":{"cell":"A sandbox or snapshot of a workspace that the caller can export, with its newest export.","code":"`A sandbox or snapshot of a workspace that the caller can export, with its newest export.`","codecell":"`A sandbox or snapshot of a workspace that the caller can export, with its newest export.`","flat":"A sandbox or snapshot of a workspace that the caller can export, with its newest export.","inline":"A sandbox or snapshot of a workspace that the caller can export, with its newest export.","label":"A sandbox or snapshot of a workspace that the caller can export, with its newest export.","link":"A%20sandbox%20or%20snapshot%20of%20a%20workspace%20that%20the%20caller%20can%20export,%20with%20its%20newest%20export.","raw":"A sandbox or snapshot of a workspace that the caller can export, with its newest export.","text":"A sandbox or snapshot of a workspace that the caller can export, with its newest export.","vendor":false}},"name__orig":"export_source","Name":"ExportSource","name_":"export_source","name-":"export-source","NAME":"EXPORT_SOURCE","index$":6}, {"active":true,"entity":"export_source","key$":"BasicExportSourceFlow","kind":"basic","name":"BasicExportSourceFlow","param":{},"step":[{"a":true,"d":{},"i":{},"m":{"org_id":"org01"},"o":"list","s":[],"v":[{"apply":"ItemExists","def":{"ref":"export_source_ref01"}}],"index$":0}]}, 'ExportSource', {"GET /v1/orgs/{id}/exports":{"protocol":"http","parameters":[{"description":"Organization ID. The caller must be a member.","in":"path","name":"id","required":true,"schema":{"type":"string"},"index$":0}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let export_source_ref01_data = Object.values(setup.data.existing.export_source)[0] as any

    // LIST
    const export_source_ref01_ent = client.ExportSource()
    const export_source_ref01_match: any = {}
    export_source_ref01_match['org_id'] = setup.idmap['org01']

    const export_source_ref01_list = (await export_source_ref01_ent.list(export_source_ref01_match)).map((e: any) => e.data())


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
      '../../../../.sdk/test/entity/export_source/ExportSourceTestData.json')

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
    ['export_source01','export_source02','export_source03','org01','org02','org03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_EXPORT_SOURCE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_EXPORT_SOURCE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_EXPORT_SOURCE_ENTID']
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
  
