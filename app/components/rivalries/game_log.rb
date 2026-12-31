# frozen_string_literal: true

module Components
  module Rivalries
    class GameLog < Components::Base
      LATEST = 10

      attr_reader :id, :title, :games, :rivalry

      def initialize(id:, title:, games:, rivalry:)
        @id = id
        @title = title
        @games = games
        @rivalry = rivalry
      end

      def view_template
        return if games.empty?

        section(id:, class: "log", aria: { labelledby: "#{id}-title" }, data: { controller: "game-log" }) do
          h2(id: "#{id}-title") { title }
          ol do
            games.each_with_index do |game, index|
              Components::Rivalries::GameRow(game:, rivalry:, folded: index >= LATEST)
            end
          end
          if rest.positive?
            button(
              type: "button", class: "log__more", data: { action: "game-log#unfold", game_log_target: "button" }
            ) { t(".more", count: rest) }
          end
        end
      end

      private

      def rest
        games.size - LATEST
      end
    end
  end
end
