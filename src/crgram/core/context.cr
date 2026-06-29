module Crgram::Core
  class Context
    getter webhook : Bool
    getter webhook_context : HTTP::Server::Context?
    getter bot : AbstractBot

    def initialize(@bot, @webhook, @webhook_context = nil)
    end

    # TODO : fix
    private def parse_reply_to_json(method : String, payload : ReplyablePayload) : String
      res = JSON.parse(payload.to_json).as_h
      res["method"] = JSON::Any.new(method)
      res.to_json
    end

    # TODO : fix
    def reply(method : String, payload : ReplyablePayload)
      if webhook && !@replied
        if context = webhook_context
          if response = context.response
            unless response.closed?
              response.status_code = 200
              response.content_type = "application/json"
              res = parse_reply_to_json(method, payload)
              response.print(res)
              response.close
              @replied = true
            end
          end
        end
      else
        bot.send_message(payload)
      end
    end

    def reply(user_id, text : String)
      reply(BotAPI::SEND_MESSAGE, SendMessagePayload.new(user_id, text))
    end
  end
end
