module Crgram
  class Message
    include JSON::Serializable
    property message_id : Int32
    property message_thread_id : Int32?
    property direct_messages_topic : DirectMessagesTopic?
    property from : User?
    property sender_chat : Chat?
    property sender_boost_count : Int32?
    property sender_business_bot : User?
    property date : Int32
    property business_connection_id : String?
    property chat : Chat
    property forward_origin : MessageOrigin?
    property is_topic_message : Bool?
    property is_automatic_forward : Bool?
    property reply_to_message : Message?
    property external_reply : ExternalReplyInfo?
    property quote : TextQuote?
    property reply_to_story : Story?
    property reply_to_checklist_task_id : Int32?
    property via_bot : User?
    property edit_date : Int32?
    property has_protected_content : Bool?
    property is_from_offline : Bool?
    property is_paid_post : Bool?
    property media_group_id : String?
    property author_signature : String?
    property paid_star_count : Int32?
    property text : String?
    property entities : Array(MessageEntity)?
    property link_preview_options : LinkPreviewOptions?
    property suggested_post_info : SuggestedPostInfo?
    property effect_id : String?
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
    property caption : String?
    property caption_entities : Array(MessageEntity)?
    property show_caption_above_media : Bool?
    property has_media_spoiler : Bool?
    property checklist : Checklist?
    property contact : Contact?
    property dice : Dice?
    property game : Game?
    property poll : Poll?
    property venue : Venue?
    property location : Location?
    property new_chat_members : Array(User)?
    property left_chat_member : User?
    property new_chat_title : String?
    property new_chat_photo : Array(PhotoSize)?
    property delete_chat_photo : Bool?
    property group_chat_created : Bool?
    property supergroup_chat_created : Bool?
    property channel_chat_created : Bool?
    property message_auto_delete_timer_changed : MessageAutoDeleteTimerChanged?
    property migrate_to_chat_id : Int64?
    property migrate_from_chat_id : Int64?
    property pinned_message : MaybeInaccessibleMessage?
    property invoice : Invoice?
    property successful_payment : SuccessfulPayment?
    property refunded_payment : RefundedPayment?
    property users_shared : UsersShared?
    property chat_shared : ChatShared?
    property gift : GiftInfo?
    property unique_gift : UniqueGiftInfo?
    property connected_website : String?
    property write_access_allowed : WriteAccessAllowed?
    property passport_data : PassportData?
    property proximity_alert_triggered : ProximityAlertTriggered?
    property boost_added : ChatBoostAdded?
    property chat_background_set : ChatBackground?
    property checklist_tasks_done : ChecklistTasksDone?
    property checklist_tasks_added : ChecklistTasksAdded?
    property direct_message_price_changed : DirectMessagePriceChanged?
    property forum_topic_created : ForumTopicCreated?
    property forum_topic_edited : ForumTopicEdited?
    property forum_topic_closed : ForumTopicClosed?
    property forum_topic_reopened : ForumTopicReopened?
    property general_forum_topic_hidden : GeneralForumTopicHidden?
    property general_forum_topic_unhidden : GeneralForumTopicUnhidden?
    property giveaway_created : GiveawayCreated?
    property giveaway : Giveaway?
    property giveaway_winners : GiveawayWinners?
    property giveaway_completed : GiveawayCompleted?
    property paid_message_price_changed : PaidMessagePriceChanged?
    property suggested_post_approved : SuggestedPostApproved?
    property suggested_post_approval_failed : SuggestedPostApprovalFailed?
    property suggested_post_declined : SuggestedPostDeclined?
    property suggested_post_paid : SuggestedPostPaid?
    property suggested_post_refunded : SuggestedPostRefunded?
    property video_chat_scheduled : VideoChatScheduled?
    property video_chat_started : VideoChatStarted?
    property video_chat_ended : VideoChatEnded?
    property video_chat_participants_invited : VideoChatParticipantsInvited?
    property web_app_data : WebAppData?
    property reply_markup : InlineKeyboardMarkup?
  end

  class BusinessConnection
    include JSON::Serializable
    property id : String
    property user : User
    property user_chat_id : Int64
    property date : Int32
    property rights : BusinessBotRights?
    property is_enabled : Bool
  end

  class BusinessMessagesDeleted
    include JSON::Serializable
    property business_connection_id : String
    property chat : Chat
    property message_ids : Array(Int32)
  end

  class MessageReactionUpdated
    include JSON::Serializable
    property chat : Chat
    property message_id : Int32
    property user : User?
    property actor_chat : Chat?
    property date : Int32
    property old_reaction : Array(ReactionType)
    property new_reaction : Array(ReactionType)
  end

  class MessageReactionCountUpdated
    include JSON::Serializable
    property chat : Chat
    property message_id : Int32
    property date : Int32
    property reactions : Array(ReactionCount)
  end

  class InlineQuery
    include JSON::Serializable
    property id : String
    property from : User
    property query : String
    property offset : String
    property chat_type : String?
    property location : Location?
  end

  class ChosenInlineResult
    include JSON::Serializable
    property result_id : String
    property from : User
    property location : Location?
    property inline_message_id : String?
    property query : String
  end

  class CallbackQuery
    include JSON::Serializable
    property id : String
    property from : User
    property message : MaybeInaccessibleMessage?
    property inline_message_id : String?
    property chat_instance : String
    property data : String?
    property game_short_name : String?
  end

  class ShippingQuery
    include JSON::Serializable
    property id : String
    property from : User
    property invoice_payload : String
    property shipping_address : ShippingAddress
  end

  class PreCheckoutQuery
    include JSON::Serializable
    property id : String
    property from : User
    property currency : String
    property total_amount : Int32
    property invoice_payload : String
    property shipping_option_id : String?
    property order_info : OrderInfo?
  end

  class PaidMediaPurchased
    include JSON::Serializable
    property from : User
    property paid_media_payload : String
  end

  class Poll
    include JSON::Serializable
    property id : String
    property question : String
    property question_entities : Array(MessageEntity)?
    property options : Array(PollOption)
    property total_voter_count : Int32
    property is_closed : Bool
    property is_anonymous : Bool
    property type : String
    property allows_multiple_answers : Bool
    property correct_option_id : Int32?
    property explanation : String?
    property explanation_entities : Array(MessageEntity)?
    property open_period : Int32?
    property close_date : Int32?
  end

  class PollAnswer
    include JSON::Serializable
    property poll_id : String
    property voter_chat : Chat?
    property user : User?
    property option_ids : Array(Int32)
  end

  class ChatMemberUpdated
    include JSON::Serializable
    property chat : Chat
    property from : User
    property date : Int32
    property old_chat_member : ChatMember
    property new_chat_member : ChatMember
    property invite_link : ChatInviteLink?
    property via_join_request : Bool?
    property via_chat_folder_invite_link : Bool?
  end

  class ChatJoinRequest
    include JSON::Serializable
    property chat : Chat
    property from : User
    property user_chat_id : Int64
    property date : Int32
    property bio : String?
    property invite_link : ChatInviteLink?
  end

  class ChatBoostUpdated
    include JSON::Serializable
    property chat : Chat
    property boost : ChatBoost
  end

  class ChatBoostRemoved
    include JSON::Serializable
    property chat : Chat
    property boost_id : String
    property remove_date : Int32
    property source : ChatBoostSource
  end

  class Update
    include JSON::Serializable
    property update_id : Int32

    property message : Message?
    property edited_message : Message?
    property channel_post : Message?
    property edited_channel_post : Message?
    property business_connection : BusinessConnection?
    property business_message : Message?
    property edited_business_message : Message?
    property deleted_business_messages : BusinessMessagesDeleted?
    property message_reaction : MessageReactionUpdated?
    property message_reaction_count : MessageReactionCountUpdated?
    property inline_query : InlineQuery?
    property chosen_inline_result : ChosenInlineResult?
    property callback_query : CallbackQuery?
    property shipping_query : ShippingQuery?
    property pre_checkout_query : PreCheckoutQuery?
    property purchased_paid_media : PaidMediaPurchased?
    property poll : Poll?
    property poll_answer : PollAnswer?
    property my_chat_member : ChatMemberUpdated?
    property chat_member : ChatMemberUpdated?
    property chat_join_request : ChatJoinRequest?
    property chat_boost : ChatBoostUpdated?
    property removed_chat_boost : ChatBoostRemoved?
  end
end
