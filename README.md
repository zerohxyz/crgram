# crgram

Telegram Bot API library for Crystal

Started based on Bot API v9.2

* Note: Under Development.

## Installation

1. Add the dependency to your `shard.yml`:

   ```yaml
   dependencies:
     crgram:
       github: zerohxyz/crgram
   ```

2. Run `shards install`

## Usage

```crystal
require "crgram"

BOT_TOKEN = "BOT_TOKEN"

bot = Crgram::Bot.new(BOT_TOKEN)

bot.on_text_msg do |msg, ctx, text|
  if from = msg.from
    ctx.reply(from.id, text)
  end
end

bot.start
```

or

```crystal
require "crgram"

BOT_TOKEN = "BOT_TOKEN"

module MyBot
  include Crgram

  bot = Bot.new(BOT_TOKEN)
  
  bot.on_text_msg do |msg, ctx, text|
    if from = msg.from
      ctx.reply(from.id, text)
    end
  end
  
  bot.start
end
```

### For webhook implementation create bot with webhook options

- `url` (required)
- `port` (defaults to 443) port on which the server listens
- `certificate`
- `ip_address`
- `max_connections`
- `secret_token`

```crystal
# minimal
bot = Crgram::Bot.new(BOT_TOKEN, options: Crgram::WebhookOptions.new("URL"))
# with custom port
bot = Crgram::Bot.new(BOT_TOKEN, options: Crgram::WebhookOptions.new("URL", port: 8888))
```

### For long polling, pass either long-poll options or no options at all

   - `limit`
   - `timeout`

```crystal
# both limit and timeout have default values 100 and 30
bot = Crgram::Bot.new(BOT_TOKEN, options: Crgram::LongpollOptions.new(limit: 20, timeout: 30))
```

### Other options (For both webhook and longpolling)

   - `allowed_updates`
   - `drop_pending_updates`

```crystal
bot = Bot.new(
  token: BOT_TOKEN,
  allowed_updates: ["message", "callback_query", "chat_member", "message_reaction", "message_reaction_count"],
  drop_pending_updates: true
)
```

## Handlers

### Event Handlers

```crystal
bot.on_{{event_name}} do |event, ctx|
  # 'event' type is tied to that specific handler
  # for message event it  will be of type Crgram::Message
  
  # 'ctx' is Crgram::Core::Context
end
```

| Handler Method | Yielded Event (`Type`) |
| --- | --- |
| `on_message` | `Message` |
| `on_edited_message` | `Message` |
| `on_channel_post` | `Message` |
| `on_edited_channel_post` | `Message` |
| `on_business_connection` | `BusinessConnection` |
| `on_business_message` | `Message` |
| `on_edited_business_message` | `Message` |
| `on_deleted_business_messages` | `BusinessMessagesDeleted` |
| `on_message_reaction` | `MessageReactionUpdated` |
| `on_message_reaction_count` | `MessageReactionCountUpdated` |
| `on_inline_query` | `InlineQuery` |
| `on_chosen_inline_result` | `ChosenInlineResult` |
| `on_callback_query` | `CallbackQuery` |
| `on_shipping_query` | `ShippingQuery` |
| `on_pre_checkout_query` | `PreCheckoutQuery` |
| `on_purchased_paid_media` | `PaidMediaPurchased` |
| `on_poll` | `Poll` |
| `on_poll_answer` | `PollAnswer` |
| `on_my_chat_member` | `ChatMemberUpdated` |
| `on_chat_member` | `ChatMemberUpdated` |
| `on_chat_join_request` | `ChatJoinRequest` |
| `on_chat_boost` | `ChatBoostUpdated` |
| `on_removed_chat_boost` | `ChatBoostRemoved` |

### Message Handlers

```crystal
bot.on_{{message_subtype_name}}_msg do |msg, ctx, message_subtype|
  # msg of type Crgram::Message
  # ctx of type Crgram::Core::Context
  # message_subtype for sticker is Crgram::Sticker
end
```

* `on_text_msg`   
* `on_sticker_msg`  
* `on_audio_msg`  
* `on_video_msg`  
* `on_document_msg`  
* `on_animation_msg`  
* `on_voice_msg`  
* `on_video_note_msg`  
* `on_poll_msg`

### Command Handler

* `on_command_msg`
```crystal
bot.on_command_msg do |msg, ctx, cmd, args|
  # cmd is string ,eg: start
  # args is array of string
end
````

## Contributing

1. Fork it (<https://github.com/zerohxyz/crgram/fork>)
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create a new Pull Request

## Contributors

- [zeroh](https://github.com/zerohxyz) - creator and maintainer
