# Instabox SDK exists test

require "minitest/autorun"
require_relative "../Instabox_sdk"

class ExistsTest < Minitest::Test
  def test_create_test_sdk
    testsdk = InstaboxSDK.test(nil, nil)
    assert !testsdk.nil?
  end
end
