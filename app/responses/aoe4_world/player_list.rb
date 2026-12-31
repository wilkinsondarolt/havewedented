# frozen_string_literal: true

module Aoe4World
  # The players whose name matches a search.
  class PlayerList
    attr_reader :reply

    delegate :unavailable?, to: :reply

    def initialize(reply)
      @reply = reply
    end

    def players
      @players ||= reply.data.fetch("players", []).map { |player| Player.from_data(player) }
    end
  end
end
