# frozen_string_literal: true

module Aoe4World
  # An answer from the AoE4 World API. `status` is nil when the request never got one.
  Reply = Data.define(:status, :body) do
    def success?
      status == 200 && parsed.is_a?(Hash)
    end

    def unavailable?
      !success? && status != 404
    end

    def data
      success? ? parsed : {}
    end

    private

    def parsed
      JSON.parse(body.to_s)
    rescue JSON::ParserError
      nil
    end
  end
end
