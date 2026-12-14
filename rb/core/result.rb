# Instabox SDK result

require_relative '../utility/struct/voxgig_struct'

class InstaboxResult
  attr_accessor :ok, :status, :status_text, :headers, :body, :text, :err, :resdata, :resmatch,
                :paging, :streaming, :stream

  def initialize(resmap = {})
    resmap ||= {}
    @ok = InstaboxStruct.getprop(resmap, "ok") == true
    s = InstaboxStruct.getprop(resmap, "status")
    @status = s.is_a?(Numeric) ? s.to_i : -1
    st = InstaboxStruct.getprop(resmap, "statusText")
    @status_text = st.is_a?(String) ? st : ""
    h = InstaboxStruct.getprop(resmap, "headers")
    @headers = h.is_a?(Hash) ? h : {}
    @body = InstaboxStruct.getprop(resmap, "body")
    # The body verbatim, where the transport read it as text.
    @text = InstaboxStruct.getprop(resmap, "text")
    @err = InstaboxStruct.getprop(resmap, "err")
    @resdata = InstaboxStruct.getprop(resmap, "resdata")
    rm = InstaboxStruct.getprop(resmap, "resmatch")
    @resmatch = rm.is_a?(Hash) ? rm : nil
  end
end
