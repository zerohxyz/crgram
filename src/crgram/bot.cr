module Crgram
  class Bot < AbstractBot
    private getter client : Client
    private getter options : WebhookOptions | LongpollOptions | Nil
    private getter allowed_updates : Array(String)?
    private getter drop_pending_updates : Bool?

    def initialize(@token : String, @allowed_updates : Array(String)? = nil, @drop_pending_updates = nil, @options = nil)
      @client = Client.new(token)
      if cur_options = options
        if cur_options.is_a?(WebhookOptions)
          if allowed_updates
            cur_options.payload.allowed_updates = allowed_updates
          end
          if drop_pending_updates
            cur_options.payload.drop_pending_updates = drop_pending_updates
          end
        end
      end
    end

    include Crgram::Core::Events
    # update events
    define_event message, Message
    define_event edited_message, Message
    define_event channel_post, Message
    define_event edited_channel_post, Message
    define_event business_connection, BusinessConnection
    define_event business_message, Message
    define_event edited_business_message, Message
    define_event deleted_business_messages, BusinessMessagesDeleted
    define_event message_reaction, MessageReactionUpdated
    define_event message_reaction_count, MessageReactionCountUpdated
    define_event inline_query, InlineQuery
    define_event chosen_inline_result, ChosenInlineResult
    define_event callback_query, CallbackQuery
    define_event shipping_query, ShippingQuery
    define_event pre_checkout_query, PreCheckoutQuery
    define_event purchased_paid_media, PaidMediaPurchased
    define_event poll, Poll
    define_event poll_answer, PollAnswer
    define_event my_chat_member, ChatMemberUpdated
    define_event chat_member, ChatMemberUpdated
    define_event chat_join_request, ChatJoinRequest
    define_event chat_boost, ChatBoostUpdated
    define_event removed_chat_boost, ChatBoostRemoved

    #
    define_message_subtype_handler(sticker, Sticker)
    define_message_subtype_handler(audio, Audio)
    define_message_subtype_handler(video, Video)
    define_message_subtype_handler(document, Document)
    define_message_subtype_handler(animation, Animation)
    define_message_subtype_handler(voice, Voice)
    define_message_subtype_handler(video_note, VideoNote)
    define_message_subtype_handler(poll, Poll)
    define_text_and_command_handlers

    private def handle_update(update : Update, ctx : Core::Context)
      case
      when message = update.message
        trigger_message(message, ctx)
      when edited_message = update.edited_message
        trigger_edited_message(edited_message, ctx)
      when channel_post = update.channel_post
        trigger_channel_post(channel_post, ctx)
      when edited_channel_post = update.edited_channel_post
        trigger_edited_channel_post(edited_channel_post, ctx)
      when business_connection = update.business_connection
        trigger_business_connection(business_connection, ctx)
      when business_message = update.business_message
        trigger_business_message(business_message, ctx)
      when edited_business_message = update.edited_business_message
        trigger_edited_business_message(edited_business_message, ctx)
      when deleted_business_messages = update.deleted_business_messages
        trigger_deleted_business_messages(deleted_business_messages, ctx)
      when message_reaction = update.message_reaction
        trigger_message_reaction(message_reaction, ctx)
      when message_reaction_count = update.message_reaction_count
        trigger_message_reaction_count(message_reaction_count, ctx)
      when inline_query = update.inline_query
        trigger_inline_query(inline_query, ctx)
      when chosen_inline_result = update.chosen_inline_result
        trigger_chosen_inline_result(chosen_inline_result, ctx)
      when callback_query = update.callback_query
        trigger_callback_query(callback_query, ctx)
      when shipping_query = update.shipping_query
        trigger_shipping_query(shipping_query, ctx)
      when pre_checkout_query = update.pre_checkout_query
        trigger_pre_checkout_query(pre_checkout_query, ctx)
      when purchased_paid_media = update.purchased_paid_media
        trigger_purchased_paid_media(purchased_paid_media, ctx)
      when poll = update.poll
        trigger_poll(poll, ctx)
      when poll_answer = update.poll_answer
        trigger_poll_answer(poll_answer, ctx)
      when my_chat_member = update.my_chat_member
        trigger_my_chat_member(my_chat_member, ctx)
      when chat_member = update.chat_member
        trigger_chat_member(chat_member, ctx)
      when chat_join_request = update.chat_join_request
        trigger_chat_join_request(chat_join_request, ctx)
      when chat_boost = update.chat_boost
        trigger_chat_boost(chat_boost, ctx)
      when removed_chat_boost = update.removed_chat_boost
        trigger_removed_chat_boost(removed_chat_boost, ctx)
      end
    end

    include Crgram::Core::Methods
    include Crgram::Helpers::Longpoll

    def start
      if options = @options
        if options.is_a?(WebhookOptions)
          server = HTTP::Server.new do |context|
            if context.request.method == "POST" && context.request.path == "/"
              body = context.request.body.not_nil!
              update = Update.from_json(body)
              ctx = Core::Context.new(self, true, context)
              handle_update(update, ctx)
              unless ctx.@replied
                context.response.content_type = "text/plain"
                context.response.print "OK"
              end
            else
              context.response.status_code = 404
            end
          end

          if set_webhook(options.payload)
            puts "Webhook registered successfully"
            port = options.port
            address = server.bind_tcp "0.0.0.0", port
            puts "Webhook server listening on port #{port}"
            puts "Allowed Updates : #{allowed_updates.nil? ? "default" : allowed_updates}"
            puts "drop_pending_updates = true}" if drop_pending_updates
            server.listen
          else
            puts "Webhook registration failed"
            server.close
          end
        else
          puts "Started polling"
          puts "Allowed Updates : #{allowed_updates.nil? ? "default" : allowed_updates}"
          puts "drop_pending_updates = true}" if drop_pending_updates
          if options.is_a?(LongpollOptions)
            long_poll(options)
          else
            long_poll(LongpollOptions.new)
          end
        end
      end
    end
    #
  end
end
