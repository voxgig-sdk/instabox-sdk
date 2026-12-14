// Instabox TypeScript SDK

import { ActivityLeaseEntity } from './entity/ActivityLeaseEntity'
import { AppEntity } from './entity/AppEntity'
import { AppTemplateEntity } from './entity/AppTemplateEntity'
import { DeliveryEntity } from './entity/DeliveryEntity'
import { ExecHistoryEntryEntity } from './entity/ExecHistoryEntryEntity'
import { ExportEntity } from './entity/ExportEntity'
import { ExportSourceEntity } from './entity/ExportSourceEntity'
import { FeedbackReportEntity } from './entity/FeedbackReportEntity'
import { FileEntity } from './entity/FileEntity'
import { GithubJobEntity } from './entity/GithubJobEntity'
import { GithubJobStatEntity } from './entity/GithubJobStatEntity'
import { GpuQueueEntity } from './entity/GpuQueueEntity'
import { IdentityEntity } from './entity/IdentityEntity'
import { InviteEntity } from './entity/InviteEntity'
import { InviteCodeEntity } from './entity/InviteCodeEntity'
import { MacQueueEntity } from './entity/MacQueueEntity'
import { MachineEntity } from './entity/MachineEntity'
import { MachineIdentityEntity } from './entity/MachineIdentityEntity'
import { MachineLogEntity } from './entity/MachineLogEntity'
import { MachineMetricEntity } from './entity/MachineMetricEntity'
import { MachineSecretEntity } from './entity/MachineSecretEntity'
import { MachineVaultEntity } from './entity/MachineVaultEntity'
import { MeEntity } from './entity/MeEntity'
import { MemberEntity } from './entity/MemberEntity'
import { OomClaimEntity } from './entity/OomClaimEntity'
import { OperationEntity } from './entity/OperationEntity'
import { OrgEntity } from './entity/OrgEntity'
import { PortEntity } from './entity/PortEntity'
import { ProcessEntity } from './entity/ProcessEntity'
import { SecretEntity } from './entity/SecretEntity'
import { SecretImportEntity } from './entity/SecretImportEntity'
import { SnapshotEntity } from './entity/SnapshotEntity'
import { SshTokenEntity } from './entity/SshTokenEntity'
import { TemplateEntity } from './entity/TemplateEntity'
import { UploadUrlEntity } from './entity/UploadUrlEntity'
import { UsageEntity } from './entity/UsageEntity'
import { UsageMachineEntity } from './entity/UsageMachineEntity'
import { WebhookEntity } from './entity/WebhookEntity'

export type * from './InstaboxTypes'


import { inspect } from 'node:util'

import type { Context, Feature } from './types'

import { config } from './Config'
import { InstaboxEntityBase } from './InstaboxEntityBase'
import { Utility } from './utility/Utility'
import { noBody, unreadableBody } from './utility/ResultBodyUtility'
import { headerValue, isBinaryResponse } from './utility/MediaUtility'
import { abortError } from './utility/MakeRequestUtility'
import { DERIVED, OPTION, allows, featureOption, featurePath, option } from './utility/OptionUtility'
import { directParams } from './utility/ParamUtility'
import { BinarySource, binary, makeBinary } from './utility/BinaryUtility'
import type { BinarySources } from './utility/BinaryUtility'


import { BaseFeature } from './feature/base/BaseFeature'
import * as sekreto from './feature/secrets/sekreto'



const stdutil = new Utility()


// A request's outcome: ok is false alone on an error with no response, so a
// caller narrowing on it reaches the status and the data.
type DirectResult =
  | { ok: false, err: any, status?: undefined, headers?: undefined, data?: undefined, text?: undefined }
  | { ok: boolean, status: number, headers: any, data: any, text?: string, err?: any }


class InstaboxSDK {
  _mode: string = 'live'
  _options: any
  _utility = new Utility()
  _features: Feature[]
  _rootctx: Context
  _secrets?: any


  // Builds the file sources a binary field or a raw body takes.
  binary: BinarySources = makeBinary(this)

