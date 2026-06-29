module Crgram
  class User
    include JSON::Serializable
    property id : Int64
    property is_bot : Bool
    property first_name : String
    property last_name : String?
    property username : String?
    property language_code : String?
    property is_premium : Bool?
    property added_to_attachment_menu : Bool?
    property can_join_groups : Bool?
    property can_read_all_group_messages : Bool?
    property supports_inline_queries : Bool?
    property can_connect_to_business : Bool?
    property has_main_web_app : Bool?
  end

  class Chat
    include JSON::Serializable
    property id : Int64
    property type : String
    property title : String?
    property username : String?
    property first_name : String?
    property last_name : String?
    property is_forum : Bool?
    property is_direct_messages : Bool?
  end

  class ChatFullInfo
    include JSON::Serializable
    property id : Int64
    property type : String
    property title : String?
    property username : String?
    property first_name : String?
    property last_name : String?
    property is_forum : Bool?
    property is_direct_messages : Bool?
    property accent_color_id : Int32
    property max_reaction_count : Int32
    property photo : ChatPhoto?
    property active_usernames : Array(String)?
    property birthdate : Birthdate?
    property business_intro : BusinessIntro?
    property business_location : BusinessLocation?
    property business_opening_hours : BusinessOpeningHours?
    property personal_chat : Chat?
    property parent_chat : Chat?
    property available_reactions : Array(ReactionType)?
    property background_custom_emoji_id : String?
    property profile_accent_color_id : Int32?
    property profile_background_custom_emoji_id : String?
    property emoji_status_custom_emoji_id : String?
    property emoji_status_expiration_date : Int32?
    property bio : String?
    property has_private_forwards : Bool?
    property has_restricted_voice_and_video_messages : Bool?
    property join_to_send_messages : Bool?
    property join_by_request : Bool?
    property description : String?
    property invite_link : String?
    property pinned_message : Message?
    property permissions : ChatPermissions?
    property accepted_gift_types : AcceptedGiftTypes
    property can_send_paid_media : Bool?
    property slow_mode_delay : Int32?
    property unrestrict_boost_count : Int32?
    property message_auto_delete_time : Int32?
    property has_aggressive_anti_spam_enabled : Bool?
    property has_hidden_members : Bool?
    property has_protected_content : Bool?
    property has_visible_history : Bool?
    property sticker_set_name : String?
    property can_set_sticker_set : Bool?
    property custom_emoji_sticker_set_name : String?
    property linked_chat_id : Int64?
    property location : ChatLocation?
  end

  class MessageId
    include JSON::Serializable
    property message_id : Int32
  end

  class InaccessibleMessage
    include JSON::Serializable
    property chat : Chat
    property message_id : Int32
    property date : Int32
  end

  alias MaybeInaccessibleMessage = Message | InaccessibleMessage

  class MessageEntity
    include JSON::Serializable
    property type : String
    property offset : Int32
    property length : Int32
    property url : String?
    property user : User?
    property language : String?
    property custom_emoji_id : String?
  end

  class TextQuote
    include JSON::Serializable
    property text : String
    property entities : Array(MessageEntity)?
    property position : Int32
    property is_manual : Bool?
  end

  class ExternalReplyInfo
    include JSON::Serializable
    property origin : MessageOrigin
    property chat : Chat?
    property message_id : Int32?
    property link_preview_options : LinkPreviewOptions?
    property animation : Animation?
    property audio : Audio?
    property document : Document?
    property paid_media : PaidMediaInfo?
    property photo : Array(PhotoSize)?
    property sticker : Sticker?
    property story : Story?
    property video : Video?
    property video_note : VideoNote?
    property voice : Voice?
    property has_media_spoiler : Bool?
    property checklist : Checklist?
    property contact : Contact?
    property dice : Dice?
    property game : Game?
    property giveaway : Giveaway?
    property giveaway_winners : GiveawayWinners?
    property invoice : Invoice?
    property location : Location?
    property poll : Poll?
    property venue : Venue?
  end

  class ReplyParameters
    include JSON::Serializable
    property message_id : Int32
    property chat_id : Int64 | String?
    property allow_sending_without_reply : Bool?
    property quote : String?
    property quote_parse_mode : String?
    property quote_entities : Array(MessageEntity)?
    property quote_position : Int32?
    property checklist_task_id : Int32?
  end

  alias MessageOrigin = MessageOriginUser | MessageOriginHiddenUser | MessageOriginChat | MessageOriginChannel

  class MessageOriginUser
    include JSON::Serializable
    property type : String
    property date : Int32
    property sender_user : User
  end

  class MessageOriginHiddenUser
    include JSON::Serializable
    property type : String
    property date : Int32
    property sender_user_name : String
  end

  class MessageOriginChat
    include JSON::Serializable
    property type : String
    property date : Int32
    property sender_chat : Chat
    property author_signature : String?
  end

  class MessageOriginChannel
    include JSON::Serializable
    property type : String
    property date : Int32
    property chat : Chat
    property message_id : Int32
    property author_signature : String?
  end

  class PhotoSize
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property width : Int32
    property height : Int32
    property file_size : Int32?
  end

  class Animation
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property width : Int32
    property height : Int32
    property duration : Int32
    property thumbnail : PhotoSize?
    property file_name : String?
    property mime_type : String?
    property file_size : Int64?
  end

  class Audio
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property duration : Int32
    property performer : String?
    property title : String?
    property file_name : String?
    property mime_type : String?
    property file_size : Int64?
    property thumbnail : PhotoSize?
  end

  class Document
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property thumbnail : PhotoSize?
    property file_name : String?
    property mime_type : String?
    property file_size : Int64?
  end

  class Story
    include JSON::Serializable
    property chat : Chat
    property id : Int32
  end

  class Video
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property width : Int32
    property height : Int32
    property duration : Int32
    property thumbnail : PhotoSize?
    property cover : Array(PhotoSize)?
    property start_timestamp : Int32?
    property file_name : String?
    property mime_type : String?
    property file_size : Int64?
  end

  class VideoNote
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property length : Int32
    property duration : Int32
    property thumbnail : PhotoSize?
    property file_size : Int32?
  end

  class Voice
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property duration : Int32
    property mime_type : String?
    property file_size : Int64?
  end

  class PaidMediaInfo
    include JSON::Serializable
    property star_count : Int32
    property paid_media : Array(PaidMedia)
  end

  alias PaidMedia = PaidMediaPreview | PaidMediaPhoto | PaidMediaVideo

  class PaidMediaPreview
    include JSON::Serializable
    property type : String
    property width : Int32?
    property height : Int32?
    property duration : Int32?
  end

  class PaidMediaPhoto
    include JSON::Serializable
    property type : String
    property photo : Array(PhotoSize)
  end

  class PaidMediaVideo
    include JSON::Serializable
    property type : String
    property video : Video
  end

  class Contact
    include JSON::Serializable
    property phone_number : String
    property first_name : String
    property last_name : String?
    property user_id : Int64?
    property vcard : String?
  end

  class Dice
    include JSON::Serializable
    property emoji : String
    property value : Int32
  end

  class PollOption
    include JSON::Serializable
    property text : String
    property text_entities : Array(MessageEntity)?
    property voter_count : Int32
  end

  class InputPollOption
    include JSON::Serializable
    property text : String
    property text_parse_mode : String?
    property text_entities : Array(MessageEntity)?
  end

  class ChecklistTask
    include JSON::Serializable
    property id : Int32
    property text : String
    property text_entities : Array(MessageEntity)?
    property completed_by_user : User?
    property completion_date : Int32?
  end

  class Checklist
    include JSON::Serializable
    property title : String
    property title_entities : Array(MessageEntity)?
    property tasks : Array(ChecklistTask)
    property others_can_add_tasks : Bool?
    property others_can_mark_tasks_as_done : Bool?
  end

  class InputChecklistTask
    include JSON::Serializable
    property id : Int32
    property text : String
    property parse_mode : String?
    property text_entities : Array(MessageEntity)?
  end

  class InputChecklist
    include JSON::Serializable
    property title : String
    property parse_mode : String?
    property title_entities : Array(MessageEntity)?
    property tasks : Array(InputChecklistTask)
    property others_can_add_tasks : Bool?
    property others_can_mark_tasks_as_done : Bool?
  end

  class ChecklistTasksDone
    include JSON::Serializable
    property checklist_message : Message?
    property marked_as_done_task_ids : Array(Int32)?
    property marked_as_not_done_task_ids : Array(Int32)?
  end

  class ChecklistTasksAdded
    include JSON::Serializable
    property checklist_message : Message?
    property tasks : Array(ChecklistTask)
  end

  class Location
    include JSON::Serializable
    property latitude : Float64
    property longitude : Float64
    property horizontal_accuracy : Float64?
    property live_period : Int32?
    property heading : Int32?
    property proximity_alert_radius : Int32?
  end

  class Venue
    include JSON::Serializable
    property location : Location
    property title : String
    property address : String
    property foursquare_id : String?
    property foursquare_type : String?
    property google_place_id : String?
    property google_place_type : String?
  end

  class WebAppData
    include JSON::Serializable
    property data : String
    property button_text : String
  end

  class ProximityAlertTriggered
    include JSON::Serializable
    property traveler : User
    property watcher : User
    property distance : Int32
  end

  class MessageAutoDeleteTimerChanged
    include JSON::Serializable
    property message_auto_delete_time : Int32
  end

  class ChatBoostAdded
    include JSON::Serializable
    property boost_count : Int32
  end

  alias BackgroundFill = BackgroundFillSolid | BackgroundFillGradient | BackgroundFillFreeformGradient

  class BackgroundFillSolid
    include JSON::Serializable
    property type : String
    property color : Int32
  end

  class BackgroundFillGradient
    include JSON::Serializable
    property type : String
    property top_color : Int32
    property bottom_color : Int32
    property rotation_angle : Int32
  end

  class BackgroundFillFreeformGradient
    include JSON::Serializable
    property type : String
    property colors : Array(Int32)
  end

  alias BackgroundType = BackgroundTypeFill | BackgroundTypeWallpaper | BackgroundTypePattern | BackgroundTypeChatTheme

  class BackgroundTypeFill
    include JSON::Serializable
    property type : String
    property fill : BackgroundFill
    property dark_theme_dimming : Int32
  end

  class BackgroundTypeWallpaper
    include JSON::Serializable
    property type : String
    property document : Document
    property dark_theme_dimming : Int32
    property is_blurred : Bool?
    property is_moving : Bool?
  end

  class BackgroundTypePattern
    include JSON::Serializable
    property type : String
    property document : Document
    property fill : BackgroundFill
    property intensity : Int32
    property is_inverted : Bool?
    property is_moving : Bool?
  end

  class BackgroundTypeChatTheme
    include JSON::Serializable
    property type : String
    property theme_name : String
  end

  class ChatBackground
    include JSON::Serializable
    property type : BackgroundType
  end

  class ForumTopicCreated
    include JSON::Serializable
    property name : String
    property icon_color : Int32
    property icon_custom_emoji_id : String?
  end

  class ForumTopicClosed
    include JSON::Serializable
  end

  class ForumTopicEdited
    include JSON::Serializable
    property name : String?
    property icon_custom_emoji_id : String?
  end

  class ForumTopicReopened
    include JSON::Serializable
  end

  class GeneralForumTopicHidden
    include JSON::Serializable
  end

  class GeneralForumTopicUnhidden
    include JSON::Serializable
  end

  class SharedUser
    include JSON::Serializable
    property user_id : Int64
    property first_name : String?
    property last_name : String?
    property username : String?
    property photo : Array(PhotoSize)?
  end

  class UsersShared
    include JSON::Serializable
    property request_id : Int32
    property users : Array(SharedUser)
  end

  class ChatShared
    include JSON::Serializable
    property request_id : Int32
    property chat_id : Int64
    property title : String?
    property username : String?
    property photo : Array(PhotoSize)?
  end

  class WriteAccessAllowed
    include JSON::Serializable
    property from_request : Bool?
    property web_app_name : String?
    property from_attachment_menu : Bool?
  end

  class VideoChatScheduled
    include JSON::Serializable
    property start_date : Int32
  end

  class VideoChatStarted
    include JSON::Serializable
  end

  class VideoChatEnded
    include JSON::Serializable
    property duration : Int32
  end

  class VideoChatParticipantsInvited
    include JSON::Serializable
    property users : Array(User)
  end

  class PaidMessagePriceChanged
    include JSON::Serializable
    property paid_message_star_count : Int32
  end

  class DirectMessagePriceChanged
    include JSON::Serializable
    property are_direct_messages_enabled : Bool
    property direct_message_star_count : Int32?
  end

  class SuggestedPostApproved
    include JSON::Serializable
    property suggested_post_message : Message?
    property price : SuggestedPostPrice?
    property send_date : Int32
  end

  class SuggestedPostApprovalFailed
    include JSON::Serializable
    property suggested_post_message : Message?
    property price : SuggestedPostPrice
  end

  class SuggestedPostDeclined
    include JSON::Serializable
    property suggested_post_message : Message?
    property comment : String?
  end

  class SuggestedPostPaid
    include JSON::Serializable
    property suggested_post_message : Message?
    property currency : String
    property amount : Int64?
    property star_amount : StarAmount?
  end

  class SuggestedPostRefunded
    include JSON::Serializable
    property suggested_post_message : Message?
    property reason : String
  end

  class GiveawayCreated
    include JSON::Serializable
    property prize_star_count : Int32?
  end

  class Giveaway
    include JSON::Serializable
    property chats : Array(Chat)
    property winners_selection_date : Int32
    property winner_count : Int32
    property only_new_members : Bool?
    property has_public_winners : Bool?
    property prize_description : String?
    property country_codes : Array(String)?
    property prize_star_count : Int32?
    property premium_subscription_month_count : Int32?
  end

  class GiveawayWinners
    include JSON::Serializable
    property chat : Chat
    property giveaway_message_id : Int32
    property winners_selection_date : Int32
    property winner_count : Int32
    property winners : Array(User)
    property additional_chat_count : Int32?
    property prize_star_count : Int32?
    property premium_subscription_month_count : Int32?
    property unclaimed_prize_count : Int32?
    property only_new_members : Bool?
    property was_refunded : Bool?
    property prize_description : String?
  end

  class GiveawayCompleted
    include JSON::Serializable
    property winner_count : Int32
    property unclaimed_prize_count : Int32?
    property giveaway_message : Message?
    property is_star_giveaway : Bool?
  end

  class LinkPreviewOptions
    include JSON::Serializable
    property is_disabled : Bool?
    property url : String?
    property prefer_small_media : Bool?
    property prefer_large_media : Bool?
    property show_above_text : Bool?
  end

  class SuggestedPostPrice
    include JSON::Serializable
    property currency : String
    property amount : Int64
  end

  class SuggestedPostInfo
    include JSON::Serializable
    property state : String
    property price : SuggestedPostPrice?
    property send_date : Int32?
  end

  class SuggestedPostParameters
    include JSON::Serializable
    property price : SuggestedPostPrice?
    property send_date : Int32?
  end

  class DirectMessagesTopic
    include JSON::Serializable
    property topic_id : Int64
    property user : User?
  end

  class UserProfilePhotos
    include JSON::Serializable
    property total_count : Int32
    property photos : Array(Array(PhotoSize))
  end

  class File
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property file_size : Int64?
    property file_path : String?
  end

  class WebAppInfo
    include JSON::Serializable
    property url : String
  end

  class ReplyKeyboardMarkup
    include JSON::Serializable
    property keyboard : Array(Array(KeyboardButton))
    property is_persistent : Bool?
    property resize_keyboard : Bool?
    property one_time_keyboard : Bool?
    property input_field_placeholder : String?
    property selective : Bool?
  end

  class KeyboardButton
    include JSON::Serializable
    property text : String
    property request_users : KeyboardButtonRequestUsers?
    property request_chat : KeyboardButtonRequestChat?
    property request_contact : Bool?
    property request_location : Bool?
    property request_poll : KeyboardButtonPollType?
    property web_app : WebAppInfo?
  end

  class KeyboardButtonRequestUsers
    include JSON::Serializable
    property request_id : Int32
    property user_is_bot : Bool?
    property user_is_premium : Bool?
    property max_quantity : Int32?
    property request_name : Bool?
    property request_username : Bool?
    property request_photo : Bool?
  end

  class KeyboardButtonRequestChat
    include JSON::Serializable
    property request_id : Int32
    property chat_is_channel : Bool
    property chat_is_forum : Bool?
    property chat_has_username : Bool?
    property chat_is_created : Bool?
    property user_administrator_rights : ChatAdministratorRights?
    property bot_administrator_rights : ChatAdministratorRights?
    property bot_is_member : Bool?
    property request_title : Bool?
    property request_username : Bool?
    property request_photo : Bool?
  end

  class KeyboardButtonPollType
    include JSON::Serializable
    property type : String?
  end

  class ReplyKeyboardRemove
    include JSON::Serializable
    property remove_keyboard : Bool
    property selective : Bool?
  end

  class InlineKeyboardMarkup
    include JSON::Serializable
    property inline_keyboard : Array(Array(InlineKeyboardButton))
  end

  class InlineKeyboardButton
    include JSON::Serializable
    property text : String
    property url : String?
    property callback_data : String?
    property web_app : WebAppInfo?
    property login_url : LoginUrl?
    property switch_inline_query : String?
    property switch_inline_query_current_chat : String?
    property switch_inline_query_chosen_chat : SwitchInlineQueryChosenChat?
    property copy_text : CopyTextButton?
    property callback_game : CallbackGame?
    property pay : Bool?
  end

  class LoginUrl
    include JSON::Serializable
    property url : String
    property forward_text : String?
    property bot_username : String?
    property request_write_access : Bool?
  end

  class SwitchInlineQueryChosenChat
    include JSON::Serializable
    property query : String?
    property allow_user_chats : Bool?
    property allow_bot_chats : Bool?
    property allow_group_chats : Bool?
    property allow_channel_chats : Bool?
  end

  class CopyTextButton
    include JSON::Serializable
    property text : String
  end

  class ForceReply
    include JSON::Serializable
    property force_reply : Bool
    property input_field_placeholder : String?
    property selective : Bool?
  end

  class ChatPhoto
    include JSON::Serializable
    property small_file_id : String
    property small_file_unique_id : String
    property big_file_id : String
    property big_file_unique_id : String
  end

  class ChatInviteLink
    include JSON::Serializable
    property invite_link : String
    property creator : User
    property creates_join_request : Bool
    property is_primary : Bool
    property is_revoked : Bool
    property name : String?
    property expire_date : Int32?
    property member_limit : Int32?
    property pending_join_request_count : Int32?
    property subscription_period : Int32?
    property subscription_price : Int32?
  end

  class ChatAdministratorRights
    include JSON::Serializable
    property is_anonymous : Bool
    property can_manage_chat : Bool
    property can_delete_messages : Bool
    property can_manage_video_chats : Bool
    property can_restrict_members : Bool
    property can_promote_members : Bool
    property can_change_info : Bool
    property can_invite_users : Bool
    property can_post_stories : Bool
    property can_edit_stories : Bool
    property can_delete_stories : Bool
    property can_post_messages : Bool?
    property can_edit_messages : Bool?
    property can_pin_messages : Bool?
    property can_manage_topics : Bool?
    property can_manage_direct_messages : Bool?
  end

  alias ChatMember = ChatMemberOwner | ChatMemberAdministrator | ChatMemberMember | ChatMemberRestricted | ChatMemberLeft | ChatMemberBanned

  class ChatMemberOwner
    include JSON::Serializable
    property status : String
    property user : User
    property is_anonymous : Bool
    property custom_title : String?
  end

  class ChatMemberAdministrator
    include JSON::Serializable
    property status : String
    property user : User
    property can_be_edited : Bool
    property is_anonymous : Bool
    property can_manage_chat : Bool
    property can_delete_messages : Bool
    property can_manage_video_chats : Bool
    property can_restrict_members : Bool
    property can_promote_members : Bool
    property can_change_info : Bool
    property can_invite_users : Bool
    property can_post_stories : Bool
    property can_edit_stories : Bool
    property can_delete_stories : Bool
    property can_post_messages : Bool?
    property can_edit_messages : Bool?
    property can_pin_messages : Bool?
    property can_manage_topics : Bool?
    property can_manage_direct_messages : Bool?
    property custom_title : String?
  end

  class ChatMemberMember
    include JSON::Serializable
    property status : String
    property user : User
    property until_date : Int32?
  end

  class ChatMemberRestricted
    include JSON::Serializable
    property status : String
    property user : User
    property is_member : Bool
    property can_send_messages : Bool
    property can_send_audios : Bool
    property can_send_documents : Bool
    property can_send_photos : Bool
    property can_send_videos : Bool
    property can_send_video_notes : Bool
    property can_send_voice_notes : Bool
    property can_send_polls : Bool
    property can_send_other_messages : Bool
    property can_add_web_page_previews : Bool
    property can_change_info : Bool
    property can_invite_users : Bool
    property can_pin_messages : Bool
    property can_manage_topics : Bool
    property until_date : Int32
  end

  class ChatMemberLeft
    include JSON::Serializable
    property status : String
    property user : User
  end

  class ChatMemberBanned
    include JSON::Serializable
    property status : String
    property user : User
    property until_date : Int32
  end

  class ChatPermissions
    include JSON::Serializable
    property can_send_messages : Bool?
    property can_send_audios : Bool?
    property can_send_documents : Bool?
    property can_send_photos : Bool?
    property can_send_videos : Bool?
    property can_send_video_notes : Bool?
    property can_send_voice_notes : Bool?
    property can_send_polls : Bool?
    property can_send_other_messages : Bool?
    property can_add_web_page_previews : Bool?
    property can_change_info : Bool?
    property can_invite_users : Bool?
    property can_pin_messages : Bool?
    property can_manage_topics : Bool?
  end

  class Birthdate
    include JSON::Serializable
    property day : Int32
    property month : Int32
    property year : Int32?
  end

  class BusinessIntro
    include JSON::Serializable
    property title : String?
    property message : String?
    property sticker : Sticker?
  end

  class BusinessLocation
    include JSON::Serializable
    property address : String
    property location : Location?
  end

  class BusinessOpeningHoursInterval
    include JSON::Serializable
    property opening_minute : Int32
    property closing_minute : Int32
  end

  class BusinessOpeningHours
    include JSON::Serializable
    property time_zone_name : String
    property opening_hours : Array(BusinessOpeningHoursInterval)
  end

  class StoryAreaPosition
    include JSON::Serializable
    property x_percentage : Float64
    property y_percentage : Float64
    property width_percentage : Float64
    property height_percentage : Float64
    property rotation_angle : Float64
    property corner_radius_percentage : Float64
  end

  class LocationAddress
    include JSON::Serializable
    property country_code : String
    property state : String?
    property city : String?
    property street : String?
  end

  alias StoryAreaType = StoryAreaTypeLocation | StoryAreaTypeSuggestedReaction | StoryAreaTypeLink | StoryAreaTypeWeather | StoryAreaTypeUniqueGift

  class StoryAreaTypeLocation
    include JSON::Serializable
    property type : String
    property latitude : Float64
    property longitude : Float64
    property address : LocationAddress?
  end

  class StoryAreaTypeSuggestedReaction
    include JSON::Serializable
    property type : String
    property reaction_type : ReactionType
    property is_dark : Bool?
    property is_flipped : Bool?
  end

  class StoryAreaTypeLink
    include JSON::Serializable
    property type : String
    property url : String
  end

  class StoryAreaTypeWeather
    include JSON::Serializable
    property type : String
    property temperature : Float64
    property emoji : String
    property background_color : Int32
  end

  class StoryAreaTypeUniqueGift
    include JSON::Serializable
    property type : String
    property name : String
  end

  class StoryArea
    include JSON::Serializable
    property position : StoryAreaPosition
    property type : StoryAreaType
  end

  class ChatLocation
    include JSON::Serializable
    property location : Location
    property address : String
  end

  alias ReactionType = ReactionTypeEmoji | ReactionTypeCustomEmoji | ReactionTypePaid

  class ReactionTypeEmoji
    include JSON::Serializable
    property type : String
    property emoji : String
  end

  class ReactionTypeCustomEmoji
    include JSON::Serializable
    property type : String
    property custom_emoji_id : String
  end

  class ReactionTypePaid
    include JSON::Serializable
    property type : String
  end

  class ReactionCount
    include JSON::Serializable
    property type : ReactionType
    property total_count : Int32
  end

  class ForumTopic
    include JSON::Serializable
    property message_thread_id : Int32
    property name : String
    property icon_color : Int32
    property icon_custom_emoji_id : String?
  end

  class Gift
    include JSON::Serializable
    property id : String
    property sticker : Sticker
    property star_count : Int32
    property upgrade_star_count : Int32?
    property total_count : Int32?
    property remaining_count : Int32?
    property publisher_chat : Chat?
  end

  class Gifts
    include JSON::Serializable
    property gifts : Array(Gift)
  end

  class UniqueGiftModel
    include JSON::Serializable
    property name : String
    property sticker : Sticker
    property rarity_per_mille : Int32
  end

  class UniqueGiftSymbol
    include JSON::Serializable
    property name : String
    property sticker : Sticker
    property rarity_per_mille : Int32
  end

  class UniqueGiftBackdropColors
    include JSON::Serializable
    property center_color : Int32
    property edge_color : Int32
    property symbol_color : Int32
    property text_color : Int32
  end

  class UniqueGiftBackdrop
    include JSON::Serializable
    property name : String
    property colors : UniqueGiftBackdropColors
    property rarity_per_mille : Int32
  end

  class UniqueGift
    include JSON::Serializable
    property base_name : String
    property name : String
    property number : Int32
    property model : UniqueGiftModel
    property symbol : UniqueGiftSymbol
    property backdrop : UniqueGiftBackdrop
    property publisher_chat : Chat?
  end

  class GiftInfo
    include JSON::Serializable
    property gift : Gift
    property owned_gift_id : String?
    property convert_star_count : Int32?
    property prepaid_upgrade_star_count : Int32?
    property can_be_upgraded : Bool?
    property text : String?
    property entities : Array(MessageEntity)?
    property is_private : Bool?
  end

  class UniqueGiftInfo
    include JSON::Serializable
    property gift : UniqueGift
    property origin : String
    property last_resale_star_count : Int32?
    property owned_gift_id : String?
    property transfer_star_count : Int32?
    property next_transfer_date : Int32?
  end

  alias OwnedGift = OwnedGiftRegular | OwnedGiftUnique

  class OwnedGiftRegular
    include JSON::Serializable
    property type : String
    property gift : Gift
    property owned_gift_id : String?
    property sender_user : User?
    property send_date : Int32
    property text : String?
    property entities : Array(MessageEntity)?
    property is_private : Bool?
    property is_saved : Bool?
    property can_be_upgraded : Bool?
    property was_refunded : Bool?
    property convert_star_count : Int32?
    property prepaid_upgrade_star_count : Int32?
  end

  class OwnedGiftUnique
    include JSON::Serializable
    property type : String
    property gift : UniqueGift
    property owned_gift_id : String?
    property sender_user : User?
    property send_date : Int32
    property is_saved : Bool?
    property can_be_transferred : Bool?
    property transfer_star_count : Int32?
    property next_transfer_date : Int32?
  end

  class OwnedGifts
    include JSON::Serializable
    property total_count : Int32
    property gifts : Array(OwnedGift)
    property next_offset : String?
  end

  class AcceptedGiftTypes
    include JSON::Serializable
    property unlimited_gifts : Bool
    property limited_gifts : Bool
    property unique_gifts : Bool
    property premium_subscription : Bool
  end

  class StarAmount
    include JSON::Serializable
    property amount : Int32
    property nanostar_amount : Int32?
  end

  class BotCommand
    include JSON::Serializable
    property command : String
    property description : String
  end

  alias BotCommandScope = BotCommandScopeDefault | BotCommandScopeAllPrivateChats | BotCommandScopeAllGroupChats | BotCommandScopeAllChatAdministrators | BotCommandScopeChat | BotCommandScopeChatAdministrators | BotCommandScopeChatMember

  class BotCommandScopeDefault
    include JSON::Serializable
    property type : String
  end

  class BotCommandScopeAllPrivateChats
    include JSON::Serializable
    property type : String
  end

  class BotCommandScopeAllGroupChats
    include JSON::Serializable
    property type : String
  end

  class BotCommandScopeAllChatAdministrators
    include JSON::Serializable
    property type : String
  end

  class BotCommandScopeChat
    include JSON::Serializable
    property type : String
    property chat_id : Int64 | String
  end

  class BotCommandScopeChatAdministrators
    include JSON::Serializable
    property type : String
    property chat_id : Int64 | String
  end

  class BotCommandScopeChatMember
    include JSON::Serializable
    property type : String
    property chat_id : Int64 | String
    property user_id : Int64
  end

  class BotName
    include JSON::Serializable
    property name : String
  end

  class BotDescription
    include JSON::Serializable
    property description : String
  end

  class BotShortDescription
    include JSON::Serializable
    property short_description : String
  end

  alias MenuButton = MenuButtonCommands | MenuButtonWebApp | MenuButtonDefault

  class MenuButtonCommands
    include JSON::Serializable
    property type : String
  end

  class MenuButtonWebApp
    include JSON::Serializable
    property type : String
    property text : String
    property web_app : WebAppInfo
  end

  class MenuButtonDefault
    include JSON::Serializable
    property type : String
  end

  alias ChatBoostSource = ChatBoostSourcePremium | ChatBoostSourceGiftCode | ChatBoostSourceGiveaway

  class ChatBoostSourcePremium
    include JSON::Serializable
    property source : String
    property user : User
  end

  class ChatBoostSourceGiftCode
    include JSON::Serializable
    property source : String
    property user : User
  end

  class ChatBoostSourceGiveaway
    include JSON::Serializable
    property source : String
    property giveaway_message_id : Int32
    property user : User?
    property prize_star_count : Int32?
    property is_unclaimed : Bool?
  end

  class ChatBoost
    include JSON::Serializable
    property boost_id : String
    property add_date : Int32
    property expiration_date : Int32
    property source : ChatBoostSource
  end

  class UserChatBoosts
    include JSON::Serializable
    property boosts : Array(ChatBoost)
  end

  class BusinessBotRights
    include JSON::Serializable
    property can_reply : Bool?
    property can_read_messages : Bool?
    property can_delete_sent_messages : Bool?
    property can_delete_all_messages : Bool?
    property can_edit_name : Bool?
    property can_edit_bio : Bool?
    property can_edit_profile_photo : Bool?
    property can_edit_username : Bool?
    property can_change_gift_settings : Bool?
    property can_view_gifts_and_stars : Bool?
    property can_convert_gifts_to_stars : Bool?
    property can_transfer_and_upgrade_gifts : Bool?
    property can_transfer_stars : Bool?
    property can_manage_stories : Bool?
  end

  class ResponseParameters
    include JSON::Serializable
    property migrate_to_chat_id : Int64?
    property retry_after : Int32?
  end

  alias InputMedia = InputMediaAnimation | InputMediaDocument | InputMediaAudio | InputMediaPhoto | InputMediaVideo

  class InputMediaPhoto
    include JSON::Serializable
    property type : String
    property media : String
    property caption : String?
    property parse_mode : String?
    property caption_entities : Array(MessageEntity)?
    property show_caption_above_media : Bool?
    property has_spoiler : Bool?
  end

  class InputMediaVideo
    include JSON::Serializable
    property type : String
    property media : String
    property thumbnail : String?
    property cover : String?
    property start_timestamp : Int32?
    property caption : String?
    property parse_mode : String?
    property caption_entities : Array(MessageEntity)?
    property show_caption_above_media : Bool?
    property width : Int32?
    property height : Int32?
    property duration : Int32?
    property supports_streaming : Bool?
    property has_spoiler : Bool?
  end

  class InputMediaAnimation
    include JSON::Serializable
    property type : String
    property media : String
    property thumbnail : String?
    property caption : String?
    property parse_mode : String?
    property caption_entities : Array(MessageEntity)?
    property show_caption_above_media : Bool?
    property width : Int32?
    property height : Int32?
    property duration : Int32?
    property has_spoiler : Bool?
  end

  class InputMediaAudio
    include JSON::Serializable
    property type : String
    property media : String
    property thumbnail : String?
    property caption : String?
    property parse_mode : String?
    property caption_entities : Array(MessageEntity)?
    property duration : Int32?
    property performer : String?
    property title : String?
  end

  class InputMediaDocument
    include JSON::Serializable
    property type : String
    property media : String
    property thumbnail : String?
    property caption : String?
    property parse_mode : String?
    property caption_entities : Array(MessageEntity)?
    property disable_content_type_detection : Bool?
  end

  class InputFile
    include JSON::Serializable
  end

  alias InputPaidMedia = InputPaidMediaPhoto | InputPaidMediaVideo

  class InputPaidMediaPhoto
    include JSON::Serializable
    property type : String
    property media : String
  end

  class InputPaidMediaVideo
    include JSON::Serializable
    property type : String
    property media : String
    property thumbnail : String?
    property cover : String?
    property start_timestamp : Int32?
    property width : Int32?
    property height : Int32?
    property duration : Int32?
    property supports_streaming : Bool?
  end

  alias InputProfilePhoto = InputProfilePhotoStatic | InputProfilePhotoAnimated

  class InputProfilePhotoStatic
    include JSON::Serializable
    property type : String
    property photo : String
  end

  class InputProfilePhotoAnimated
    include JSON::Serializable
    property type : String
    property animation : String
    property main_frame_timestamp : Float64?
  end

  alias InputStoryContent = InputStoryContentPhoto | InputStoryContentVideo

  class InputStoryContentPhoto
    include JSON::Serializable
    property type : String
    property photo : String
  end

  class InputStoryContentVideo
    include JSON::Serializable
    property type : String
    property video : String
    property duration : Float64?
    property cover_frame_timestamp : Float64?
    property is_animation : Bool?
  end

  class StickerSet
    include JSON::Serializable

    property name : String
    property title : String
    property sticker_type : String
    property stickers : Array(Sticker)
    property thumbnail : PhotoSize? = nil
  end

  class InputSticker
    include JSON::Serializable

    property sticker : String
    property format : String
    property emoji_list : Array(String)
    property mask_position : MaskPosition? = nil
    property keywords : Array(String)? = nil
  end

  class Sticker
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property type : String
    property width : Int32
    property height : Int32
    property is_animated : Bool
    property is_video : Bool
    property thumbnail : PhotoSize?
    property emoji : String?
    property set_name : String?
    property premium_animation : File?
    property mask_position : MaskPosition?
    property custom_emoji_id : String?
    property needs_repainting : Bool?
    property file_size : Int32?
  end

  class MaskPosition
    include JSON::Serializable
    property point : String
    property x_shift : Float64
    property y_shift : Float64
    property scale : Float64
  end

  class Game
    include JSON::Serializable
    property title : String
    property description : String
    property photo : Array(PhotoSize)
    property text : String?
    property text_entities : Array(MessageEntity)?
    property animation : Animation?
  end

  class CallbackGame
    include JSON::Serializable
  end

  class Invoice
    include JSON::Serializable
    property title : String
    property description : String
    property start_parameter : String
    property currency : String
    property total_amount : Int32
  end

  class SuccessfulPayment
    include JSON::Serializable
    property currency : String
    property total_amount : Int32
    property invoice_payload : String
    property shipping_option_id : String?
    property order_info : OrderInfo?
    property telegram_payment_charge_id : String
    property provider_payment_charge_id : String
  end

  class RefundedPayment
    include JSON::Serializable
    property currency : String
    property total_amount : Int32
    property invoice_payload : String
    property telegram_payment_charge_id : String
    property provider_payment_charge_id : String?
  end

  class OrderInfo
    include JSON::Serializable
    property name : String?
    property phone_number : String?
    property email : String?
    property shipping_address : ShippingAddress?
  end

  class ShippingAddress
    include JSON::Serializable
    property country_code : String
    property state : String
    property city : String
    property street_line1 : String
    property street_line2 : String
    property post_code : String
  end

  class PassportData
    include JSON::Serializable
    property data : Array(EncryptedPassportElement)
    property credentials : EncryptedCredentials
  end

  class EncryptedPassportElement
    include JSON::Serializable
    property type : String
    property data : String?
    property phone_number : String?
    property email : String?
    property files : Array(PassportFile)?
    property front_side : PassportFile?
    property reverse_side : PassportFile?
    property selfie : PassportFile?
    property translation : Array(PassportFile)?
    property hash : String
  end

  class EncryptedCredentials
    include JSON::Serializable
    property data : String
    property hash : String
    property secret : String
  end

  class PassportFile
    include JSON::Serializable
    property file_id : String
    property file_unique_id : String
    property file_size : Int32
    property file_date : Int32
  end
end
