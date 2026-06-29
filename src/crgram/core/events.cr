module Crgram::Core::Events
  macro define_text_and_command_handlers
    @text_msg_handlers = [] of ((Message, Core::Context, String) -> Nil)

    def on_text_msg(&block : (Message, Core::Context, String) -> Nil)
      @text_msg_handlers << block
    end

    @command_msg_handlers = [] of ((Message, Core::Context, String, Array(String)) -> Nil)

    def on_command_msg(&block : (Message, Core::Context, String, Array(String)) -> Nil)
      @command_msg_handlers << block
    end
  end

  macro define_message_subtype_handler(name, field_type)
      @{{name.id}}_msg_handlers = [] of ((Message, Core::Context, {{field_type}}) -> Nil)

      def on_{{name.id}}_msg(&block : (Message, Core::Context, {{field_type}}) -> Nil)
        @{{name.id}}_msg_handlers << block
      end

  end

  macro define_event(name, type)
      @{{name.id}}_handlers = [] of (({{type}}, Core::Context) -> Nil)

      def on_{{name.id}}(&block : ({{type}}, Core::Context) -> Nil)
        @{{name.id}}_handlers << block
      end

      {% if type.stringify == "Message" %}
        private def trigger_{{name.id}}(msg : {{type}}, ctx : Core::Context)
          # TODO :
          @{{name.id}}_handlers.each &.call(msg, ctx)

          case
          when text = msg.text
            if text.starts_with?("/")
              parts = text[1..-1].split(" ")
              command = parts[0]
              args = parts[1..-1]
              @command_msg_handlers.each &.call(msg, ctx, command, args)
            else
              @text_msg_handlers.each &.call(msg, ctx, text)
            end
          when sticker = msg.sticker
            @sticker_msg_handlers.each &.call(msg, ctx, sticker)
          when audio = msg.audio
            @audio_msg_handlers.each &.call(msg, ctx, audio)
          when video = msg.video
            @video_msg_handlers.each &.call(msg ,ctx, video)
          when document = msg.document
            @document_msg_handlers.each &.call(msg ,ctx, document)
          when animation = msg.animation
            @animation_msg_handlers.each &.call(msg ,ctx, animation)
          when voice = msg.voice
            @voice_msg_handlers.each &.call(msg ,ctx, voice)
          when video_note = msg.video_note
            @video_note_msg_handlers.each &.call(msg ,ctx, video_note)
          when poll = msg.poll
            @poll_msg_handlers.each &.call(msg ,ctx, poll)
          end
        end
      {% else %}
        private def trigger_{{name.id}}(event : {{type}}, ctx : Core::Context)
          @{{name.id}}_handlers.each &.call(event, ctx)
        end
      {% end %}
  end
end