  constructor(options?: any) {

    this._rootctx = this._utility.makeContext({
      client: this,
      utility: this._utility,
      config,
      options,
      shared: new WeakMap()
    })

    this._options = this._utility.makeOptions(this._rootctx)

    for (const key of ['_options', '_rootctx', '_features']) {
      Object.defineProperty(this, key, {
        value: (this as any)[key], enumerable: false, writable: true, configurable: true
      })
    }

    const rootctx = this._rootctx

    if (true === featureOption(rootctx, 'test', 'active')) {
      this._mode = 'test'
    }

    this._rootctx.options = this._options

    this._features = []

    const featureAdd = this._utility.featureAdd
    const featureInit = this._utility.featureInit

    // Add features in the resolved order (makeOptions puts an explicit
    // array order first, else defaults to test-first). Ordering matters:
    // the `test` feature installs the base mock transport and the features
    // whose model declares `transport: 'wrap'` wrap whatever is current,
    // so `test` must be added before them to sit at the base of the chain.
    const extend = option(rootctx, OPTION.extend) || []

    const featureorder = option(rootctx, DERIVED.featureorder) || []
    const placed = new Set()
    for (const fname of featureorder) {
      if (featureOption(rootctx, fname, 'active')) {
        // An active name with no generated class is legal when an
        // extend-supplied instance carries that name (station's adopt
        // path): the instance takes the slot the order gives its name.
        const carried = this._rootctx.config.hasFeature(fname) ? undefined :
          extend.find((f: any) => fname === f.name)
        if (null != carried) {
          placed.add(carried)
          featureAdd(this._rootctx, carried)
          continue
        }
        featureAdd(this._rootctx, this._rootctx.config.makeFeature(fname))
      }
    }

    // An extend feature is active by its option, else by its own flag.
    for (let f of extend) {
      const fa = featureOption(rootctx, f.name, 'active')
      if (!placed.has(f) && (true === fa || (null == fa && true === f.active))) {
        featureAdd(this._rootctx, f)
      }
    }

    // A signer wraps the base transport wherever it sits in the order: it
    // inits after the last base feature and before every wrapping one.
    const role = (f: any) => this._rootctx.config.feature[f.name]?.transport
    const rest = this._features.filter((f: any) => 'sign' !== role(f))
    const at = rest.map(role).lastIndexOf('base') + 1
    const signers = this._features.filter((f: any) => 'sign' === role(f))
    for (let f of [...rest.slice(0, at), ...signers, ...rest.slice(at)]) {
      featureInit(this._rootctx, f)
    }

    const featureHook = this._utility.featureHook
    featureHook(this._rootctx, 'PostConstruct')
  }


  options() {
    return this._utility.struct.clone(this._options)
  }


  utility() {
    return this._utility.struct.clone(this._utility)
  }

  
secrets() {
  return this._secrets && this._secrets.sekreto()
}



  async prepare(fetchargs?: any): Promise<any> {
    const utility = this._utility
    const struct = utility.struct
    const clone = struct.clone

    const {
      makeContext,
      makeFetchDef,
      prepareHeaders,
      prepareAuth,
    } = utility

    fetchargs = fetchargs || {}

    let ctx: Context = makeContext({
      opname: 'prepare',
      ctrl: fetchargs.ctrl || {},
    }, this._rootctx)

    const method = String(fetchargs.method || 'GET').toUpperCase()

    if (!allows(option(ctx, DERIVED.allowmethod), method)) {
      return ctx.error('spec_method_allow', 'Method "' + method +
        '" not allowed by SDK option ' + OPTION['allow.method'].path + ' value: "' +
        option(ctx, OPTION['allow.method']) + '"')
    }

    const spec: any = {
      base: option(ctx, OPTION.base),
      prefix: option(ctx, OPTION['path.prefix']),
      suffix: option(ctx, OPTION['path.suffix']),
      path: fetchargs.path || '',
      method,
      params: directParams(ctx, fetchargs.path, fetchargs.params),
      query: fetchargs.query || {},
      headers: prepareHeaders(ctx),
      body: fetchargs.body,
      step: 'start',
    }

    ctx.spec = spec

    if (fetchargs.headers) {
      const uheaders = fetchargs.headers
      for (let key in uheaders) {
        spec.headers[key] = uheaders[key]
      }
    }

    // A raw request has no point to declare its response type, so it asks
    // for the JSON it reads: an API that negotiates on Accept otherwise
    // answers in its own default format. A caller's own accept wins.
    if (!Object.keys(spec.headers).some((key) => 'accept' === key.toLowerCase())) {
      spec.headers.accept = 'application/json'
    }

    
if (null != this._secrets) {
  try {
    await this._secrets.resolve()
  }
  catch (err: any) {
    return err instanceof Error ? err : new Error(String(err))
  }
}


    const authResult = prepareAuth(ctx)
    if (authResult instanceof Error) {
      return authResult
    }

    return makeFetchDef(ctx)
  }


