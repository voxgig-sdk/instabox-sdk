-- Instabox SDK error

local json = require("dkjson")

---@class InstaboxError
local InstaboxError = {}
InstaboxError.__index = InstaboxError

-- Reachable for a debugger, absent from the table itself: the context holds
-- the live spec and options, and an error is what gets dumped or encoded.
local CONTEXT = setmetatable({}, { __mode = "k" })

-- What a failure was caused by, kept for a debugger and out of every dump:
-- a platform message can hold a path.
local CAUSE = setmetatable({}, { __mode = "k" })


function InstaboxError.new(code, msg, ctx)
  local self = setmetatable({}, InstaboxError)
  self.is_sdk_error = true
  self.sdk = "Instabox"
  self.code = code or ""
  self.msg = msg or ""
  self.result = nil
  self.spec = nil
  self.status = -1
  CONTEXT[self] = ctx
  return self
end


function InstaboxError:context()
  return CONTEXT[self]
end


function InstaboxError:cause(...)
  if select("#", ...) > 0 then
    CAUSE[self] = ...
  end
  return CAUSE[self]
end


function InstaboxError:error()
  return self.msg
end


function InstaboxError:not_found()
  return 404 == self.status
end


-- What make_error attached is already cleaned; the context is not part of
-- the record.
function InstaboxError:to_table()
  return {
    sdk = self.sdk,
    code = self.code,
    msg = self.msg,
    status = self.status,
    result = self.result,
    spec = self.spec,
  }
end


function InstaboxError:to_json()
  return json.encode(self:to_table())
end


function InstaboxError:__tostring()
  return self.msg
end


function InstaboxError.__tojson(self)
  return self:to_json()
end


return InstaboxError
