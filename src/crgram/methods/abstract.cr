module Crgram
  abstract class AbstractBot
    # Updates
    abstract def get_updates(
      offset : Int32? = nil,
      limit : Int32? = nil,
      timeout : Int32? = nil,
      allowed_updates : Array(String)? = nil,
    ) : Array(Update)

    # Webhook
    abstract def set_webhook(payload : SetWebhookPayload) : Bool
    abstract def delete_webhook(payload : DeleteWebhookPayload? = nil) : Bool
    abstract def get_webhook_info : WebhookInfo

    # Bot & Session Management
    abstract def get_me : User
    abstract def log_out : Bool
    abstract def close : Bool

    # Sending messages / media
    abstract def send_message(payload : SendMessagePayload) : Message
    abstract def forward_message(payload : ForwardMessagePayload) : Message
    abstract def forward_messages(payload : ForwardMessagesPayload) : Array(MessageId)
    abstract def copy_message(payload : CopyMessagePayload) : MessageId
    abstract def copy_messages(payload : CopyMessagesPayload) : Array(MessageId)

    abstract def send_photo(payload : SendPhotoPayload) : Message
    abstract def send_audio(payload : SendAudioPayload) : Message
    abstract def send_document(payload : SendDocumentPayload) : Message
    abstract def send_video(payload : SendVideoPayload) : Message
    abstract def send_animation(payload : SendAnimationPayload) : Message
    abstract def send_voice(payload : SendVoicePayload) : Message
    abstract def send_video_note(payload : SendVideoNotePayload) : Message
    abstract def send_paid_media(payload : SendPaidMediaPayload) : Message
    abstract def send_media_group(payload : SendMediaGroupPayload) : Array(Message)

    abstract def send_location(payload : SendLocationPayload) : Message
    abstract def send_venue(payload : SendVenuePayload) : Message
    abstract def send_contact(payload : SendContactPayload) : Message
    abstract def send_poll(payload : SendPollPayload) : Message
    abstract def send_checklist(payload : SendChecklistPayload) : Message
    abstract def send_dice(payload : SendDicePayload) : Message
    abstract def send_chat_action(payload : SendChatActionPayload) : Bool
    abstract def set_message_reaction(payload : SetMessageReactionPayload) : Bool

    # User & Profile
    abstract def get_user_profile_photos(payload : GetUserProfilePhotosPayload) : UserProfilePhotos
    abstract def set_user_emoji_status(payload : SetUserEmojiStatusPayload) : Bool

    # File Handling
    abstract def get_file(payload : GetFilePayload) : Crgram::File

    # Chat / Group Management
    abstract def ban_chat_member(payload : BanChatMemberPayload) : Bool
    abstract def unban_chat_member(payload : UnbanChatMemberPayload) : Bool
    abstract def restrict_chat_member(payload : RestrictChatMemberPayload) : Bool
    abstract def promote_chat_member(payload : PromoteChatMemberPayload) : Bool
    abstract def set_chat_administrator_custom_title(payload : SetChatAdministratorCustomTitlePayload) : Bool
    abstract def ban_chat_sender_chat(payload : BanChatSenderChatPayload) : Bool
    abstract def unban_chat_sender_chat(payload : UnbanChatSenderChatPayload) : Bool
    abstract def set_chat_permissions(payload : SetChatPermissionsPayload) : Bool

    abstract def export_chat_invite_link(payload : ExportChatInviteLinkPayload) : String
    abstract def create_chat_invite_link(payload : CreateChatInviteLinkPayload) : ChatInviteLink
    abstract def edit_chat_invite_link(payload : EditChatInviteLinkPayload) : ChatInviteLink
    abstract def create_chat_subscription_invite_link(payload : CreateChatSubscriptionInviteLinkPayload) : ChatInviteLink
    abstract def edit_chat_subscription_invite_link(payload : EditChatSubscriptionInviteLinkPayload) : ChatInviteLink
    abstract def revoke_chat_invite_link(payload : RevokeChatInviteLinkPayload) : ChatInviteLink

    abstract def approve_chat_join_request(payload : ApproveChatJoinRequestPayload) : Bool
    abstract def decline_chat_join_request(payload : DeclineChatJoinRequestPayload) : Bool

    abstract def set_chat_photo(payload : SetChatPhotoPayload) : Bool
    abstract def delete_chat_photo(payload : DeleteChatPhotoPayload) : Bool
    abstract def set_chat_title(payload : SetChatTitlePayload) : Bool
    abstract def set_chat_description(payload : SetChatDescriptionPayload) : Bool

    abstract def pin_chat_message(payload : PinChatMessagePayload) : Bool
    abstract def unpin_chat_message(payload : UnpinChatMessagePayload) : Bool
    abstract def unpin_all_chat_messages(payload : UnpinAllChatMessagesPayload) : Bool
    abstract def leave_chat(payload : LeaveChatPayload) : Bool

    abstract def get_chat(payload : GetChatPayload) : ChatFullInfo
    abstract def get_chat_administrators(payload : GetChatAdministratorsPayload) : Array(ChatMember)
    abstract def get_chat_member_count(payload : GetChatMemberCountPayload) : Int32
    abstract def get_chat_member(payload : GetChatMemberPayload) : ChatMember

    abstract def set_chat_sticker_set(payload : SetChatStickerSetPayload) : Bool
    abstract def delete_chat_sticker_set(payload : DeleteChatStickerSetPayload) : Bool

    # Forum / Topic Management
    abstract def get_forum_topic_icon_stickers : Array(Sticker)
    abstract def create_forum_topic(payload : CreateForumTopicPayload) : ForumTopic
    abstract def edit_forum_topic(payload : EditForumTopicPayload) : Bool
    abstract def close_forum_topic(payload : CloseForumTopicPayload) : Bool
    abstract def reopen_forum_topic(payload : ReopenForumTopicPayload) : Bool
    abstract def delete_forum_topic(payload : DeleteForumTopicPayload) : Bool
    abstract def unpin_all_forum_topic_messages(payload : UnpinAllForumTopicMessagesPayload) : Bool

    abstract def edit_general_forum_topic(payload : EditGeneralForumTopicPayload) : Bool
    abstract def close_general_forum_topic(payload : CloseGeneralForumTopicPayload) : Bool
    abstract def reopen_general_forum_topic(payload : ReopenGeneralForumTopicPayload) : Bool
    abstract def hide_general_forum_topic(payload : HideGeneralForumTopicPayload) : Bool
    abstract def unhide_general_forum_topic(payload : UnhideGeneralForumTopicPayload) : Bool
    abstract def unpin_all_general_forum_topic_messages(payload : UnpinAllGeneralForumTopicMessagesPayload) : Bool

    # Callback Queries
    abstract def answer_callback_query(payload : AnswerCallbackQueryPayload) : Bool

    # Boosts / Business connections
    abstract def get_user_chat_boosts(payload : GetUserChatBoostsPayload) : UserChatBoosts
    abstract def get_business_connection(payload : GetBusinessConnectionPayload) : BusinessConnection

    # User & Bot Configuration
    abstract def set_my_commands(payload : SetMyCommandsPayload) : Bool
    abstract def delete_my_commands(payload : DeleteMyCommandsPayload) : Bool
    abstract def get_my_commands(payload : GetMyCommandsPayload) : Array(BotCommand)

    abstract def set_my_name(payload : SetMyNamePayload) : Bool
    abstract def get_my_name(payload : GetMyNamePayload) : BotName

    abstract def set_my_description(payload : SetMyDescriptionPayload) : Bool
    abstract def get_my_description(payload : GetMyDescriptionPayload) : BotDescription

    abstract def set_my_short_description(payload : SetMyShortDescriptionPayload) : Bool
    abstract def get_my_short_description(payload : GetMyShortDescriptionPayload) : BotShortDescription

    abstract def set_chat_menu_button(payload : SetChatMenuButtonPayload) : Bool
    abstract def get_chat_menu_button(payload : GetChatMenuButtonPayload) : MenuButton

    abstract def set_my_default_administrator_rights(payload : SetMyDefaultAdministratorRightsPayload) : Bool
    abstract def get_my_default_administrator_rights(payload : GetMyDefaultAdministratorRightsPayload) : ChatAdministratorRights

    # User / Chat Verification
    abstract def verify_user(payload : VerifyUserPayload) : Bool
    abstract def verify_chat(payload : VerifyChatPayload) : Bool

    abstract def remove_user_verification(payload : RemoveUserVerificationPayload) : Bool
    abstract def remove_chat_verification(payload : RemoveChatVerificationPayload) : Bool

    # Business Account Settings / Messages
    abstract def read_business_message(payload : ReadBusinessMessagePayload) : Bool
    abstract def delete_business_messages(payload : DeleteBusinessMessagesPayload) : Bool
    abstract def set_business_account_name(payload : SetBusinessAccountNamePayload) : Bool
    abstract def set_business_account_username(payload : SetBusinessAccountUsernamePayload) : Bool
    abstract def set_business_account_bio(payload : SetBusinessAccountBioPayload) : Bool
    abstract def set_business_account_profile_photo(payload : SetBusinessAccountProfilePhotoPayload) : Bool
    abstract def remove_business_account_profile_photo(payload : RemoveBusinessAccountProfilePhotoPayload) : Bool
    abstract def set_business_account_gift_settings(payload : SetBusinessAccountGiftSettingsPayload) : Bool

    # Gifts & Premium Subscriptions
    abstract def get_available_gifts : Gifts
    abstract def send_gift(payload : SendGiftPayload) : Bool
    abstract def gift_premium_subscription(payload : GiftPremiumSubscriptionPayload) : Bool
    abstract def get_business_account_star_balance(payload : GetBusinessAccountStarBalancePayload) : StarAmount
    abstract def transfer_business_account_stars(payload : TransferBusinessAccountStarsPayload) : Bool
    abstract def get_business_account_gifts(payload : GetBusinessAccountGiftsPayload) : OwnedGifts
    abstract def convert_gift_to_stars(payload : ConvertGiftToStarsPayload) : Bool
    abstract def upgrade_gift(payload : UpgradeGiftPayload) : Bool
    abstract def transfer_gift(payload : TransferGiftPayload) : Bool

    # Stories
    abstract def post_story(payload : PostStoryPayload) : Story
    abstract def edit_story(payload : EditStoryPayload) : Story
    abstract def delete_story(payload : DeleteStoryPayload) : Bool

    # Updating messages
    abstract def edit_message_text(payload : EditMessageTextPayload) : (Message | Bool)
    abstract def edit_message_caption(payload : EditMessageCaptionPayload) : (Message | Bool)
    abstract def edit_message_media(payload : EditMessageMediaPayload) : (Message | Bool)
    abstract def edit_message_live_location(payload : EditMessageLiveLocationPayload) : (Message | Bool)
    abstract def stop_message_live_location(payload : StopMessageLiveLocationPayload) : (Message | Bool)
    abstract def edit_message_checklist(payload : EditMessageChecklistPayload) : Message
    abstract def edit_message_reply_markup(payload : EditMessageReplyMarkupPayload) : (Message | Bool)
    abstract def stop_poll(payload : StopPollPayload) : Poll
    abstract def approve_suggested_post(payload : ApproveSuggestedPostPayload) : Bool
    abstract def decline_suggested_post(payload : DeclineSuggestedPostPayload) : Bool
    abstract def delete_message(payload : DeleteMessagePayload) : Bool
    abstract def delete_messages(payload : DeleteMessagesPayload) : Bool

    # Stickers
    abstract def send_sticker(payload : SendStickerPayload) : Message
    abstract def get_sticker_set(payload : GetStickerSetPayload) : StickerSet
    abstract def get_custom_emoji_stickers(payload : GetCustomEmojiStickersPayload) : Array(Sticker)
    abstract def upload_sticker_file(payload : UploadStickerFilePayload) : File
    abstract def create_new_sticker_set(payload : CreateNewStickerSetPayload) : Bool
    abstract def add_sticker_to_set(payload : AddStickerToSetPayload) : Bool
    abstract def set_sticker_position_in_set(payload : SetStickerPositionInSetPayload) : Bool
    abstract def delete_sticker_from_set(payload : DeleteStickerFromSetPayload) : Bool
    abstract def replace_sticker_in_set(payload : ReplaceStickerInSetPayload) : Bool
    abstract def set_sticker_emoji_list(payload : SetStickerEmojiListPayload) : Bool
    abstract def set_sticker_keywords(payload : SetStickerKeywordsPayload) : Bool
    abstract def set_sticker_mask_position(payload : SetStickerMaskPositionPayload) : Bool
    abstract def set_sticker_set_title(payload : SetStickerSetTitlePayload) : Bool
    abstract def set_sticker_set_thumbnail(payload : SetStickerSetThumbnailPayload) : Bool
    abstract def set_custom_emoji_sticker_set_thumbnail(payload : SetCustomEmojiStickerSetThumbnailPayload) : Bool
    abstract def delete_sticker_set(payload : DeleteStickerSetPayload) : Bool

    # inline
    abstract def answer_inline_query(payload : AnswerInlineQueryPayload) : Bool
    abstract def answer_web_app_query(payload : AnswerWebAppQueryPayload) : SentWebAppMessage
    abstract def save_prepared_inline_message(payload : SavePreparedInlineMessagePayload) : PreparedInlineMessage
  end
end