  // Raw endpoint access is operator-controllable, like every entity op.
  // Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
  // either one reaches the same endpoint.
  async direct(fetchargs?: any): Promise<DirectResult> {
    if (!allows(option(this._rootctx, DERIVED.allowop), 'direct')) {
      return {
        ok: false,
        err: new Error('InstaboxSDK: direct: operation not allowed by' +
          ' SDK option ' + OPTION['allow.op'].path + ' value: "' +
          option(this._rootctx, OPTION['allow.op']) + '"'),
      }
    }

    return this._rawRequest(fetchargs)
  }


  // Ungated request path shared by direct() and graphql(), each of which
  // checks its own allow.op token first. Private, rather than a flag on
  // fetchargs: a caller-supplied marker would let anyone opt straight back
  // out of the gate by passing it.
  async _rawRequest(fetchargs?: any): Promise<DirectResult> {
    const utility = this._utility

    const fetcher = utility.fetcher
    const makeContext = utility.makeContext

    const fetchdef = await this.prepare(fetchargs)
    if (fetchdef instanceof Error) {
      return { ok: false, err: utility.clean(this._rootctx, fetchdef) }
    }

    let ctx: Context = makeContext({
      opname: 'direct',
      ctrl: (fetchargs || {}).ctrl || {},
    }, this._rootctx)

    try {
      if (true === fetchdef.signal?.aborted) {
        throw fetchdef.signal.reason
      }

      const fetched = await fetcher(ctx, fetchdef.url, fetchdef)

      if (null == fetched) {
        return { ok: false, err: ctx.error('direct_no_response', 'response: undefined') }
      }
      else if (fetched instanceof Error) {
        return { ok: false, err: utility.clean(ctx, abortError(ctx, fetched)) }
      }

      const status = fetched.status

      // No body responses (204 No Content, 304 Not Modified) and explicit
      // zero content-length must skip JSON parsing — fetched.json() would
      // throw `Unexpected end of JSON input` on an empty body.
      const headers = fetched.headers
      const empty = noBody(status, headers)

      let json: any = undefined
      let text: any = empty ? '' : undefined
      let err: any = undefined
      if (!empty) {
        try {
          const raw: any = fetched
          if ('function' === typeof raw.text) {
            text = await raw.text()
            json = '' === text.trim() ? undefined : JSON.parse(text)
          }
          else {
            json = 'function' === typeof fetched.json ? await fetched.json() : fetched.json
          }
        }
        catch (parseErr: any) {
          if ('SyntaxError' !== parseErr?.name) {
            throw parseErr
          }
          text = text ?? parseErr.text
          err = unreadableBody(ctx, {
            status, headers, text, sent: fetchdef.headers,
            failed: 200 <= status && status < 300 ? undefined :
              ctx.error('request_status', 'request: ' + status + ': ' + fetched.statusText),
          })
        }
      }

      // Bytes are not text: decoding them would invent characters.
      const verbatim = 'string' === typeof text &&
        !isBinaryResponse(undefined, headerValue(headers, 'content-type'))

      return {
        ok: null == err && status >= 200 && status < 300,
        status,
        headers: fetched.headers,
        data: json,
        ...(verbatim ? { text } : {}),
        ...(null == err ? {} : { err: utility.clean(ctx, err) }),
      }
    }
    catch (err: any) {
      return { ok: false, err: utility.clean(ctx, abortError(ctx, err)) }
    }
  }



  async graphql(query: string, variables?: any, ctrl?: any) {
    if (!allows(option(this._rootctx, DERIVED.allowop), 'graphql')) {
      return {
        ok: false,
        err: new Error('InstaboxSDK: graphql: operation not allowed by' +
          ' SDK option ' + OPTION['allow.op'].path + ' value: "' +
          option(this._rootctx, OPTION['allow.op']) + '"'),
      }
    }

    const res: any = await this._rawRequest({
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: { query, variables: variables || {} },
      ctrl,
    })

    // Errors are read BEFORE any status check: a GraphQL parse or validation
    // failure comes back as HTTP 400 carrying the standard { errors: [...] }
    // body, and the raw path represents a non-2xx as { ok: false } with no
    // err — so returning early on status would discard the server's own
    // diagnostics, which are the only useful part of that response.
    const errors = null == res.data ? undefined : res.data.errors

    if (null != errors && Array.isArray(errors) && 0 < errors.length) {
      const first = errors[0] || {}
      const err: any = new Error('InstaboxSDK: graphql: ' +
        (first.message || 'graphql error'))
      err.graphql = errors
      return {
        ok: false, status: res.status, headers: res.headers, err, data: res.data,
        ...(null == res.text ? {} : { text: res.text }),
      }
    }

    return res
  }



