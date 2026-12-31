# frozen_string_literal: true

module Components
  module Rivalries
    class GameRow < Components::Base
      attr_reader :game, :rivalry

      def initialize(game:, rivalry:)
        @game = game
        @rivalry = rivalry
      end

      def view_template
        li(class: "game") do
          Components::Rivalries::Corner(game:, player: rivalry.player, other: rivalry.opponent, side: "player")
          div(class: "game__ground") do
            a(href: aoe4_world_game_url(rivalry.player, game)) { game.map }
            span { kind_label(game.kind) }
            time(datetime: game.started_at.iso8601) { l(game.started_at.to_date, format: :long) }
          end
          Components::Rivalries::Corner(game:, player: rivalry.opponent, other: rivalry.player, side: "opponent")
        end
      end
    end
  end
end
