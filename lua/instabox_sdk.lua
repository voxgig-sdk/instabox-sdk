-- Instabox SDK

local json = require("dkjson")
local vs = require("utility.struct.struct")
local Utility = require("core.utility_type")
local Spec = require("core.spec")
local helpers = require("core.helpers")
local unreadable_body = require("utility.unreadable_body")
local media = require("utility.media")

-- Load utility registration (populates Utility._registrar)
require("utility.register")

-- Typed-model annotations (LuaLS ---@class); empty at runtime.
require("instabox_types")

-- Load features
local BaseFeature = require("feature.base_feature")
local features_factory = require("features")


local InstaboxSDK = {}

-- The options and the root context both hold the credential. They live in
-- a side table rather than in the client, so a dump or an encoder walking
-- the client's fields never reaches them; `sdk.options` still reads and
-- writes through the metamethods, and options_map() is the documented way
-- to read the credential back.
local HIDDEN = { options = true, _rootctx = true }
local SLOTS = setmetatable({}, { __mode = "k" })

InstaboxSDK.__index = function(self, key)
  local member = rawget(InstaboxSDK, key)
  if member ~= nil then
    return member
  end
  if HIDDEN[key] then
    local slots = SLOTS[self]
    return slots ~= nil and slots[key] or nil
  end
  return nil
end

InstaboxSDK.__newindex = function(self, key, val)
  if HIDDEN[key] then
    local slots = SLOTS[self]
    if slots == nil then
      slots = {}
      SLOTS[self] = slots
    end
    slots[key] = val
  else
    rawset(self, key, val)
  end
end

-- Builds the file sources a binary field or a raw body takes. On the class,
-- `bytes` alone; per client, `stream` and `path` too, which belong to the
-- binary feature's plugins: `client.binary.bytes(data, { name = ..., type = ... })`.
InstaboxSDK.binary = require("utility.binary").binary

-- The client's own record: what a serialiser or clean's snapshot sees in
-- place of the client, so neither reaches the options through it.
function InstaboxSDK:to_record()
  return { sdk = "Instabox", mode = self.mode }
end

InstaboxSDK.__tostring = function(self)
  return "InstaboxSDK mode=" .. tostring(self.mode)
end

InstaboxSDK.__tojson = function(self)
  return json.encode(self:to_record())
end


local function _make_feature(name)
  local factory = features_factory[name]
  if factory ~= nil then
    return factory()
  end
  return features_factory.base()
end

InstaboxSDK._make_feature = _make_feature