  // Entity access: `client.ActivityLease().list()` / `client.ActivityLease().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  ActivityLease(entopts?: Record<string, any>) {
    const self = this
    return new ActivityLeaseEntity(self, entopts)
  }


  // Entity access: `client.App().list()` / `client.App().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  App(entopts?: Record<string, any>) {
    const self = this
    return new AppEntity(self, entopts)
  }


  // Entity access: `client.AppTemplate().list()` / `client.AppTemplate().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  AppTemplate(entopts?: Record<string, any>) {
    const self = this
    return new AppTemplateEntity(self, entopts)
  }


  // Entity access: `client.Delivery().list()` / `client.Delivery().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Delivery(entopts?: Record<string, any>) {
    const self = this
    return new DeliveryEntity(self, entopts)
  }


  // Entity access: `client.ExecHistoryEntry().list()` / `client.ExecHistoryEntry().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  ExecHistoryEntry(entopts?: Record<string, any>) {
    const self = this
    return new ExecHistoryEntryEntity(self, entopts)
  }


  // Entity access: `client.Export().list()` / `client.Export().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Export(entopts?: Record<string, any>) {
    const self = this
    return new ExportEntity(self, entopts)
  }


  // Entity access: `client.ExportSource().list()` / `client.ExportSource().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  ExportSource(entopts?: Record<string, any>) {
    const self = this
    return new ExportSourceEntity(self, entopts)
  }


  // Entity access: `client.FeedbackReport().list()` / `client.FeedbackReport().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  FeedbackReport(entopts?: Record<string, any>) {
    const self = this
    return new FeedbackReportEntity(self, entopts)
  }


  // Entity access: `client.File().list()` / `client.File().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  File(entopts?: Record<string, any>) {
    const self = this
    return new FileEntity(self, entopts)
  }


  // Entity access: `client.GithubJob().list()` / `client.GithubJob().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  GithubJob(entopts?: Record<string, any>) {
    const self = this
    return new GithubJobEntity(self, entopts)
  }


  // Entity access: `client.GithubJobStat().list()` / `client.GithubJobStat().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  GithubJobStat(entopts?: Record<string, any>) {
    const self = this
    return new GithubJobStatEntity(self, entopts)
  }


  // Entity access: `client.GpuQueue().list()` / `client.GpuQueue().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  GpuQueue(entopts?: Record<string, any>) {
    const self = this
    return new GpuQueueEntity(self, entopts)
  }


  // Entity access: `client.Identity().list()` / `client.Identity().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Identity(entopts?: Record<string, any>) {
    const self = this
    return new IdentityEntity(self, entopts)
  }


  // Entity access: `client.Invite().list()` / `client.Invite().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Invite(entopts?: Record<string, any>) {
    const self = this
    return new InviteEntity(self, entopts)
  }


  // Entity access: `client.InviteCode().list()` / `client.InviteCode().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  InviteCode(entopts?: Record<string, any>) {
    const self = this
    return new InviteCodeEntity(self, entopts)
  }


  // Entity access: `client.MacQueue().list()` / `client.MacQueue().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  MacQueue(entopts?: Record<string, any>) {
    const self = this
    return new MacQueueEntity(self, entopts)
  }


  // Entity access: `client.Machine().list()` / `client.Machine().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Machine(entopts?: Record<string, any>) {
    const self = this
    return new MachineEntity(self, entopts)
  }


  // Entity access: `client.MachineIdentity().list()` / `client.MachineIdentity().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  MachineIdentity(entopts?: Record<string, any>) {
    const self = this
    return new MachineIdentityEntity(self, entopts)
  }


  // Entity access: `client.MachineLog().list()` / `client.MachineLog().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  MachineLog(entopts?: Record<string, any>) {
    const self = this
    return new MachineLogEntity(self, entopts)
  }


  // Entity access: `client.MachineMetric().list()` / `client.MachineMetric().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  MachineMetric(entopts?: Record<string, any>) {
    const self = this
    return new MachineMetricEntity(self, entopts)
  }


  // Entity access: `client.MachineSecret().list()` / `client.MachineSecret().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  MachineSecret(entopts?: Record<string, any>) {
    const self = this
    return new MachineSecretEntity(self, entopts)
  }


  // Entity access: `client.MachineVault().list()` / `client.MachineVault().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  MachineVault(entopts?: Record<string, any>) {
    const self = this
    return new MachineVaultEntity(self, entopts)
  }


  // Entity access: `client.Me().list()` / `client.Me().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Me(entopts?: Record<string, any>) {
    const self = this
    return new MeEntity(self, entopts)
  }


  // Entity access: `client.Member().list()` / `client.Member().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Member(entopts?: Record<string, any>) {
    const self = this
    return new MemberEntity(self, entopts)
  }


  // Entity access: `client.OomClaim().list()` / `client.OomClaim().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  OomClaim(entopts?: Record<string, any>) {
    const self = this
    return new OomClaimEntity(self, entopts)
  }


  // Entity access: `client.Operation().list()` / `client.Operation().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Operation(entopts?: Record<string, any>) {
    const self = this
    return new OperationEntity(self, entopts)
  }


  // Entity access: `client.Org().list()` / `client.Org().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Org(entopts?: Record<string, any>) {
    const self = this
    return new OrgEntity(self, entopts)
  }


  // Entity access: `client.Port().list()` / `client.Port().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Port(entopts?: Record<string, any>) {
    const self = this
    return new PortEntity(self, entopts)
  }


  // Entity access: `client.Process().list()` / `client.Process().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Process(entopts?: Record<string, any>) {
    const self = this
    return new ProcessEntity(self, entopts)
  }


  // Entity access: `client.Secret().list()` / `client.Secret().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Secret(entopts?: Record<string, any>) {
    const self = this
    return new SecretEntity(self, entopts)
  }


  // Entity access: `client.SecretImport().list()` / `client.SecretImport().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  SecretImport(entopts?: Record<string, any>) {
    const self = this
    return new SecretImportEntity(self, entopts)
  }


  // Entity access: `client.Snapshot().list()` / `client.Snapshot().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Snapshot(entopts?: Record<string, any>) {
    const self = this
    return new SnapshotEntity(self, entopts)
  }


  // Entity access: `client.SshToken().list()` / `client.SshToken().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  SshToken(entopts?: Record<string, any>) {
    const self = this
    return new SshTokenEntity(self, entopts)
  }


  // Entity access: `client.Template().list()` / `client.Template().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Template(entopts?: Record<string, any>) {
    const self = this
    return new TemplateEntity(self, entopts)
  }


  // Entity access: `client.UploadUrl().list()` / `client.UploadUrl().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  UploadUrl(entopts?: Record<string, any>) {
    const self = this
    return new UploadUrlEntity(self, entopts)
  }


  // Entity access: `client.Usage().list()` / `client.Usage().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Usage(entopts?: Record<string, any>) {
    const self = this
    return new UsageEntity(self, entopts)
  }


  // Entity access: `client.UsageMachine().list()` / `client.UsageMachine().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  UsageMachine(entopts?: Record<string, any>) {
    const self = this
    return new UsageMachineEntity(self, entopts)
  }


  // Entity access: `client.Webhook().list()` / `client.Webhook().load({ id })`.
  // The argument holds the entity option `active` and, under any other
  // name, the match the entity starts with: a parent path parameter.
  Webhook(entopts?: Record<string, any>) {
    const self = this
    return new WebhookEntity(self, entopts)
  }




  static test(testoptsarg?: any, sdkoptsarg?: any) {
    const struct = stdutil.struct
    const setpath = struct.setpath
    const getdef = struct.getdef
    const clone = struct.clone
    const setprop = struct.setprop
    const isnode = struct.isnode

    const sdkopts = getdef(clone(sdkoptsarg), {})
    const testopts = getdef(clone(testoptsarg), {})
    setprop(testopts, 'active', true)
    setpath(sdkopts, OPTION.feature.path + '.test', isnode(testopts) ? {} : testopts)
    for (const key of isnode(testopts) ? Object.keys(testopts) : []) {
      setpath(sdkopts, featurePath('test', key), testopts[key])
    }

    const testsdk = new InstaboxSDK(sdkopts)
    testsdk._mode = 'test'

    return testsdk
  }


  tester(testopts?: any, sdkopts?: any) {
    return InstaboxSDK.test(testopts, sdkopts)
  }


  toJSON() {
    return { name: 'Instabox' }
  }

  toString() {
    return 'Instabox ' + this._utility.struct.jsonify(this.toJSON())
  }

  [inspect.custom]() {
    return this.toString()
  }

}




const SDK = InstaboxSDK


export {
  stdutil,
  config,
  sekreto,


  BaseFeature,
  BinarySource,
  InstaboxEntityBase,

  InstaboxSDK,
  binary,
  SDK,
}


export type { DirectResult }
