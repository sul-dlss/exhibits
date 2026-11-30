# frozen_string_literal: true

# Verifies a Cloudflare Turnstile token on the server
# See https://developers.cloudflare.com/turnstile/get-started/server-side-validation/
class TurnstileVerifier
  VERIFY_URL = 'https://challenges.cloudflare.com/turnstile/v0/siteverify'

  def self.verify(...)
    new(...).verify
  end

  # @param [String] token the value of the cf-turnstile-response form field
  # @param [String] remote_ip the IP address of the client
  def initialize(token:, remote_ip:, secret_key: Settings.turnstile.secret_key)
    @token = token
    @remote_ip = remote_ip
    @secret_key = secret_key
  end

  # @return [Boolean] true if Cloudflare accepted the token
  def verify
    return false if token.blank?

    body = JSON.parse(response.body)
    return true if body['success']

    Rails.logger.info("Turnstile verification failed: #{body['error-codes']}")
    false
  rescue Faraday::Error, JSON::ParserError => e
    Rails.error.report(e, handled: true)
    false
  end

  private

  attr_reader :token, :remote_ip, :secret_key

  def response
    Faraday.post(VERIFY_URL, { secret: secret_key, response: token, remoteip: remote_ip })
  end
end