function InstaboxSDK.new(options)
  local self = setmetatable({}, InstaboxSDK)
  self.binary = require("utility.binary").make_binary(self)
  self.mode = "live"
  self.features = {}
  self.options = nil

  local utility = Utility.new()
  self._utility = utility

  local config = require("config_shared")()

  self._rootctx = utility.make_context({
    client = self,
    utility = utility,
    config = config,
    options = options or {},
    shared = {},
  }, nil)

  self.options = utility.make_options(self._rootctx)

  if vs.getpath(self.options, "feature.test.active") == true then
    self.mode = "test"
  end

  self._rootctx.options = self.options

  -- Add features in the resolved order (make_options puts an explicit list
  -- order first, else defaults to test-first). Ordering matters: the `test`
  -- feature installs the base mock transport and the features whose model
  -- declares `transport: 'wrap'` wrap whatever is current, so `test`
  -- must be added before them to sit at the base of the chain.
  local feature_opts = helpers.to_map(vs.getprop(self.options, "feature"))
  local function active(fname)
    local fopts = feature_opts ~= nil and helpers.to_map(feature_opts[fname]) or nil
    return fopts ~= nil and fopts["active"] == true
  end
  local extend = {}
  local given = vs.getprop(self.options, "extend")
  if type(given) == "table" then
    for _, f in ipairs(given) do
      if type(f) == "table" and type(f.get_name) == "function" then
        table.insert(extend, f)
      end
    end
  end
  local placed = {}
  if feature_opts ~= nil then
    local featureorder = vs.getpath(self.options, "__derived__.featureorder")
    if type(featureorder) == "table" then
      for _, fname in ipairs(featureorder) do
        if active(fname) then
          -- An active name with no generated class is legal when an
          -- extend-supplied instance carries that name (station's adopt
          -- path): the instance takes the slot the order gives its name.
          local carried = nil
          if features_factory[fname] == nil then
            for _, f in ipairs(extend) do
              if f:get_name() == fname then
                carried = f
                break
              end
            end
          end
          if carried ~= nil then
            placed[carried] = true
            utility.feature_add(self._rootctx, carried)
          else
            utility.feature_add(self._rootctx, _make_feature(fname))
          end
        end
      end
    end
  end

  -- An extend feature is active by its option, else by its own flag.
  local function ext_active(f)
    local fopts = feature_opts ~= nil and helpers.to_map(feature_opts[f:get_name()]) or nil
    if fopts ~= nil and fopts["active"] ~= nil then
      return fopts["active"] == true
    end
    return f.active == true
  end
  for _, f in ipairs(extend) do
    if not placed[f] and ext_active(f) then
      utility.feature_add(self._rootctx, f)
    end
  end

  -- CONSUMED, not kept. `extend` holds feature INSTANCES, and every shipped
  -- feature's init stores `self.client = ctx.client` - so leaving the list
  -- in self.options makes the options map CYCLIC (client.options.extend[1]
  -- .client == client), and options_map()'s vs.clone, which has no cycle
  -- guard, blew the stack on the first prepare_auth of any client built with
  -- an extend feature. The instances live on self.features from here on,
  -- which is the only place anything reads them; the SAME table is
  -- self._rootctx.options, so the root context loses the key too.
  self.options["extend"] = nil

  -- A signer wraps the base transport wherever it sits in the order: it
  -- inits after the last base feature and before every wrapping one.
  local function role(f)
    return vs.getpath(config, "feature." .. f.name .. ".transport")
  end
  local rest, signers, at = {}, {}, 0
  for _, f in ipairs(self.features) do
    if role(f) == "sign" then
      table.insert(signers, f)
    else
      table.insert(rest, f)
      if role(f) == "base" then at = #rest end
    end
  end
  for i, f in ipairs(signers) do
    table.insert(rest, at + i, f)
  end
  for _, f in ipairs(rest) do
    utility.feature_init(self._rootctx, f)
  end

  utility.feature_hook(self._rootctx, "PostConstruct")

  -- feature: debug
  -- feature: idempotency
  -- feature: metrics
  -- feature: paging
  -- feature: ratelimit
  -- feature: retry
  -- feature: secrets
  -- feature: test
  -- feature: timeout

  return self
end


function InstaboxSDK:options_map()
  local out = vs.clone(self.options)
  if type(out) == "table" then
    return out
  end
  return {}
end


function InstaboxSDK:get_utility()
  return Utility.copy(self._utility)
end


function InstaboxSDK:get_root_ctx()
  return self._rootctx
end


function InstaboxSDK:prepare(fetchargs)
  local utility = self._utility

  fetchargs = fetchargs or {}

  local ctrl = helpers.to_map(vs.getprop(fetchargs, "ctrl")) or {}

  local ctx = utility.make_context({
    opname = "prepare",
    ctrl = ctrl,
  }, self._rootctx)

  local options = self.options

  local path = vs.getprop(fetchargs, "path") or ""
  if type(path) ~= "string" then path = "" end

  local method = vs.getprop(fetchargs, "method") or "GET"
  if type(method) ~= "string" or method == "" then method = "GET" end
  method = string.upper(method)

  local allow_method = vs.getpath(options, "allow.method")
  if not helpers.allowed(allow_method, method) then
    return nil, ctx:make_error("spec_method_allow",
      'Method "' .. method ..
      '" not allowed by SDK option allow.method value: "' .. tostring(allow_method or "") .. '"')
  end

  local params = helpers.direct_params(ctx, path, helpers.to_map(vs.getprop(fetchargs, "params")))
  local query = helpers.to_map(vs.getprop(fetchargs, "query")) or {}

  local headers = utility.prepare_headers(ctx)

  local base = vs.getprop(options, "base") or ""
  if type(base) ~= "string" then base = "" end
  local prefix = vs.getprop(options, "prefix") or ""
  if type(prefix) ~= "string" then prefix = "" end
  local suffix = vs.getprop(options, "suffix") or ""
  if type(suffix) ~= "string" then suffix = "" end

  ctx.spec = Spec.new({
    base = base,
    prefix = prefix,
    suffix = suffix,
    path = path,
    method = method,
    params = params,
    query = query,
    headers = headers,
    body = vs.getprop(fetchargs, "body"),
    step = "start",
  })

  -- Merge user-provided headers.
  local uh = vs.getprop(fetchargs, "headers")
  if type(uh) == "table" then
    for k, v in pairs(uh) do
      ctx.spec.headers[k] = v
    end
  end

  -- A raw request has no point to declare its response type, so it asks
  -- for the JSON it reads: an API that negotiates on Accept otherwise
  -- answers in its own default format. A caller's own accept wins.
  local has_accept = false
  for k, _ in pairs(ctx.spec.headers) do
    if string.lower(tostring(k)) == "accept" then
      has_accept = true
      break
    end
  end
  if not has_accept then
    ctx.spec.headers["accept"] = "application/json"
  end

  local _, err = utility.prepare_auth(ctx)
  if err ~= nil then
    return nil, err
  end

  return utility.make_fetch_def(ctx)
