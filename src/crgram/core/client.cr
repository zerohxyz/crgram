module Crgram
  class Client
    getter token : String
    getter base_url : String

    def initialize(@token)
      @base_url = "https://api.telegram.org/bot#{@token}/"
    end

    def get(endpoint : String)
      HTTP::Client.get("#{@base_url}#{endpoint}")
    end

    def post(endpoint : String, headers : HTTP::Headers?, body : String? = nil)
      HTTP::Client.post("#{@base_url}#{endpoint}", headers, body)
    end
  end
end
