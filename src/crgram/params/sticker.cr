module Crgram
  class SendStickerPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property sticker : InputFile | String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property emoji : String? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : (InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply)? = nil

    def initialize(@chat_id, @sticker)
    end
  end

  class GetStickerSetPayload
    include JSON::Serializable

    property name : String

    def initialize(@name)
    end
  end

  class GetCustomEmojiStickersPayload
    include JSON::Serializable

    property custom_emoji_ids : Array(String)

    def initialize(@custom_emoji_ids)
    end
  end

  class UploadStickerFilePayload
    include JSON::Serializable

    property user_id : Int64
    property sticker : InputFile
    property sticker_format : String

    def initialize(@user_id, @sticker, @sticker_format)
    end
  end

  class CreateNewStickerSetPayload
    include JSON::Serializable

    property user_id : Int64
    property name : String
    property title : String
    property stickers : Array(InputSticker)
    property sticker_type : String? = nil
    property needs_repainting : Bool? = nil

    def initialize(@user_id, @name, @title, @stickers)
    end
  end

  class AddStickerToSetPayload
    include JSON::Serializable

    property user_id : Int64
    property name : String
    property sticker : InputSticker

    def initialize(@user_id, @name, @sticker)
    end
  end

  class SetStickerPositionInSetPayload
    include JSON::Serializable

    property sticker : String
    property position : Int32

    def initialize(@sticker, @position)
    end
  end

  class DeleteStickerFromSetPayload
    include JSON::Serializable

    property sticker : String

    def initialize(@sticker)
    end
  end

  class ReplaceStickerInSetPayload
    include JSON::Serializable

    property user_id : Int64
    property name : String
    property old_sticker : String
    property sticker : InputSticker

    def initialize(@user_id, @name, @old_sticker, @sticker)
    end
  end

  class SetStickerEmojiListPayload
    include JSON::Serializable

    property sticker : String
    property emoji_list : Array(String)

    def initialize(@sticker, @emoji_list)
    end
  end

  class SetStickerKeywordsPayload
    include JSON::Serializable

    property sticker : String
    property keywords : Array(String)? = nil

    def initialize(@sticker)
    end
  end

  class SetStickerMaskPositionPayload
    include JSON::Serializable

    property sticker : String
    property mask_position : MaskPosition? = nil

    def initialize(@sticker)
    end
  end

  class SetStickerSetTitlePayload
    include JSON::Serializable

    property name : String
    property title : String

    def initialize(@name, @title)
    end
  end

  class SetStickerSetThumbnailPayload
    include JSON::Serializable

    property name : String
    property user_id : Int64
    property format : String
    property thumbnail : InputFile | String? = nil

    def initialize(@name, @user_id, @format)
    end
  end

  class SetCustomEmojiStickerSetThumbnailPayload
    include JSON::Serializable

    property name : String
    property custom_emoji_id : String? = nil

    def initialize(@name)
    end
  end

  class DeleteStickerSetPayload
    include JSON::Serializable

    property name : String

    def initialize(@name)
    end
  end
end