end


-- Raw endpoint access is operator-controllable, like every entity op.
-- Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
-- either one reaches the same endpoint.
function InstaboxSDK:direct(fetchargs)
  if not self:_op_allowed("direct") then
    return self:_op_denied("direct"), nil
  end

  return self:_raw_request(fetchargs)
end


-- Is this raw-access op permitted by the SDK's allow.op option?
function InstaboxSDK:_op_allowed(op)
  return helpers.allowed(vs.getpath(self.options, "allow.op"), op)
end


function InstaboxSDK:_op_denied(op)
  local allow = vs.getpath(self.options, "allow.op")
  if type(allow) ~= "string" then allow = "" end
  return {
    ok = false,
    err = "InstaboxSDK: " .. op .. ": operation not allowed by" ..
      " SDK option allow.op value: \"" .. allow .. "\"",
  }
end


-- Ungated request path shared by direct and graphql, each of which checks its
-- own allow.op token first. Private, rather than a flag on fetchargs: a
-- caller-supplied marker would let anyone opt straight back out of the gate
-- by passing it.
function InstaboxSDK:_raw_request(fetchargs)
  local utility = self._utility

  local fetchdef, err = self:prepare(fetchargs)
  if err ~= nil then
    return { ok = false, err = err }, nil
  end

  fetchargs = fetchargs or {}
  local ctrl = helpers.to_map(vs.getprop(fetchargs, "ctrl")) or {}

  local ctx = utility.make_context({
    opname = "direct",
    ctrl = ctrl,
  }, self._rootctx)

  local url = fetchdef["url"] or ""
  local fetched, fetch_err = utility.fetcher(ctx, url, fetchdef)

  if fetch_err ~= nil then
    return { ok = false, err = utility.clean(ctx, fetch_err) }, nil
  end

  if fetched == nil then
    return {
      ok = false,
      err = ctx:make_error("direct_no_response", "response: undefined"),
    }, nil
  end

  if type(fetched) == "table" then
    local status = helpers.to_int(vs.getprop(fetched, "status"))
    local headers = vs.getprop(fetched, "headers") or {}

    -- No-body responses (204, 304) and explicit zero content-length
    -- must skip JSON parsing — calling json() on an empty body errors.
    local content_length = nil
    if type(headers) == "table" then
      content_length = headers["content-length"]
    end
    local no_body = status == 204 or status == 304 or tostring(content_length) == "0"

    local json_data = nil
    local body_err = nil
    if not no_body then
      local jf = vs.getprop(fetched, "json")
      if type(jf) == "function" then
        local ok, result = pcall(jf)
        if ok then
          json_data = result
        end
        -- Non-JSON body: json_data stays nil, status/headers preserved.
      end
      if vs.getprop(fetched, "unreadable") == true then
        local failed = nil
        if status < 200 or status >= 300 then
          failed = ctx:make_error("request_status",
            "request: " .. tostring(status) .. ": " .. tostring(vs.getprop(fetched, "statusText")))
        end
        body_err = unreadable_body(ctx, status, headers, vs.getprop(fetched, "body"),
          fetchdef["headers"], failed)
      end
    end

    local out = {
      ok = body_err == nil and status >= 200 and status < 300,
      status = status,
      headers = headers,
      data = json_data,
    }
    -- Bytes are not text: decoding them would invent characters.
    local text = no_body and "" or vs.getprop(fetched, "body")
    if type(text) == "string" and
        not media.is_binary_response(nil, media.header_value(headers, "content-type")) then
      out.text = text
    end
    if body_err ~= nil then
      out.err = utility.clean(ctx, body_err)
    end
    return out, nil
  end

  return {
    ok = false,
    err = ctx:make_error("direct_invalid", "invalid response type"),
  }, nil
