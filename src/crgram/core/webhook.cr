module Crgram
  class SetWebhookPayload
    include JSON::Serializable

    property url : String
    property certificate : InputFile?
    property ip_address : String?
    property max_connections : Int32?
    property allowed_updates : Array(String)?
    property drop_pending_updates : Bool?
    property secret_token : String?

    def initialize(@url)
    end
  end

  class WebhookOptions
    property port : Int32
    property payload : SetWebhookPayload

    def initialize(
      url,
      @port = 443,
      certificate = nil,
      ip_address = nil,
      max_connections = nil,
      secret_token = nil,
    )
      @payload = SetWebhookPayload.new(url)
      @payload.certificate = certificate
      @payload.ip_address = ip_address
      @payload.max_connections = max_connections
      @payload.secret_token = secret_token
    end
  end

  class DeleteWebhookPayload
    include JSON::Serializable

    property drop_pending_updates : Bool?
  end

  class WebhookInfo
    include JSON::Serializable

    property url : String
    property has_custom_certificate : Bool
    property pending_update_count : Int32
    property ip_address : String?
    property last_error_date : Int32?
    property last_error_message : String?
    property last_synchronization_error_date : Int32?
    property max_connections : Int32?
    property allowed_updates : Array(String)?
  end
end
