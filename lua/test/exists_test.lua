-- Instabox SDK exists test

local sdk = require("instabox_sdk")

describe("InstaboxSDK", function()
  it("should create test SDK", function()
    local testsdk = sdk.test(nil, nil)
    assert.is_not_nil(testsdk)
  end)
end)
