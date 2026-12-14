# Instabox SDK utility: make_context
require_relative '../core/context'
module InstaboxUtilities
  # @param ctxmap [Hash]
  # @param basectx [InstaboxContext, nil]
  # @return [InstaboxContext]
  MakeContext = ->(ctxmap, basectx) {
    InstaboxContext.new(ctxmap, basectx)
  }
end