end


-- Raw GraphQL access: the pressure valve that makes the generated surface's
-- deliberate omissions (per-call selection sets, typed filter builders,
-- batching, subscriptions) livable — the whole schema stays reachable.
--
-- Thin wrapper over the same prepare/fetch path direct uses, with the one
-- thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP 200 as
-- a top-level `errors` array, so status alone would report a failed query as
-- ok.
--
-- NOTE: like direct, this bypasses the feature pipeline: no feature hook runs
-- on this path.
function InstaboxSDK:graphql(query, variables, ctrl)
  if not self:_op_allowed("graphql") then
    return self:_op_denied("graphql"), nil
  end

  local res, err = self:_raw_request({
    method = "POST",
    headers = { ["content-type"] = "application/json" },
    body = {
      query = query,
      variables = type(variables) == "table" and variables or {},
    },
    ctrl = type(ctrl) == "table" and ctrl or {},
  })

  if err ~= nil or type(res) ~= "table" then
    return res, err
  end

  -- Errors are read BEFORE any status check: a GraphQL parse or validation
  -- failure comes back as HTTP 400 carrying the standard { errors = {...} }
  -- body, and the raw path represents a non-2xx as ok=false with no err — so
  -- returning early on status would discard the server's own diagnostics,
  -- which are the only useful part of that response.
  local errors = vs.getpath(res, "data.errors")

  if type(errors) == "table" and 0 < #errors then
    local msg = vs.getprop(errors[1], "message")
    if type(msg) ~= "string" or msg == "" then
      msg = "graphql error"
    end
    res.ok = false
    res.err = "InstaboxSDK: graphql: " .. msg
    res.graphql = errors
  end

  return res, nil
end



