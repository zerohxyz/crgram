module Crgram
  class LongpollOptions
    property limit : Int32
    property timeout : Int32

    def initialize(
      @limit = 100,
      @timeout = 30,
    )
    end
  end
end
