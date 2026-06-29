module Crgram
  class ResponseParameters
    include JSON::Serializable
    property migrate_to_chat_id : Int64?
    property retry_after : Int32?
  end

  class Response(T)
    include JSON::Serializable
    property ok : Bool
    property result : T?
    property description : String?
    property error_code : Int32?
    property parameters : ResponseParameters?
  end
end
