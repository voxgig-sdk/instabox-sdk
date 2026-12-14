# Instabox SDK utility registration
require_relative '../core/utility_type'
require_relative 'clean'
require_relative 'done'
require_relative 'make_error'
require_relative 'feature_add'
require_relative 'feature_hook'
require_relative 'feature_init'
require_relative 'fetcher'
require_relative 'make_fetch_def'
require_relative 'make_context'
require_relative 'make_options'
require_relative 'make_request'
require_relative 'make_response'
require_relative 'make_result'
require_relative 'make_point'
require_relative 'make_spec'
require_relative 'make_url'
require_relative 'param'
require_relative 'prepare_auth'
require_relative 'prepare_body'
require_relative 'prepare_headers'
require_relative 'prepare_method'
require_relative 'prepare_params'
require_relative 'prepare_path'
require_relative 'prepare_query'
require_relative 'graphql'
require_relative 'result_basic'
require_relative 'result_body'
require_relative 'result_headers'
require_relative 'transform_request'
require_relative 'transform_response'
require_relative 'codec/index'

InstaboxUtility.registrar = ->(u) {
  u.clean = InstaboxUtilities::Clean
  u.clean_add = InstaboxUtilities::CleanAdd
  u.clean_secret = InstaboxUtilities::CleanSecret
  u.clean_explain = InstaboxUtilities::CleanExplain
  u.done = InstaboxUtilities::Done
  u.make_error = InstaboxUtilities::MakeError
  u.feature_add = InstaboxUtilities::FeatureAdd
  u.feature_hook = InstaboxUtilities::FeatureHook
  u.feature_init = InstaboxUtilities::FeatureInit
  u.fetcher = InstaboxUtilities::Fetcher
  u.make_fetch_def = InstaboxUtilities::MakeFetchDef
  u.make_context = InstaboxUtilities::MakeContext
  u.make_options = InstaboxUtilities::MakeOptions
  u.make_request = InstaboxUtilities::MakeRequest
  u.make_response = InstaboxUtilities::MakeResponse
  u.make_result = InstaboxUtilities::MakeResult
  u.make_point = InstaboxUtilities::MakePoint
  u.make_spec = InstaboxUtilities::MakeSpec
  u.make_url = InstaboxUtilities::MakeUrl
  u.param = InstaboxUtilities::Param
  u.prepare_auth = InstaboxUtilities::PrepareAuth
  u.prepare_body = InstaboxUtilities::PrepareBody
  u.prepare_headers = InstaboxUtilities::PrepareHeaders
  u.prepare_method = InstaboxUtilities::PrepareMethod
  u.prepare_params = InstaboxUtilities::PrepareParams
  u.prepare_path = InstaboxUtilities::PreparePath
  u.prepare_query = InstaboxUtilities::PrepareQuery
  u.graphql_body = InstaboxUtilities::GraphqlBody
  u.graphql_errors = InstaboxUtilities::GraphqlErrors
  u.result_basic = InstaboxUtilities::ResultBasic
  u.result_body = InstaboxUtilities::ResultBody
  u.result_headers = InstaboxUtilities::ResultHeaders
  u.transform_request = InstaboxUtilities::TransformRequest
  u.transform_response = InstaboxUtilities::TransformResponse
  # The body codecs this SDK was generated with; see codec/index.
  u.codec = InstaboxUtilities::CODEC
  u.multipart_boundary = InstaboxUtilities::CODEC["multipart_boundary"]
}
