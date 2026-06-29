module Crgram::Core::Methods
  JSON_CONTENT_HEADER = HTTP::Headers{
    "Content-Type" => "application/json",
  }

  # TODO : verify
  def get_updates(
    offset : Int32? = nil,
    limit : Int32? = nil,
    timeout : Int32? = nil,
    allowed_updates : Array(String)? = nil,
  ) : Array(Update)
    payload = GetUpdatesPayload.new(offset, limit, timeout, allowed_updates)
    res = @client.post(BotAPI::GET_UPDATES, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Array(Update)).from_json(res.body)

    if data.ok
      data.result || [] of Update
    else
      puts "Error #{data.error_code}: #{data.description}"
      [] of Update
    end
  end

  def set_webhook(payload : SetWebhookPayload) : Bool
    res = @client.post(BotAPI::SET_WEBHOOK, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_webhook(payload : DeleteWebhookPayload? = nil) : Bool
    body = payload ? payload.to_json : nil
    res = @client.post(BotAPI::DELETE_WEBHOOK, JSON_CONTENT_HEADER, body)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_webhook_info : WebhookInfo
    res = @client.get(BotAPI::GET_WEBHOOK_INFO)
    data = Response(WebhookInfo).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_me : User
    res = client.get(BotAPI::GET_ME)
    data = Response(User).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def log_out : Bool
    res = client.post(BotAPI::LOG_OUT, nil, nil)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def close : Bool
    res = client.post(BotAPI::CLOSE, nil, nil)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_message(payload : SendMessagePayload) : Message
    res = client.post(BotAPI::SEND_MESSAGE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def forward_message(payload : ForwardMessagePayload) : Message
    res = client.post(BotAPI::FORWARD_MESSAGE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def forward_messages(payload : ForwardMessagesPayload) : Array(MessageId)
    res = client.post(BotAPI::FORWARD_MESSAGES, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Array(MessageId)).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def copy_message(payload : CopyMessagePayload) : MessageId
    res = client.post(BotAPI::COPY_MESSAGE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(MessageId).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def copy_messages(payload : CopyMessagesPayload) : Array(MessageId)
    res = client.post(BotAPI::COPY_MESSAGES, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Array(MessageId)).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_photo(payload : SendPhotoPayload) : Message
    res = client.post(BotAPI::SEND_PHOTO, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_audio(payload : SendAudioPayload) : Message
    res = client.post(BotAPI::SEND_AUDIO, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_document(payload : SendDocumentPayload) : Message
    res = client.post(BotAPI::SEND_DOCUMENT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_video(payload : SendVideoPayload) : Message
    res = client.post(BotAPI::SEND_VIDEO, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_animation(payload : SendAnimationPayload) : Message
    res = client.post(BotAPI::SEND_ANIMATION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_voice(payload : SendVoicePayload) : Message
    res = client.post(BotAPI::SEND_VOICE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_video_note(payload : SendVideoNotePayload) : Message
    res = client.post(BotAPI::SEND_VIDEO_NOTE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_paid_media(payload : SendPaidMediaPayload) : Message
    res = client.post(BotAPI::SEND_PAID_MEDIA, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_media_group(payload : SendMediaGroupPayload) : Array(Message)
    res = client.post(BotAPI::SEND_MEDIA_GROUP, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_location(payload : SendLocationPayload) : Message
    res = client.post(BotAPI::SEND_LOCATION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_venue(payload : SendVenuePayload) : Message
    res = client.post(BotAPI::SEND_VENUE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_contact(payload : SendContactPayload) : Message
    res = client.post(BotAPI::SEND_CONTACT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_poll(payload : SendPollPayload) : Message
    res = client.post(BotAPI::SEND_POLL, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_checklist(payload : SendChecklistPayload) : Message
    res = client.post(BotAPI::SEND_CHECKLIST, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_dice(payload : SendDicePayload) : Message
    res = client.post(BotAPI::SEND_DICE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_chat_action(payload : SendChatActionPayload) : Bool
    res = client.post(BotAPI::SEND_CHAT_ACTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_message_reaction(payload : SetMessageReactionPayload) : Bool
    res = client.post(BotAPI::SEND_MESSAGE_REACTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_user_profile_photos(payload : GetUserProfilePhotosPayload) : UserProfilePhotos
    res = client.post(BotAPI::GET_USER_PROFILE_PHOTOS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(UserProfilePhotos).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_user_emoji_status(payload : SetUserEmojiStatusPayload) : Bool
    res = client.post(BotAPI::SET_USER_EMOJI_STATUS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_file(payload : GetFilePayload) : Crgram::File
    res = client.post(BotAPI::GET_FILE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Crgram::File).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def ban_chat_member(payload : BanChatMemberPayload) : Bool
    res = client.post(BotAPI::BAN_CHAT_MEMBER, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def unban_chat_member(payload : UnbanChatMemberPayload) : Bool
    res = client.post(BotAPI::UNBAN_CHAT_MEMBER, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def restrict_chat_member(payload : RestrictChatMemberPayload) : Bool
    res = client.post(BotAPI::RESTRICT_CHAT_MEMBER, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def promote_chat_member(payload : PromoteChatMemberPayload) : Bool
    res = client.post(BotAPI::PROMOTE_CHAT_MEMBER, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_chat_administrator_custom_title(payload : SetChatAdministratorCustomTitlePayload) : Bool
    res = client.post(BotAPI::SET_CHAT_ADMINISTRATOR_CUSTOM_TITLE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def ban_chat_sender_chat(payload : BanChatSenderChatPayload) : Bool
    res = client.post(BotAPI::BAN_CHAT_SENDER_CHAT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def unban_chat_sender_chat(payload : UnbanChatSenderChatPayload) : Bool
    res = client.post(BotAPI::UNBAN_CHAT_SENDER_CHAT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_chat_permissions(payload : SetChatPermissionsPayload) : Bool
    res = client.post(BotAPI::SET_CHAT_PERMISSIONS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def export_chat_invite_link(payload : ExportChatInviteLinkPayload) : String
    res = client.post(BotAPI::EXPORT_CHAT_INVITE_LINK, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(String).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def create_chat_invite_link(payload : CreateChatInviteLinkPayload) : ChatInviteLink
    res = client.post(BotAPI::CREATE_CHAT_INVITE_LINK, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ChatInviteLink).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_chat_invite_link(payload : EditChatInviteLinkPayload) : ChatInviteLink
    res = client.post(BotAPI::EDIT_CHAT_INVITE_LINK, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ChatInviteLink).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def create_chat_subscription_invite_link(payload : CreateChatSubscriptionInviteLinkPayload) : ChatInviteLink
    res = client.post(BotAPI::CREATE_CHAT_SUBSCRIPTION_INVITE_LINK, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ChatInviteLink).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_chat_subscription_invite_link(payload : EditChatSubscriptionInviteLinkPayload) : ChatInviteLink
    res = client.post(BotAPI::EDIT_CHAT_SUBSCRIPTION_INVITE_LINK, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ChatInviteLink).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def revoke_chat_invite_link(payload : RevokeChatInviteLinkPayload) : ChatInviteLink
    res = client.post(BotAPI::REVOKE_CHAT_INVITE_LINK, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ChatInviteLink).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def approve_chat_join_request(payload : ApproveChatJoinRequestPayload) : Bool
    res = client.post(BotAPI::APPROVE_CHAT_JOIN_REQUEST, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def decline_chat_join_request(payload : DeclineChatJoinRequestPayload) : Bool
    res = client.post(BotAPI::DECLINE_CHAT_JOIN_REQUEST, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_chat_photo(payload : SetChatPhotoPayload) : Bool
    res = client.post(BotAPI::SET_CHAT_PHOTO, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_chat_photo(payload : DeleteChatPhotoPayload) : Bool
    res = client.post(BotAPI::DELETE_CHAT_PHOTO, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_chat_title(payload : SetChatTitlePayload) : Bool
    res = client.post(BotAPI::SET_CHAT_TITLE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_chat_description(payload : SetChatDescriptionPayload) : Bool
    res = client.post(BotAPI::SET_CHAT_DESCRIPTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def pin_chat_message(payload : PinChatMessagePayload) : Bool
    res = client.post(BotAPI::PIN_CHAT_MESSAGE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def unpin_chat_message(payload : UnpinChatMessagePayload) : Bool
    res = client.post(BotAPI::UNPIN_CHAT_MESSAGE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def unpin_all_chat_messages(payload : UnpinAllChatMessagesPayload) : Bool
    res = client.post(BotAPI::UNPIN_ALL_CHAT_MESSAGES, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def leave_chat(payload : LeaveChatPayload) : Bool
    res = client.post(BotAPI::LEAVE_CHAT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_chat(payload : GetChatPayload) : ChatFullInfo
    res = client.post(BotAPI::GET_CHAT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ChatFullInfo).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_chat_administrators(payload : GetChatAdministratorsPayload) : Array(ChatMember)
    res = client.post(BotAPI::GET_CHAT_ADMINISTRATORS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Array(ChatMember)).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_chat_member_count(payload : GetChatMemberCountPayload) : Int32
    res = client.post(BotAPI::GET_CHAT_MEMBER_COUNT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Int32).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_chat_member(payload : GetChatMemberPayload) : ChatMember
    res = client.post(BotAPI::GET_CHAT_MEMBER, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ChatMember).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_chat_sticker_set(payload : SetChatStickerSetPayload) : Bool
    res = client.post(BotAPI::SET_CHAT_STICKER_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_chat_sticker_set(payload : DeleteChatStickerSetPayload) : Bool
    res = client.post(BotAPI::DELETE_CHAT_STICKER_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_forum_topic_icon_stickers : Array(Sticker)
    res = client.post(BotAPI::GET_FORUM_TOPIC_ICON_STICKERS, JSON_CONTENT_HEADER)
    data = Response(Array(Sticker)).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def create_forum_topic(payload : CreateForumTopicPayload) : ForumTopic
    res = client.post(BotAPI::CREATE_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ForumTopic).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_forum_topic(payload : EditForumTopicPayload) : Bool
    res = client.post(BotAPI::EDIT_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def close_forum_topic(payload : CloseForumTopicPayload) : Bool
    res = client.post(BotAPI::CLOSE_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def reopen_forum_topic(payload : ReopenForumTopicPayload) : Bool
    res = client.post(BotAPI::REOPEN_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_forum_topic(payload : DeleteForumTopicPayload) : Bool
    res = client.post(BotAPI::DELETE_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def unpin_all_forum_topic_messages(payload : UnpinAllForumTopicMessagesPayload) : Bool
    res = client.post(BotAPI::UNPIN_ALL_FORUM_TOPIC_MESSAGES, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_general_forum_topic(payload : EditGeneralForumTopicPayload) : Bool
    res = client.post(BotAPI::EDIT_GENERAL_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def close_general_forum_topic(payload : CloseGeneralForumTopicPayload) : Bool
    res = client.post(BotAPI::CLOSE_GENERAL_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def reopen_general_forum_topic(payload : ReopenGeneralForumTopicPayload) : Bool
    res = client.post(BotAPI::REOPEN_GENERAL_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def hide_general_forum_topic(payload : HideGeneralForumTopicPayload) : Bool
    res = client.post(BotAPI::HIDE_GENERAL_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def unhide_general_forum_topic(payload : UnhideGeneralForumTopicPayload) : Bool
    res = client.post(BotAPI::UNHIDE_GENERAL_FORUM_TOPIC, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def unpin_all_general_forum_topic_messages(payload : UnpinAllGeneralForumTopicMessagesPayload) : Bool
    res = client.post(BotAPI::UNPIN_ALL_GENERAL_FORUM_TOPIC_MESSAGES, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # Callback Queries
  def answer_callback_query(payload : AnswerCallbackQueryPayload) : Bool
    res = client.post(BotAPI::ANSWER_CALLBACK_QUERY, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # Boosts / Business connections
  def get_user_chat_boosts(payload : GetUserChatBoostsPayload) : UserChatBoosts
    res = client.post(BotAPI::GET_USER_CHAT_BOOSTS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(UserChatBoosts).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_business_connection(payload : GetBusinessConnectionPayload) : BusinessConnection
    res = client.post(BotAPI::GET_BUSINESS_CONNECTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(BusinessConnection).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # User & Bot Configuration
  def set_my_commands(payload : SetMyCommandsPayload) : Bool
    res = client.post(BotAPI::SET_MY_COMMANDS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_my_commands(payload : DeleteMyCommandsPayload) : Bool
    res = client.post(BotAPI::DELETE_MY_COMMANDS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_my_commands(payload : GetMyCommandsPayload) : Array(BotCommand)
    res = client.post(BotAPI::GET_MY_COMMANDS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Array(BotCommand)).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_my_name(payload : SetMyNamePayload) : Bool
    res = client.post(BotAPI::SET_MY_NAME, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_my_name(payload : GetMyNamePayload) : BotName
    res = client.post(BotAPI::GET_MY_NAME, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(BotName).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_my_description(payload : SetMyDescriptionPayload) : Bool
    res = client.post(BotAPI::SET_MY_DESCRIPTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_my_description(payload : GetMyDescriptionPayload) : BotDescription
    res = client.post(BotAPI::GET_MY_DESCRIPTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(BotDescription).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_my_short_description(payload : SetMyShortDescriptionPayload) : Bool
    res = client.post(BotAPI::SET_MY_SHORT_DESCRIPTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_my_short_description(payload : GetMyShortDescriptionPayload) : BotShortDescription
    res = client.post(BotAPI::GET_MY_SHORT_DESCRIPTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(BotShortDescription).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_chat_menu_button(payload : SetChatMenuButtonPayload) : Bool
    res = client.post(BotAPI::SET_CHAT_MENU_BUTTON, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_chat_menu_button(payload : GetChatMenuButtonPayload) : MenuButton
    res = client.post(BotAPI::GET_CHAT_MENU_BUTTON, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(MenuButton).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_my_default_administrator_rights(payload : SetMyDefaultAdministratorRightsPayload) : Bool
    res = client.post(BotAPI::SET_MY_DEFAULT_ADMINISTRATOR_RIGHTS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_my_default_administrator_rights(payload : GetMyDefaultAdministratorRightsPayload) : ChatAdministratorRights
    res = client.post(BotAPI::GET_MY_DEFAULT_ADMINISTRATOR_RIGHTS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(ChatAdministratorRights).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # User / Chat Verification

  def verify_user(payload : VerifyUserPayload) : Bool
    res = client.post(BotAPI::VERIFY_USER, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def verify_chat(payload : VerifyChatPayload) : Bool
    res = client.post(BotAPI::VERIFY_CHAT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def remove_user_verification(payload : RemoveUserVerificationPayload) : Bool
    res = client.post(BotAPI::REMOVE_USER_VERIFICATION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def remove_chat_verification(payload : RemoveChatVerificationPayload) : Bool
    res = client.post(BotAPI::REMOVE_CHAT_VERIFICATION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # Business Account Settings / Messages
  def read_business_message(payload : ReadBusinessMessagePayload) : Bool
    res = client.post(BotAPI::READ_BUSINESS_MESSAGE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_business_messages(payload : DeleteBusinessMessagesPayload) : Bool
    res = client.post(BotAPI::DELETE_BUSINESS_MESSAGES, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_business_account_name(payload : SetBusinessAccountNamePayload) : Bool
    res = client.post(BotAPI::SET_BUSINESS_ACCOUNT_NAME, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_business_account_username(payload : SetBusinessAccountUsernamePayload) : Bool
    res = client.post(BotAPI::SET_BUSINESS_ACCOUNT_USERNAME, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_business_account_bio(payload : SetBusinessAccountBioPayload) : Bool
    res = client.post(BotAPI::SET_BUSINESS_ACCOUNT_BIO, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_business_account_profile_photo(payload : SetBusinessAccountProfilePhotoPayload) : Bool
    res = client.post(BotAPI::SET_BUSINESS_ACCOUNT_PROFILE_PHOTO, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def remove_business_account_profile_photo(payload : RemoveBusinessAccountProfilePhotoPayload) : Bool
    res = client.post(BotAPI::REMOVE_BUSINESS_ACCOUNT_PROFILE_PHOTO, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_business_account_gift_settings(payload : SetBusinessAccountGiftSettingsPayload) : Bool
    res = client.post(BotAPI::SET_BUSINESS_ACCOUNT_GIFT_SETTINGS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # Gifts & Premium Subscriptions
  def get_available_gifts : Gifts
    res = client.post(BotAPI::GET_AVAILABLE_GIFTS, nil, nil)
    data = Response(Gifts).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def send_gift(payload : SendGiftPayload) : Bool
    res = client.post(BotAPI::SEND_GIFT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def gift_premium_subscription(payload : GiftPremiumSubscriptionPayload) : Bool
    res = client.post(BotAPI::GIFT_PREMIUM_SUBSCRIPTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_business_account_star_balance(payload : GetBusinessAccountStarBalancePayload) : StarAmount
    res = client.post(BotAPI::GET_BUSINESS_ACCOUNT_STAR_BALANCE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(StarAmount).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def transfer_business_account_stars(payload : TransferBusinessAccountStarsPayload) : Bool
    res = client.post(BotAPI::TRANSFER_BUSINESS_ACCOUNT_STARS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_business_account_gifts(payload : GetBusinessAccountGiftsPayload) : OwnedGifts
    res = client.post(BotAPI::GET_BUSINESS_ACCOUNT_GIFTS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(OwnedGifts).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def convert_gift_to_stars(payload : ConvertGiftToStarsPayload) : Bool
    res = client.post(BotAPI::CONVERT_GIFT_TO_STARS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def upgrade_gift(payload : UpgradeGiftPayload) : Bool
    res = client.post(BotAPI::UPGRADE_GIFT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def transfer_gift(payload : TransferGiftPayload) : Bool
    res = client.post(BotAPI::TRANSFER_GIFT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # Stories
  def post_story(payload : PostStoryPayload) : Story
    res = client.post(BotAPI::POST_STORY, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Story).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_story(payload : EditStoryPayload) : Story
    res = client.post(BotAPI::EDIT_STORY, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Story).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_story(payload : DeleteStoryPayload) : Bool
    res = client.post(BotAPI::DELETE_STORY, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # Updating messages
  def edit_message_text(payload : EditMessageTextPayload) : (Message | Bool)
    res = client.post(BotAPI::EDIT_MESSAGE_TEXT, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message | Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_message_caption(payload : EditMessageCaptionPayload) : (Message | Bool)
    res = client.post(BotAPI::EDIT_MESSAGE_CAPTION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message | Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_message_media(payload : EditMessageMediaPayload) : (Message | Bool)
    res = client.post(BotAPI::EDIT_MESSAGE_MEDIA, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message | Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_message_live_location(payload : EditMessageLiveLocationPayload) : (Message | Bool)
    res = client.post(BotAPI::EDIT_MESSAGE_LIVE_LOCATION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message | Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def stop_message_live_location(payload : StopMessageLiveLocationPayload) : (Message | Bool)
    res = client.post(BotAPI::STOP_MESSAGE_LIVE_LOCATION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message | Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_message_checklist(payload : EditMessageChecklistPayload) : Message
    res = client.post(BotAPI::EDIT_MESSAGE_CHECKLIST, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def edit_message_reply_markup(payload : EditMessageReplyMarkupPayload) : (Message | Bool)
    res = client.post(BotAPI::EDIT_MESSAGE_REPLY_MARKUP, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message | Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def stop_poll(payload : StopPollPayload) : Poll
    res = client.post(BotAPI::STOP_POLL, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Poll).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def approve_suggested_post(payload : ApproveSuggestedPostPayload) : Bool
    res = client.post(BotAPI::APPROVE_SUGGESTED_POST, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def decline_suggested_post(payload : DeclineSuggestedPostPayload) : Bool
    res = client.post(BotAPI::DECLINE_SUGGESTED_POST, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_message(payload : DeleteMessagePayload) : Bool
    res = client.post(BotAPI::DELETE_MESSAGE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_messages(payload : DeleteMessagesPayload) : Bool
    res = client.post(BotAPI::DELETE_MESSAGES, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # Stickers
  def send_sticker(payload : SendStickerPayload) : Message
    res = client.post(BotAPI::SEND_STICKER, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Message).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_sticker_set(payload : GetStickerSetPayload) : StickerSet
    res = client.post(BotAPI::GET_STICKER_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(StickerSet).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def get_custom_emoji_stickers(payload : GetCustomEmojiStickersPayload) : Array(Sticker)
    res = client.post(BotAPI::GET_CUSTOM_EMOJI_STICKERS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Array(Sticker)).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def upload_sticker_file(payload : UploadStickerFilePayload) : File
    res = client.post(BotAPI::UPLOAD_STICKER_FILE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(File).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def create_new_sticker_set(payload : CreateNewStickerSetPayload) : Bool
    res = client.post(BotAPI::CREATE_NEW_STICKER_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def add_sticker_to_set(payload : AddStickerToSetPayload) : Bool
    res = client.post(BotAPI::ADD_STICKER_TO_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_sticker_position_in_set(payload : SetStickerPositionInSetPayload) : Bool
    res = client.post(BotAPI::SET_STICKER_POSITION_IN_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_sticker_from_set(payload : DeleteStickerFromSetPayload) : Bool
    res = client.post(BotAPI::DELETE_STICKER_FROM_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def replace_sticker_in_set(payload : ReplaceStickerInSetPayload) : Bool
    res = client.post(BotAPI::REPLACE_STICKER_IN_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_sticker_emoji_list(payload : SetStickerEmojiListPayload) : Bool
    res = client.post(BotAPI::SET_STICKER_EMOJI_LIST, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_sticker_keywords(payload : SetStickerKeywordsPayload) : Bool
    res = client.post(BotAPI::SET_STICKER_KEYWORDS, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_sticker_mask_position(payload : SetStickerMaskPositionPayload) : Bool
    res = client.post(BotAPI::SET_STICKER_MASK_POSITION, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_sticker_set_title(payload : SetStickerSetTitlePayload) : Bool
    res = client.post(BotAPI::SET_STICKER_SET_TITLE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_sticker_set_thumbnail(payload : SetStickerSetThumbnailPayload) : Bool
    res = client.post(BotAPI::SET_STICKER_SET_THUMBNAIL, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def set_custom_emoji_sticker_set_thumbnail(payload : SetCustomEmojiStickerSetThumbnailPayload) : Bool
    res = client.post(BotAPI::SET_CUSTOM_EMOJI_STICKER_SET_THUMBNAIL, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def delete_sticker_set(payload : DeleteStickerSetPayload) : Bool
    res = client.post(BotAPI::DELETE_STICKER_SET, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  # inline
  def answer_inline_query(payload : AnswerInlineQueryPayload) : Bool
    res = client.post(BotAPI::ANSWER_INLINE_QUERY, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(Bool).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def answer_web_app_query(payload : AnswerWebAppQueryPayload) : SentWebAppMessage
    res = client.post(BotAPI::ANSWER_WEB_APP_QUERY, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(SentWebAppMessage).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end

  def save_prepared_inline_message(payload : SavePreparedInlineMessagePayload) : PreparedInlineMessage
    res = client.post(BotAPI::SAVE_PREPARED_INLINE_MESSAGE, JSON_CONTENT_HEADER, payload.to_json)
    data = Response(PreparedInlineMessage).from_json(res.body)
    if data.ok
      data.result.not_nil!
    else
      raise "Error #{data.error_code}: #{data.description}"
    end
  end
end
