module Crgram::Helpers::Longpoll
  private def long_poll(options : LongpollOptions)
    offset = drop_pending_updates ? -1 : 0
    loop do
      begin
        updates = get_updates(
          offset: offset,
          limit: options.limit,
          timeout: options.timeout,
          allowed_updates: allowed_updates
        )
        updates.each do |update|
          handle_update(update, Core::Context.new(self, false))
          offset = update.update_id + 1 if update.update_id >= offset
        end
      rescue ex : Exception
        puts "Polling error: #{ex.message}"
      end
    end
  end
end
