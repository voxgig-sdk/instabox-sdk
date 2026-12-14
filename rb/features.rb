# Instabox SDK feature factory

require_relative 'feature/base_feature'
require_relative 'feature/debug_feature'
require_relative 'feature/idempotency_feature'
require_relative 'feature/metrics_feature'
require_relative 'feature/paging_feature'
require_relative 'feature/ratelimit_feature'
require_relative 'feature/retry_feature'
require_relative 'feature/secrets_feature'
require_relative 'feature/test_feature'
require_relative 'feature/timeout_feature'


module InstaboxFeatures
  def self.make_feature(name)
    case name
    when "base"
      InstaboxBaseFeature.new
    when "debug"
      InstaboxDebugFeature.new
    when "idempotency"
      InstaboxIdempotencyFeature.new
    when "metrics"
      InstaboxMetricsFeature.new
    when "paging"
      InstaboxPagingFeature.new
    when "ratelimit"
      InstaboxRatelimitFeature.new
    when "retry"
      InstaboxRetryFeature.new
    when "secrets"
      InstaboxSecretsFeature.new
    when "test"
      InstaboxTestFeature.new
    when "timeout"
      InstaboxTimeoutFeature.new
    else
      InstaboxBaseFeature.new
    end
  end
end
