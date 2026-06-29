module Crgram
  class InlineQueryResultsButton
    include JSON::Serializable

    property text : String
    property web_app : WebAppInfo? = nil
    property start_parameter : String? = nil
  end

  class AnswerInlineQueryPayload
    include JSON::Serializable

    property inline_query_id : String
    property results : Array(InlineQueryResult)
    property cache_time : Int32? = nil
    property is_personal : Bool? = nil
    property next_offset : String? = nil
    property button : InlineQueryResultsButton? = nil

    def initialize(@inline_query_id, @results)
    end
  end

  class AnswerWebAppQueryPayload
    include JSON::Serializable

    property web_app_query_id : String
    property result : InlineQueryResult

    def initialize(@web_app_query_id, @result)
    end
  end

  class SentWebAppMessage
    include JSON::Serializable
    property inline_message_id : String?
  end

  class SavePreparedInlineMessagePayload
    include JSON::Serializable

    property user_id : Int32
    property result : InlineQueryResult
    property allow_user_chats : Bool?
    property allow_bot_chats : Bool?
    property allow_group_chats : Bool?
    property allow_channel_chats : Bool?
  end

  class PreparedInlineMessage
    include JSON::Serializable

    property id : String
    property expiration_date : Int64
  end

  abstract class InputMessageContent
  end

  class InputTextMessageContent < InputMessageContent
    include JSON::Serializable

    property message_text : String
    property parse_mode : String?
    property entities : Array(MessageEntity)?
    property link_preview_options : LinkPreviewOptions?
  end

  class InputLocationMessageContent < InputMessageContent
    include JSON::Serializable

    property latitude : Float64
    property longitude : Float64
    property horizontal_accuracy : Float64?
    property live_period : Int32?
    property heading : Int32?
    property proximity_alert_radius : Int32?
  end

  class InputVenueMessageContent < InputMessageContent
    include JSON::Serializable

    property latitude : Float64
    property longitude : Float64
    property title : String
    property address : String
    property foursquare_id : String?
    property foursquare_type : String?
    property google_place_id : String?
    property google_place_type : String?
  end

  class InputContactMessageContent < InputMessageContent
    include JSON::Serializable

    property phone_number : String
    property first_name : String
    property last_name : String?
    property vcard : String?
  end

  class InputInvoiceMessageContent < InputMessageContent
    include JSON::Serializable

    property title : String
    property description : String
    property payload : String
    property provider_token : String?
    property currency : String
    property prices : Array(LabeledPrice)
    property max_tip_amount : Int32?
    property suggested_tip_amounts : Array(Int32)?
    property provider_data : String?
    property photo_url : String?
    property photo_size : Int32?
    property photo_width : Int32?
    property photo_height : Int32?
    property need_name : Bool?
    property need_phone_number : Bool?
    property need_email : Bool?
    property need_shipping_address : Bool?
    property send_phone_number_to_provider : Bool?
    property send_email_to_provider : Bool?
    property is_flexible : Bool?
  end

  abstract class InlineQueryResult
    include JSON::Serializable
    property type : String
    property id : String
  end

  class InlineQueryResultArticle < InlineQueryResult
    property title : String
    property input_message_content : InputMessageContent
    property reply_markup : InlineKeyboardMarkup?
    property url : String?
    property hide_url : Bool?
    property description : String?
    property thumb_url : String?
    property thumb_width : Int32?
    property thumb_height : Int32?
  end

  class InlineQueryResultAudio < InlineQueryResult
    property audio_url : String
    property title : String
    property caption : String?
    property parse_mode : String?
    property performer : String?
    property audio_duration : Int32?
  end

  class InlineQueryResultContact < InlineQueryResult
    property phone_number : String
    property first_name : String
    property last_name : String?
    property vcard : String?
    property thumb_url : String?
    property thumb_width : Int32?
    property thumb_height : Int32?
  end

  class InlineQueryResultDocument < InlineQueryResult
    property title : String
    property caption : String?
    property parse_mode : String?
    property document_url : String
    property mime_type : String
    property description : String?
    property reply_markup : InlineKeyboardMarkup?
    property thumb_url : String?
    property thumb_width : Int32?
    property thumb_height : Int32?
  end

  class InlineQueryResultGame < InlineQueryResult
    property game_short_name : String
  end

  class InlineQueryResultGif < InlineQueryResult
    property gif_url : String
    property gif_width : Int32?
    property gif_height : Int32?
    property gif_duration : Int32?
    property thumb_url : String
    property thumb_mime_type : String?
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultLocation < InlineQueryResult
    property latitude : Float64
    property longitude : Float64
    property title : String
    property live_period : Int32?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
    property thumb_url : String?
    property thumb_width : Int32?
    property thumb_height : Int32?
  end

  class InlineQueryResultPhoto < InlineQueryResult
    property photo_url : String
    property thumb_url : String
    property photo_width : Int32?
    property photo_height : Int32?
    property title : String?
    property description : String?
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultVenue < InlineQueryResult
    property latitude : Float64
    property longitude : Float64
    property title : String
    property address : String
    property foursquare_id : String?
    property foursquare_type : String?
    property google_place_id : String?
    property google_place_type : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
    property thumb_url : String?
    property thumb_width : Int32?
    property thumb_height : Int32?
  end

  class InlineQueryResultVideo < InlineQueryResult
    property video_url : String
    property mime_type : String
    property thumb_url : String
    property title : String
    property caption : String?
    property parse_mode : String?
    property video_width : Int32?
    property video_height : Int32?
    property video_duration : Int32?
    property description : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultVoice < InlineQueryResult
    property voice_url : String
    property title : String
    property caption : String?
    property parse_mode : String?
    property voice_duration : Int32?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  # Cached versions

  class InlineQueryResultCachedAudio < InlineQueryResult
    property audio_file_id : String
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultCachedDocument < InlineQueryResult
    property document_file_id : String
    property title : String
    property description : String?
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultCachedGif < InlineQueryResult
    property gif_file_id : String
    property title : String?
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultCachedMpeg4Gif < InlineQueryResult
    property mpeg4_file_id : String
    property title : String?
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultCachedPhoto < InlineQueryResult
    property photo_file_id : String
    property title : String?
    property description : String?
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultCachedVideo < InlineQueryResult
    property video_file_id : String
    property title : String
    property description : String?
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultCachedVoice < InlineQueryResult
    property voice_file_id : String
    property title : String
    property caption : String?
    property parse_mode : String?
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end

  class InlineQueryResultCachedSticker < InlineQueryResult
    property sticker_file_id : String
    property reply_markup : InlineKeyboardMarkup?
    property input_message_content : InputMessageContent?
  end
end
