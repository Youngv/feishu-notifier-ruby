require "json"
require "net/http"
require "uri"

module FeishuNotifier
  class Client
    TOKEN_PATH = "/open-apis/auth/v3/tenant_access_token/internal".freeze
    MESSAGE_PATH = "/open-apis/im/v1/messages".freeze

    def initialize(config:, http: Net::HTTP)
      @config = config
      @http = http
    end

    def send_text(text, user_id: @config.user_id)
      send_message(
        user_id: user_id,
        msg_type: "text",
        content: { text: text }
      )
    end

    def send_card(card, user_id: @config.user_id)
      send_message(
        user_id: user_id,
        msg_type: "interactive",
        content: card
      )
    end

    def tenant_access_token
      response = post_json(
        TOKEN_PATH,
        {
          app_id: @config.app_id,
          app_secret: @config.app_secret
        }
      )

      token = response["tenant_access_token"].to_s
      raise ApiError, "Feishu token response did not include tenant_access_token" if token.empty?

      token
    end

    private

    def send_message(user_id:, msg_type:, content:)
      token = tenant_access_token
      post_json(
        "#{MESSAGE_PATH}?receive_id_type=user_id",
        {
          receive_id: user_id,
          msg_type: msg_type,
          content: JSON.generate(content)
        },
        headers: { "Authorization" => "Bearer #{token}" }
      )
    end

    def post_json(path, payload, headers: {})
      uri = URI.join(@config.base_url, path)
      request = Net::HTTP::Post.new(uri)
      request["Content-Type"] = "application/json; charset=utf-8"
      headers.each { |key, value| request[key] = value }
      request.body = JSON.generate(payload)

      response = @http.start(uri.hostname, uri.port, use_ssl: uri.scheme == "https") do |connection|
        connection.request(request)
      end

      parse_response(response)
    end

    def parse_response(response)
      body = JSON.parse(response.body)
      code = body.fetch("code", 0)
      return body if response.is_a?(Net::HTTPSuccess) && code.to_i.zero?

      message = body["msg"] || body["message"] || response.message
      raise ApiError, "Feishu API error: HTTP #{response.code}, code #{code}, #{message}"
    rescue JSON::ParserError
      raise ApiError, "Feishu API returned non-JSON response: HTTP #{response.code}"
    end
  end

  class ApiError < StandardError; end
end
