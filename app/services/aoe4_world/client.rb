# frozen_string_literal: true

module Aoe4World
  class Client
    API_URL = "https://aoe4world.com/api/v0/"
    OPEN_TIMEOUT = 3
    TIMEOUT = 8

    def find(path, params: {}, expires_in: 1.minute)
      key = [ "aoe4world", path, params.to_query ]
      cached = Rails.cache.read(key)
      reply = Reply.new(**(cached || request(path, params)))
      Rails.cache.write(key, reply.to_h, expires_in:) if cached.nil? && !reply.unavailable?
      reply
    end

    private

    def request(path, params)
      response = connection.get(path, params)
      { status: response.status, body: response.body }
    rescue Faraday::Error => e
      Rails.logger.warn("AoE4 World #{path} failed: #{e.class}")
      { status: nil, body: nil }
    end

    def connection
      Faraday.new(url: API_URL, request: { open_timeout: OPEN_TIMEOUT, timeout: TIMEOUT })
    end
  end
end
