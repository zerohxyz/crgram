module Crgram
  class EditMessageTextPayload
    include JSON::Serializable

    property chat_id : Int64 | String? = nil
    property message_id : Int32? = nil
    property inline_message_id : String? = nil
    property business_connection_id : String? = nil

    property text : String
    property parse_mode : String? = nil
    property entities : Array(MessageEntity)? = nil
    property link_preview_options : LinkPreviewOptions? = nil
    property reply_markup : InlineKeyboardMarkup? = nil

    def initialize(@text)
    end
  end

  class EditMessageCaptionPayload
    include JSON::Serializable

    property chat_id : Int64 | String? = nil
    property message_id : Int32? = nil
    property inline_message_id : String? = nil
    property business_connection_id : String? = nil

    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property show_caption_above_media : Bool? = nil
    property reply_markup : InlineKeyboardMarkup? = nil
  end

  class EditMessageMediaPayload
    include JSON::Serializable

    property chat_id : Int64 | String? = nil
    property message_id : Int32? = nil
    property inline_message_id : String? = nil
    property business_connection_id : String? = nil

    property media : InputMedia
    property reply_markup : InlineKeyboardMarkup? = nil

    def initialize(@media)
    end
  end

  class EditMessageLiveLocationPayload
    include JSON::Serializable

    property chat_id : Int64 | String? = nil
    property message_id : Int32? = nil
    property inline_message_id : String? = nil
    property business_connection_id : String? = nil

    property latitude : Float64
    property longitude : Float64
    property live_period : Int32? = nil
    property horizontal_accuracy : Float64? = nil
    property heading : Int32? = nil
    property proximity_alert_radius : Int32? = nil
    property reply_markup : InlineKeyboardMarkup? = nil

    def initialize(@latitude, @longitude)
    end
  end

  class StopMessageLiveLocationPayload
    include JSON::Serializable

    property chat_id : Int64 | String? = nil
    property message_id : Int32? = nil
    property inline_message_id : String? = nil
    property business_connection_id : String? = nil
    property reply_markup : InlineKeyboardMarkup? = nil
  end

  class EditMessageChecklistPayload
    include JSON::Serializable

    property business_connection_id : String
    property chat_id : Int64
    property message_id : Int32
    property checklist : InputChecklist
    property reply_markup : InlineKeyboardMarkup? = nil

    def initialize(@business_connection_id, @chat_id, @message_id, @checklist)
    end
  end

  class EditMessageReplyMarkupPayload
    include JSON::Serializable

    property chat_id : Int64 | String? = nil
    property message_id : Int32? = nil
    property inline_message_id : String? = nil
    property business_connection_id : String? = nil
    property reply_markup : InlineKeyboardMarkup? = nil
  end

  class StopPollPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_id : Int32
    property business_connection_id : String? = nil
    property reply_markup : InlineKeyboardMarkup? = nil

    def initialize(@chat_id, @message_id)
    end
  end

  class ApproveSuggestedPostPayload
    include JSON::Serializable

    property chat_id : Int64
    property message_id : Int32
    property send_date : Int64? = nil

    def initialize(@chat_id, @message_id)
    end
  end

  class DeclineSuggestedPostPayload
    include JSON::Serializable

    property chat_id : Int64
    property message_id : Int32
    property comment : String? = nil

    def initialize(@chat_id, @message_id)
    end
  end

  class DeleteMessagePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_id : Int32

    def initialize(@chat_id, @message_id)
    end
  end

  class DeleteMessagesPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_ids : Array(Int32)

    def initialize(@chat_id, @message_ids)
    end
  end
end
