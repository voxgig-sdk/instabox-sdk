# Instabox SDK utility: prepare_path
require_relative 'struct/voxgig_struct'
module InstaboxUtilities
  # @param ctx [InstaboxContext]
  # @return [String]
  PreparePath = ->(ctx) {
    point = ctx.point
    parts = []
    if point
      p = InstaboxStruct.getprop(point, "parts")
      parts = p if p.is_a?(Array)
    end
    InstaboxStruct.join(parts, "/", true)
  }
end
