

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


describe('UsageEntity', async () => {

  // Per-test live pacing. Delay is read from sdk-test-control.json's
  // `test.live.delayMs`; only sleeps when INSTABOX_TEST_LIVE=TRUE.
  afterEach(liveDelay('INSTABOX_TEST_LIVE'))

  test('instance', async () => {
    const testsdk = InstaboxSDK.test()
    const ent = testsdk.Usage()
    assert(null != ent)
  })


  test('validate', async (t) => {
    if (null == (config as any).feature?.validate) {
      t.skip('feature not present in this SDK: validate')
      return
    }
    const client = InstaboxSDK.test(undefined, atPath({ feature: { validate: { active: true } } }))
    await assert.rejects(client.Usage().load({"org":1} as any),
      (err: any) => 'validate_failed' === err.code)
  })



  test('basic', async (t) => {

    const live = 'TRUE' === process.env.INSTABOX_TEST_LIVE
    for (const op of ['load']) {
      if (!live && maybeSkipControl(t, 'entityOp', 'usage.' + op, live)) return
    }

    
    const setup = basicSetup()
    if (setup.live) {
      return runLiveEntity(setup, {"active":true,"alias":{"field":{}},"fields":{"allocatedDiskGiB":{"a":true,"h":"Allocated Disk Gi B","n":"allocatedDiskGiB","r":false,"sh":"The `/data` of all your live sandboxes, in GiB, read live: what `limits.maxStoredGiB` is checked against and what storage is billed on.","t":"`$INTEGER`","key$":"allocatedDiskGiB","index$":0},"computedAt":{"a":true,"fo":"date-time","h":"Computed At","n":"computedAt","r":true,"sh":"When the byte figures (`logicalBytes`, `storedBytes`, `storage`) were last computed.","t":["`$ONE`",["`$STRING`","`$NULL`"]],"key$":"computedAt","index$":1},"cost":{"a":true,"h":"Cost","n":"cost","r":false,"sh":"This calendar month's (UTC) cost in USD as the hourly rating priced it (`costUSD`, with `runtimeUSD`, `storageUSD` and `egressUSD`), up to `ratedUntil`; the allowance (`allowanceUSD`, `creditRemainingUSD`, `overageUSD`) and the credit…","t":"`$ANY`","key$":"cost","index$":2},"exclusiveBytes":{"a":true,"de":true,"fo":"int64","h":"Exclusive Bytes","n":"exclusiveBytes","r":true,"sh":"No longer computed: always 0.","t":"`$INTEGER`","key$":"exclusiveBytes","index$":3},"images":{"a":true,"de":true,"h":"Images","n":"images","r":true,"sh":"Deprecated: `snapshots` (same value).","t":"`$INTEGER`","key$":"images","index$":4},"limits":{"a":true,"h":"Limits","n":"limits","r":true,"sh":"Your limits.","t":"`$OBJECT`","key$":"limits","index$":5},"logicalBytes":{"a":true,"fo":"int64","h":"Logical Bytes","n":"logicalBytes","r":true,"sh":"Full size of your sandboxes and snapshots, as of `computedAt` (no longer updated).","t":"`$INTEGER`","key$":"logicalBytes","index$":6},"machines":{"a":true,"h":"Machines","n":"machines","r":true,"sh":"Your sandboxes, in any state.","t":"`$INTEGER`","key$":"machines","index$":7},"org":{"a":true,"h":"Org","n":"org","r":false,"sh":"The org these figures and limits describe: your personal org by default, a workspace key's workspace, or the one named with `org`.","t":"`$ANY`","key$":"org","index$":8},"snapshots":{"a":true,"h":"Snapshots","n":"snapshots","r":true,"sh":"Your snapshots.","t":"`$INTEGER`","key$":"snapshots","index$":9},"storage":{"a":true,"h":"Storage","n":"storage","r":false,"sh":"storedBytes by sandbox, from the same measurement (no longer updated).","t":"`$ANY`","key$":"storage","index$":10},"storedBytes":{"a":true,"fo":"int64","h":"Stored Bytes","n":"storedBytes","r":true,"sh":"What they take up once compressed, with shared data counted once and the templates' own content (an unchanged root filesystem) not counted, as of `computedAt`.","t":"`$INTEGER`","key$":"storedBytes","index$":11}},"name":"usage","op":{"load":{"input":"data","name":"load","points":[{"a":true,"co":{"id":"GET /v1/usage","source":"openapi3","version":2},"cr":"required","g":{"query":[{"a":true,"explode":true,"k":"query","n":"org","or":"org","r":false,"style":"form","t":"`$STRING`","index$":0}]},"k":"http","m":"GET","o":"/v1/usage","q":{},"r":{},"rs":{"kind":"json","media":"application/json"},"s":[{"lit":"v1"},{"lit":"usage"}],"t":{"req":"`reqdata`","res":"`body`"},"index$":0}],"key$":"load"}},"relations":{"ancestors":[]},"key$":"usage","fact":{"desc":{"cell":"The account's storage use, limits, this month's cost and credit balance.","code":"`The account's storage use, limits, this month's cost and credit balance.`","codecell":"`The account's storage use, limits, this month's cost and credit balance.`","flat":"The account's storage use, limits, this month's cost and credit balance.","inline":"The account's storage use, limits, this month's cost and credit balance.","label":"The account's storage use, limits, this month's cost and credit balance.","link":"The%20account's%20storage%20use,%20limits,%20this%20month's%20cost%20and%20credit%20balance.","raw":"The account's storage use, limits, this month's cost and credit balance.","text":"The account's storage use, limits, this month's cost and credit balance.","vendor":false}},"name__orig":"usage","Name":"Usage","name_":"usage","name-":"usage","NAME":"USAGE","index$":35}, {"active":true,"entity":"usage","key$":"BasicUsageFlow","kind":"basic","name":"BasicUsageFlow","param":{},"step":[{"a":true,"d":{},"i":{"ref":"usage_ref01","srcdatavar":"usage_ref01_data","suffix":"_dt0"},"m":{},"o":"load","s":[],"v":[{"apply":"TextFieldMark","def":{"mark":"Mark01-usage_ref01"}}],"index$":0}]}, 'Usage', {"GET /v1/usage":{"protocol":"http","parameters":[{"description":"An org you belong to (org_...), personal or workspace, to report instead of the default. A workspace API key may name only its own workspace. An org you are not a member of, or that does not exist, answers `404 not_found`, as `GET /v1/orgs/{id}` does.","in":"query","name":"org","required":false,"schema":{"type":"string"},"index$":0}]}}, { strict: LIVE_STRICT, t })
    }
    const client = setup.client
    const struct = setup.struct

    const isempty = struct.isempty
    const select = struct.select

    let usage_ref01_data = Object.values(setup.data.existing.usage)[0] as any

    // LOAD
    const usage_ref01_ent = client.Usage()
    const usage_ref01_match_dt0: any = {}
    const usage_ref01_data_dt0 = (await usage_ref01_ent.load(usage_ref01_match_dt0)).data()
    assert(null != usage_ref01_data_dt0)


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
      '../../../../.sdk/test/entity/usage/UsageTestData.json')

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
    ['usage01','usage02','usage03'],
    {
      '`$PACK`': ['', {
        '`$KEY`': '`$COPY`',
        '`$VAL`': ['`$FORMAT`', 'upper', '`$COPY`']
      }]
    })

  const env = envOverride({
    'INSTABOX_TEST_USAGE_ENTID': idmap,
    'INSTABOX_TEST_LIVE': 'FALSE',
    'INSTABOX_TEST_EXPLAIN': 'FALSE',
    'INSTABOX_APIKEY': '',
  })

  idmap = env['INSTABOX_TEST_USAGE_ENTID']

  const live = 'TRUE' === env.INSTABOX_TEST_LIVE

  const transport = createLiveTransport()
  if (live) {
    const rawIds = process.env['INSTABOX_TEST_USAGE_ENTID']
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
  
