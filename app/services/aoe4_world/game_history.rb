# frozen_string_literal: true

module Aoe4World
  class GameHistory
    MAX_PAGES = 10

    attr_reader :player_id, :opponent_id

    def initialize(player_id:, opponent_id:)
      @player_id = player_id
      @opponent_id = opponent_id
    end

    def call
      GameList.new(replies)
    end

    private

    def replies
      (1..MAX_PAGES).each_with_object([]) do |page, replies|
        replies << page_reply(page)
        break replies unless replies.last.data["next_page"]
      end
    end

    def page_reply(page)
      Client.new.find(
        "players/#{player_id}/games",
        params: { opponent_profile_id: opponent_id, page: }
      )
    end
  end
end
