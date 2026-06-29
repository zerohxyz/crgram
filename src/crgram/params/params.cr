# TODO : replyable
module Crgram
  abstract class ReplyablePayload
  end

  class GetUpdatesPayload
    include JSON::Serializable

    property offset : Int32?
    property limit : Int32?
    property timeout : Int32?
    property allowed_updates : Array(String)?

    def initialize(@offset, @limit, @timeout, @allowed_updates)
    end
  end

  class SendMessagePayload < ReplyablePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property text : String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property parse_mode : String? = nil
    property entities : Array(MessageEntity)? = nil
    property link_preview_options : LinkPreviewOptions? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @text)
    end
  end

  class ForwardMessagePayload
    include JSON::Serializable
    property chat_id : Int64 | String
    property from_chat_id : Int64 | String
    property message_id : Int32

    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property video_start_timestamp : Int32? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil

    def initialize(@chat_id, @from_chat_id, @message_id)
    end
  end

  class ForwardMessagesPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property from_chat_id : Int64 | String
    property message_ids : Array(Int32)

    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil

    def initialize(@chat_id, @from_chat_id, @message_ids)
    end
  end

  class CopyMessagePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property from_chat_id : Int64 | String
    property message_id : Int32

    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property video_start_timestamp : Int32? = nil
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property show_caption_above_media : Bool? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @from_chat_id, @message_id)
    end
  end

  class CopyMessagesPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property from_chat_id : Int64 | String
    property message_ids : Array(Int32)

    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property remove_caption : Bool? = nil

    def initialize(@chat_id, @from_chat_id, @message_ids)
    end
  end

  class SendPhotoPayload < ReplyablePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property photo : InputFile | String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property show_caption_above_media : Bool? = nil
    property has_spoiler : Bool? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @photo)
    end
  end

  class SendAudioPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property audio : InputFile | String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property duration : Int32? = nil
    property performer : String? = nil
    property title : String? = nil
    property thumbnail : InputFile | String? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @audio)
    end
  end

  class SendDocumentPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property document : InputFile | String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property thumbnail : InputFile | String? = nil
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property disable_content_type_detection : Bool? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @document)
    end
  end

  class SendVideoPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property video : InputFile | String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property duration : Int32? = nil
    property width : Int32? = nil
    property height : Int32? = nil
    property thumbnail : InputFile | String? = nil
    property cover : InputFile | String? = nil
    property start_timestamp : Int32? = nil
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property show_caption_above_media : Bool? = nil
    property has_spoiler : Bool? = nil
    property supports_streaming : Bool? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @video)
    end
  end

  class SendAnimationPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property animation : InputFile | String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property duration : Int32? = nil
    property width : Int32? = nil
    property height : Int32? = nil
    property thumbnail : InputFile | String? = nil
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property show_caption_above_media : Bool? = nil
    property has_spoiler : Bool? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @animation)
    end
  end

  class SendVoicePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property voice : InputFile | String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property duration : Int32? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @voice)
    end
  end

  class SendVideoNotePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property video_note : InputFile | String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property duration : Int32? = nil
    property length : Int32? = nil
    property thumbnail : InputFile | String? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @video_note)
    end
  end

  class SendPaidMediaPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property star_count : Int32
    property media : Array(InputPaidMedia)

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property payload : String? = nil
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property show_caption_above_media : Bool? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @star_count, @media)
    end
  end

  class SendMediaGroupPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property media : Array(InputMediaAudio | InputMediaDocument | InputMediaPhoto | InputMediaVideo)

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property reply_parameters : ReplyParameters? = nil

    def initialize(@chat_id, @media)
    end
  end

  class SendLocationPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property latitude : Float64
    property longitude : Float64

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property horizontal_accuracy : Float64? = nil
    property live_period : Int32? = nil
    property heading : Int32? = nil
    property proximity_alert_radius : Int32? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @latitude, @longitude)
    end
  end

  class SendVenuePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property latitude : Float64
    property longitude : Float64
    property title : String
    property address : String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property foursquare_id : String? = nil
    property foursquare_type : String? = nil
    property google_place_id : String? = nil
    property google_place_type : String? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @latitude, @longitude, @title, @address)
    end
  end

  class SendContactPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property phone_number : String
    property first_name : String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property direct_messages_topic_id : Int32? = nil
    property last_name : String? = nil
    property vcard : String? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property suggested_post_parameters : SuggestedPostParameters? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @phone_number, @first_name)
    end
  end

  class SendPollPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property question : String
    property options : Array(InputPollOption)

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil
    property question_parse_mode : String? = nil
    property question_entities : Array(MessageEntity)? = nil
    property is_anonymous : Bool? = nil
    property type : String? = nil
    property allows_multiple_answers : Bool? = nil
    property correct_option_id : Int32? = nil
    property explanation : String? = nil
    property explanation_parse_mode : String? = nil
    property explanation_entities : Array(MessageEntity)? = nil
    property open_period : Int32? = nil
    property close_date : Int32? = nil
    property is_closed : Bool? = nil
    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property allow_paid_broadcast : Bool? = nil
    property message_effect_id : String? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id, @question, @options)
    end
  end

  class SendChecklistPayload
    include JSON::Serializable

    property business_connection_id : String
    property chat_id : Int64
    property checklist : InputChecklist

    property disable_notification : Bool? = nil
    property protect_content : Bool? = nil
    property message_effect_id : String? = nil
    property reply_parameters : ReplyParameters? = nil
    property reply_markup : InlineKeyboardMarkup? = nil

    def initialize(@business_connection_id, @chat_id, @checklist)
    end
  end

  class SendDicePayload
    include JSON::Serializable

    property chat_id : Int64 | String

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
    property reply_markup : InlineKeyboardMarkup | ReplyKeyboardMarkup | ReplyKeyboardRemove | ForceReply? = nil

    def initialize(@chat_id)
    end
  end

  class SendChatActionPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property action : String

    property business_connection_id : String? = nil
    property message_thread_id : Int32? = nil

    def initialize(@chat_id, @action)
    end
  end

  class SetMessageReactionPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_id : Int32
    property reaction : Array(ReactionType)? = nil
    property is_big : Bool? = nil

    def initialize(@chat_id, @message_id)
    end
  end

  class GetUserProfilePhotosPayload
    include JSON::Serializable

    property user_id : Int64
    property offset : Int32? = nil
    property limit : Int32? = nil

    def initialize(@user_id)
    end
  end

  class SetUserEmojiStatusPayload
    include JSON::Serializable

    property user_id : Int64
    property emoji_status_custom_emoji_id : String? = nil
    property emoji_status_expiration_date : Int32? = nil

    def initialize(@user_id)
    end
  end

  class GetFilePayload
    include JSON::Serializable

    property file_id : String

    def initialize(@file_id)
    end
  end

  class BanChatMemberPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property user_id : Int64
    property until_date : Int32? = nil
    property revoke_messages : Bool? = nil

    def initialize(@chat_id, @user_id)
    end
  end

  class UnbanChatMemberPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property user_id : Int64
    property only_if_banned : Bool? = nil

    def initialize(@chat_id, @user_id)
    end
  end

  class RestrictChatMemberPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property user_id : Int64
    property permissions : ChatPermissions
    property use_independent_chat_permissions : Bool? = nil
    property until_date : Int32? = nil

    def initialize(@chat_id, @user_id, @permissions)
    end
  end

  class PromoteChatMemberPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property user_id : Int64
    property is_anonymous : Bool? = nil
    property can_manage_chat : Bool? = nil
    property can_delete_messages : Bool? = nil
    property can_manage_video_chats : Bool? = nil
    property can_restrict_members : Bool? = nil
    property can_promote_members : Bool? = nil
    property can_change_info : Bool? = nil
    property can_invite_users : Bool? = nil
    property can_post_stories : Bool? = nil
    property can_edit_stories : Bool? = nil
    property can_delete_stories : Bool? = nil
    property can_post_messages : Bool? = nil
    property can_edit_messages : Bool? = nil
    property can_pin_messages : Bool? = nil
    property can_manage_topics : Bool? = nil
    property can_manage_direct_messages : Bool? = nil

    def initialize(@chat_id, @user_id)
    end
  end

  class SetChatAdministratorCustomTitlePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property user_id : Int64
    property custom_title : String

    def initialize(@chat_id, @user_id, @custom_title)
    end
  end

  class BanChatSenderChatPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property sender_chat_id : Int64

    def initialize(@chat_id, @sender_chat_id)
    end
  end

  class UnbanChatSenderChatPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property sender_chat_id : Int64

    def initialize(@chat_id, @sender_chat_id)
    end
  end

  class SetChatPermissionsPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property permissions : ChatPermissions
    property use_independent_chat_permissions : Bool? = nil

    def initialize(@chat_id, @permissions)
    end
  end

  class ExportChatInviteLinkPayload
    include JSON::Serializable

    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class CreateChatInviteLinkPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property name : String? = nil
    property expire_date : Int32? = nil
    property member_limit : Int32? = nil
    property creates_join_request : Bool? = nil

    def initialize(@chat_id)
    end
  end

  class EditChatInviteLinkPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property invite_link : String
    property name : String? = nil
    property expire_date : Int32? = nil
    property member_limit : Int32? = nil
    property creates_join_request : Bool? = nil

    def initialize(@chat_id, @invite_link)
    end
  end

  class CreateChatSubscriptionInviteLinkPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property subscription_period : Int32
    property subscription_price : Int32
    property name : String? = nil

    def initialize(@chat_id, @subscription_period, @subscription_price)
    end
  end

  class EditChatSubscriptionInviteLinkPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property invite_link : String
    property name : String? = nil

    def initialize(@chat_id, @invite_link)
    end
  end

  class RevokeChatInviteLinkPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property invite_link : String

    def initialize(@chat_id, @invite_link)
    end
  end

  class ApproveChatJoinRequestPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property user_id : Int64

    def initialize(@chat_id, @user_id)
    end
  end

  class DeclineChatJoinRequestPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property user_id : Int64

    def initialize(@chat_id, @user_id)
    end
  end

  class SetChatPhotoPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property photo : InputFile

    def initialize(@chat_id, @photo)
    end
  end

  class DeleteChatPhotoPayload
    include JSON::Serializable

    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class SetChatTitlePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property title : String

    def initialize(@chat_id, @title)
    end
  end

  class SetChatDescriptionPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property description : String? = nil

    def initialize(@chat_id)
    end
  end

  class PinChatMessagePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_id : Int32
    property business_connection_id : String? = nil
    property disable_notification : Bool? = nil

    def initialize(@chat_id, @message_id)
    end
  end

  class UnpinChatMessagePayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property business_connection_id : String? = nil
    property message_id : Int32? = nil

    def initialize(@chat_id)
    end
  end

  class UnpinAllChatMessagesPayload
    include JSON::Serializable

    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class LeaveChatPayload
    include JSON::Serializable

    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class GetChatPayload
    include JSON::Serializable

    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class GetChatAdministratorsPayload
    include JSON::Serializable

    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class GetChatMemberCountPayload
    include JSON::Serializable

    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class GetChatMemberPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property user_id : Int64

    def initialize(@chat_id, @user_id)
    end
  end

  class SetChatStickerSetPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property sticker_set_name : String

    def initialize(@chat_id, @sticker_set_name)
    end
  end

  class DeleteChatStickerSetPayload
    include JSON::Serializable

    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class GetForumTopicIconStickersPayload
    include JSON::Serializable
  end

  class CreateForumTopicPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property name : String
    property icon_color : Int32? = nil
    property icon_custom_emoji_id : String? = nil

    def initialize(@chat_id, @name)
    end
  end

  class EditForumTopicPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_thread_id : Int32
    property name : String? = nil
    property icon_custom_emoji_id : String? = nil

    def initialize(@chat_id, @message_thread_id)
    end
  end

  class CloseForumTopicPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_thread_id : Int32

    def initialize(@chat_id, @message_thread_id)
    end
  end

  class ReopenForumTopicPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_thread_id : Int32

    def initialize(@chat_id, @message_thread_id)
    end
  end

  class DeleteForumTopicPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_thread_id : Int32

    def initialize(@chat_id, @message_thread_id)
    end
  end

  class UnpinAllForumTopicMessagesPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property message_thread_id : Int32

    def initialize(@chat_id, @message_thread_id)
    end
  end

  class EditGeneralForumTopicPayload
    include JSON::Serializable

    property chat_id : Int64 | String
    property name : String

    def initialize(@chat_id, @name)
    end
  end

  class CloseGeneralForumTopicPayload
    include JSON::Serializable
    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class ReopenGeneralForumTopicPayload
    include JSON::Serializable
    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class HideGeneralForumTopicPayload
    include JSON::Serializable
    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class UnhideGeneralForumTopicPayload
    include JSON::Serializable
    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class UnpinAllGeneralForumTopicMessagesPayload
    include JSON::Serializable
    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class AnswerCallbackQueryPayload
    include JSON::Serializable
    property callback_query_id : String
    property text : String? = nil
    property show_alert : Bool? = nil
    property url : String? = nil
    property cache_time : Int32? = nil

    def initialize(@callback_query_id)
    end
  end

  class GetUserChatBoostsPayload
    include JSON::Serializable
    property chat_id : Int64 | String
    property user_id : Int64

    def initialize(@chat_id, @user_id)
    end
  end

  class GetBusinessConnectionPayload
    include JSON::Serializable
    property business_connection_id : String

    def initialize(@business_connection_id)
    end
  end

  class SetMyCommandsPayload
    include JSON::Serializable
    property commands : Array(BotCommand)
    property scope : BotCommandScope? = nil
    property language_code : String? = nil

    def initialize(@commands)
    end
  end

  class DeleteMyCommandsPayload
    include JSON::Serializable
    property scope : BotCommandScope? = nil
    property language_code : String? = nil
  end

  class GetMyCommandsPayload
    include JSON::Serializable
    property scope : BotCommandScope? = nil
    property language_code : String? = nil
  end

  class SetMyNamePayload
    include JSON::Serializable
    property name : String? = nil
    property language_code : String? = nil
  end

  class GetMyNamePayload
    include JSON::Serializable
    property language_code : String? = nil
  end

  class SetMyDescriptionPayload
    include JSON::Serializable
    property description : String? = nil
    property language_code : String? = nil
  end

  class GetMyDescriptionPayload
    include JSON::Serializable
    property language_code : String? = nil
  end

  class SetMyShortDescriptionPayload
    include JSON::Serializable
    property short_description : String? = nil
    property language_code : String? = nil
  end

  class GetMyShortDescriptionPayload
    include JSON::Serializable
    property language_code : String? = nil
  end

  class SetChatMenuButtonPayload
    include JSON::Serializable
    property chat_id : Int64? = nil
    property menu_button : MenuButton? = nil
  end

  class GetChatMenuButtonPayload
    include JSON::Serializable
    property chat_id : Int64? = nil
  end

  class SetMyDefaultAdministratorRightsPayload
    include JSON::Serializable
    property rights : ChatAdministratorRights? = nil
    property for_channels : Bool? = nil
  end

  class GetMyDefaultAdministratorRightsPayload
    include JSON::Serializable
    property for_channels : Bool? = nil
  end

  class GetAvailableGiftsPayload
    include JSON::Serializable
  end

  class SendGiftPayload
    include JSON::Serializable
    property gift_id : String
    property user_id : Int64? = nil
    property chat_id : Int64 | String? = nil
    property pay_for_upgrade : Bool? = nil
    property text : String? = nil
    property text_parse_mode : String? = nil
    property text_entities : Array(MessageEntity)? = nil

    def initialize(@gift_id)
    end
  end

  class GiftPremiumSubscriptionPayload
    include JSON::Serializable
    property user_id : Int64
    property month_count : Int32
    property star_count : Int32
    property text : String? = nil
    property text_parse_mode : String? = nil
    property text_entities : Array(MessageEntity)? = nil

    def initialize(@user_id, @month_count, @star_count)
    end
  end

  class VerifyUserPayload
    include JSON::Serializable
    property user_id : Int64
    property custom_description : String? = nil

    def initialize(@user_id)
    end
  end

  class VerifyChatPayload
    include JSON::Serializable
    property chat_id : Int64 | String
    property custom_description : String? = nil

    def initialize(@chat_id)
    end
  end

  class RemoveUserVerificationPayload
    include JSON::Serializable
    property user_id : Int64

    def initialize(@user_id)
    end
  end

  class RemoveChatVerificationPayload
    include JSON::Serializable
    property chat_id : Int64 | String

    def initialize(@chat_id)
    end
  end

  class ReadBusinessMessagePayload
    include JSON::Serializable
    property business_connection_id : String
    property chat_id : Int64
    property message_id : Int32

    def initialize(@business_connection_id, @chat_id, @message_id)
    end
  end

  class DeleteBusinessMessagesPayload
    include JSON::Serializable
    property business_connection_id : String
    property message_ids : Array(Int32)

    def initialize(@business_connection_id, @message_ids)
    end
  end

  class SetBusinessAccountNamePayload
    include JSON::Serializable
    property business_connection_id : String
    property first_name : String
    property last_name : String? = nil

    def initialize(@business_connection_id, @first_name)
    end
  end

  class SetBusinessAccountUsernamePayload
    include JSON::Serializable
    property business_connection_id : String
    property username : String? = nil
  end

  class SetBusinessAccountBioPayload
    include JSON::Serializable
    property business_connection_id : String
    property bio : String? = nil
  end

  class SetBusinessAccountProfilePhotoPayload
    include JSON::Serializable
    property business_connection_id : String
    property photo : InputProfilePhoto
    property is_public : Bool? = nil

    def initialize(@business_connection_id, @photo)
    end
  end

  class RemoveBusinessAccountProfilePhotoPayload
    include JSON::Serializable
    property business_connection_id : String
    property is_public : Bool? = nil

    def initialize(@business_connection_id)
    end
  end

  class SetBusinessAccountGiftSettingsPayload
    include JSON::Serializable
    property business_connection_id : String
    property show_gift_button : Bool
    property accepted_gift_types : AcceptedGiftTypes

    def initialize(@business_connection_id, @show_gift_button, @accepted_gift_types)
    end
  end

  class GetBusinessAccountStarBalancePayload
    include JSON::Serializable
    property business_connection_id : String

    def initialize(@business_connection_id)
    end
  end

  class TransferBusinessAccountStarsPayload
    include JSON::Serializable
    property business_connection_id : String
    property star_count : Int32

    def initialize(@business_connection_id, @star_count)
    end
  end

  class GetBusinessAccountGiftsPayload
    include JSON::Serializable
    property business_connection_id : String
    property exclude_unsaved : Bool? = nil
    property exclude_saved : Bool? = nil
    property exclude_unlimited : Bool? = nil
    property exclude_limited : Bool? = nil
    property exclude_unique : Bool? = nil
    property sort_by_price : Bool? = nil
    property offset : String? = nil
    property limit : Int32? = nil

    def initialize(@business_connection_id)
    end
  end

  class ConvertGiftToStarsPayload
    include JSON::Serializable
    property business_connection_id : String
    property owned_gift_id : String

    def initialize(@business_connection_id, @owned_gift_id)
    end
  end

  class UpgradeGiftPayload
    include JSON::Serializable
    property business_connection_id : String
    property owned_gift_id : String
    property keep_original_details : Bool? = nil
    property star_count : Int32? = nil

    def initialize(@business_connection_id, @owned_gift_id)
    end
  end

  class TransferGiftPayload
    include JSON::Serializable
    property business_connection_id : String
    property owned_gift_id : String
    property new_owner_chat_id : Int64
    property star_count : Int32? = nil

    def initialize(@business_connection_id, @owned_gift_id, @new_owner_chat_id)
    end
  end

  class PostStoryPayload
    include JSON::Serializable
    property business_connection_id : String
    property content : InputStoryContent
    property active_period : Int32
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property areas : Array(StoryArea)? = nil
    property post_to_chat_page : Bool? = nil
    property protect_content : Bool? = nil

    def initialize(@business_connection_id, @content, @active_period)
    end
  end

  class EditStoryPayload
    include JSON::Serializable
    property business_connection_id : String
    property story_id : Int32
    property content : InputStoryContent
    property caption : String? = nil
    property parse_mode : String? = nil
    property caption_entities : Array(MessageEntity)? = nil
    property areas : Array(StoryArea)? = nil

    def initialize(@business_connection_id, @story_id, @content)
    end
  end

  class DeleteStoryPayload
    include JSON::Serializable
    property business_connection_id : String
    property story_id : Int32

    def initialize(@business_connection_id, @story_id)
    end
  end
end
