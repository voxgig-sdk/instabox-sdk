# Instabox SDK utility: result_headers
module InstaboxUtilities
  # @param ctx [InstaboxContext]
  # @return [InstaboxResult, nil]
  ResultHeaders = ->(ctx) {
    response = ctx.response
    result = ctx.result
    if result
      if response && response.headers.is_a?(Hash)
        result.headers = response.headers
      else
        result.headers = {}
      end
    end
    result
  }
end