-- Idiomatic facade: client:ActivityLease():list() / client:ActivityLease():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:ActivityLease(data)
  local EntityMod = require("entity.activity_lease_entity")
  if data == nil then
    if self._activity_lease == nil then
      self._activity_lease = EntityMod.new(self, nil)
    end
    return self._activity_lease
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:App():list() / client:App():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:App(data)
  local EntityMod = require("entity.app_entity")
  if data == nil then
    if self._app == nil then
      self._app = EntityMod.new(self, nil)
    end
    return self._app
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:AppTemplate():list() / client:AppTemplate():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:AppTemplate(data)
  local EntityMod = require("entity.app_template_entity")
  if data == nil then
    if self._app_template == nil then
      self._app_template = EntityMod.new(self, nil)
    end
    return self._app_template
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Delivery():list() / client:Delivery():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Delivery(data)
  local EntityMod = require("entity.delivery_entity")
  if data == nil then
    if self._delivery == nil then
      self._delivery = EntityMod.new(self, nil)
    end
    return self._delivery
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:ExecHistoryEntry():list() / client:ExecHistoryEntry():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:ExecHistoryEntry(data)
  local EntityMod = require("entity.exec_history_entry_entity")
  if data == nil then
    if self._exec_history_entry == nil then
      self._exec_history_entry = EntityMod.new(self, nil)
    end
    return self._exec_history_entry
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Export():list() / client:Export():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Export(data)
  local EntityMod = require("entity.export_entity")
  if data == nil then
    if self._export == nil then
      self._export = EntityMod.new(self, nil)
    end
    return self._export
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:ExportSource():list() / client:ExportSource():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:ExportSource(data)
  local EntityMod = require("entity.export_source_entity")
  if data == nil then
    if self._export_source == nil then
      self._export_source = EntityMod.new(self, nil)
    end
    return self._export_source
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:FeedbackReport():list() / client:FeedbackReport():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:FeedbackReport(data)
  local EntityMod = require("entity.feedback_report_entity")
  if data == nil then
    if self._feedback_report == nil then
      self._feedback_report = EntityMod.new(self, nil)
    end
    return self._feedback_report
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:File():list() / client:File():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:File(data)
  local EntityMod = require("entity.file_entity")
  if data == nil then
    if self._file == nil then
      self._file = EntityMod.new(self, nil)
    end
    return self._file
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:GithubJob():list() / client:GithubJob():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:GithubJob(data)
  local EntityMod = require("entity.github_job_entity")
  if data == nil then
    if self._github_job == nil then
      self._github_job = EntityMod.new(self, nil)
    end
    return self._github_job
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:GithubJobStat():list() / client:GithubJobStat():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:GithubJobStat(data)
  local EntityMod = require("entity.github_job_stat_entity")
  if data == nil then
    if self._github_job_stat == nil then
      self._github_job_stat = EntityMod.new(self, nil)
    end
    return self._github_job_stat
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:GpuQueue():list() / client:GpuQueue():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:GpuQueue(data)
  local EntityMod = require("entity.gpu_queue_entity")
  if data == nil then
    if self._gpu_queue == nil then
      self._gpu_queue = EntityMod.new(self, nil)
    end
    return self._gpu_queue
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Identity():list() / client:Identity():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Identity(data)
  local EntityMod = require("entity.identity_entity")
  if data == nil then
    if self._identity == nil then
      self._identity = EntityMod.new(self, nil)
    end
    return self._identity
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Invite():list() / client:Invite():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Invite(data)
  local EntityMod = require("entity.invite_entity")
  if data == nil then
    if self._invite == nil then
      self._invite = EntityMod.new(self, nil)
    end
    return self._invite
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:InviteCode():list() / client:InviteCode():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:InviteCode(data)
  local EntityMod = require("entity.invite_code_entity")
  if data == nil then
    if self._invite_code == nil then
      self._invite_code = EntityMod.new(self, nil)
    end
    return self._invite_code
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:MacQueue():list() / client:MacQueue():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:MacQueue(data)
  local EntityMod = require("entity.mac_queue_entity")
  if data == nil then
    if self._mac_queue == nil then
      self._mac_queue = EntityMod.new(self, nil)
    end
    return self._mac_queue
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Machine():list() / client:Machine():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Machine(data)
  local EntityMod = require("entity.machine_entity")
  if data == nil then
    if self._machine == nil then
      self._machine = EntityMod.new(self, nil)
    end
    return self._machine
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:MachineIdentity():list() / client:MachineIdentity():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:MachineIdentity(data)
  local EntityMod = require("entity.machine_identity_entity")
  if data == nil then
    if self._machine_identity == nil then
      self._machine_identity = EntityMod.new(self, nil)
    end
    return self._machine_identity
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:MachineLog():list() / client:MachineLog():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:MachineLog(data)
  local EntityMod = require("entity.machine_log_entity")
  if data == nil then
    if self._machine_log == nil then
      self._machine_log = EntityMod.new(self, nil)
    end
    return self._machine_log
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:MachineMetric():list() / client:MachineMetric():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:MachineMetric(data)
  local EntityMod = require("entity.machine_metric_entity")
  if data == nil then
    if self._machine_metric == nil then
      self._machine_metric = EntityMod.new(self, nil)
    end
    return self._machine_metric
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:MachineSecret():list() / client:MachineSecret():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:MachineSecret(data)
  local EntityMod = require("entity.machine_secret_entity")
  if data == nil then
    if self._machine_secret == nil then
      self._machine_secret = EntityMod.new(self, nil)
    end
    return self._machine_secret
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:MachineVault():list() / client:MachineVault():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:MachineVault(data)
  local EntityMod = require("entity.machine_vault_entity")
  if data == nil then
    if self._machine_vault == nil then
      self._machine_vault = EntityMod.new(self, nil)
    end
    return self._machine_vault
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Me():list() / client:Me():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Me(data)
  local EntityMod = require("entity.me_entity")
  if data == nil then
    if self._me == nil then
      self._me = EntityMod.new(self, nil)
    end
    return self._me
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Member():list() / client:Member():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Member(data)
  local EntityMod = require("entity.member_entity")
  if data == nil then
    if self._member == nil then
      self._member = EntityMod.new(self, nil)
    end
    return self._member
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:OomClaim():list() / client:OomClaim():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:OomClaim(data)
  local EntityMod = require("entity.oom_claim_entity")
  if data == nil then
    if self._oom_claim == nil then
      self._oom_claim = EntityMod.new(self, nil)
    end
    return self._oom_claim
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Operation():list() / client:Operation():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Operation(data)
  local EntityMod = require("entity.operation_entity")
  if data == nil then
    if self._operation == nil then
      self._operation = EntityMod.new(self, nil)
    end
    return self._operation
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Org():list() / client:Org():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Org(data)
  local EntityMod = require("entity.org_entity")
  if data == nil then
    if self._org == nil then
      self._org = EntityMod.new(self, nil)
    end
    return self._org
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Port():list() / client:Port():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Port(data)
  local EntityMod = require("entity.port_entity")
  if data == nil then
    if self._port == nil then
      self._port = EntityMod.new(self, nil)
    end
    return self._port
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Process():list() / client:Process():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Process(data)
  local EntityMod = require("entity.process_entity")
  if data == nil then
    if self._process == nil then
      self._process = EntityMod.new(self, nil)
    end
    return self._process
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Secret():list() / client:Secret():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Secret(data)
  local EntityMod = require("entity.secret_entity")
  if data == nil then
    if self._secret == nil then
      self._secret = EntityMod.new(self, nil)
    end
    return self._secret
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:SecretImport():list() / client:SecretImport():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:SecretImport(data)
  local EntityMod = require("entity.secret_import_entity")
  if data == nil then
    if self._secret_import == nil then
      self._secret_import = EntityMod.new(self, nil)
    end
    return self._secret_import
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Snapshot():list() / client:Snapshot():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Snapshot(data)
  local EntityMod = require("entity.snapshot_entity")
  if data == nil then
    if self._snapshot == nil then
      self._snapshot = EntityMod.new(self, nil)
    end
    return self._snapshot
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:SshToken():list() / client:SshToken():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:SshToken(data)
  local EntityMod = require("entity.ssh_token_entity")
  if data == nil then
    if self._ssh_token == nil then
      self._ssh_token = EntityMod.new(self, nil)
    end
    return self._ssh_token
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Template():list() / client:Template():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Template(data)
  local EntityMod = require("entity.template_entity")
  if data == nil then
    if self._template == nil then
      self._template = EntityMod.new(self, nil)
    end
    return self._template
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:UploadUrl():list() / client:UploadUrl():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:UploadUrl(data)
  local EntityMod = require("entity.upload_url_entity")
  if data == nil then
    if self._upload_url == nil then
      self._upload_url = EntityMod.new(self, nil)
    end
    return self._upload_url
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Usage():list() / client:Usage():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Usage(data)
  local EntityMod = require("entity.usage_entity")
  if data == nil then
    if self._usage == nil then
      self._usage = EntityMod.new(self, nil)
    end
    return self._usage
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:UsageMachine():list() / client:UsageMachine():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:UsageMachine(data)
  local EntityMod = require("entity.usage_machine_entity")
  if data == nil then
    if self._usage_machine == nil then
      self._usage_machine = EntityMod.new(self, nil)
    end
    return self._usage_machine
  end
  return EntityMod.new(self, data)
end


-- Idiomatic facade: client:Webhook():list() / client:Webhook():load({ id = ... })
-- Entity access is capitalised (PascalCase) for parity with the other SDKs.
function InstaboxSDK:Webhook(data)
  local EntityMod = require("entity.webhook_entity")
  if data == nil then
    if self._webhook == nil then
      self._webhook = EntityMod.new(self, nil)
    end
    return self._webhook
  end
  return EntityMod.new(self, data)
end




function InstaboxSDK.test(testopts, sdkopts)
  sdkopts = sdkopts or {}
  sdkopts = vs.clone(sdkopts)
  if type(sdkopts) ~= "table" then
    sdkopts = {}
  end

  testopts = testopts or {}
  testopts = vs.clone(testopts)
  if type(testopts) ~= "table" then
    testopts = {}
  end
  testopts["active"] = true

  vs.setpath(sdkopts, "feature.test", testopts)

  local sdk = InstaboxSDK.new(sdkopts)
  sdk.mode = "test"

  return sdk
end


return InstaboxSDK
