module Crgram::Helpers::Longpoll
  private def long_poll
    offset = fetch_highest_update_id
    loop do
      begin
        updates = get_updates(offset: offset, timeout: 30)
        updates.each do |update|
          handle_update(update, Core::Context.new(self, false))
          offset = update.update_id + 1 if update.update_id >= offset
        end
      rescue ex : Exception
        puts "Polling error: #{ex.message}"
      end
    end
  end

  private def fetch_highest_update_id : Int32
    updates = get_updates(timeout: 0)
    return 0 if updates.empty?

    updates.map(&.update_id).max
  end
end
