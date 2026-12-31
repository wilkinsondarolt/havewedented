# frozen_string_literal: true

module Components
  module Rivalries
    class GameRow < Components::Base
      attr_reader :game, :rivalry, :folded

      def initialize(game:, rivalry:, folded: false)
        @game = game
        @rivalry = rivalry
        @folded = folded
      end

      def view_template
        li(class: "game", hidden: folded, data: { game_log_target: ("folded" if folded) }) do
          if game.opposed?(player, opponent)
            Components::Rivalries::Corner(game:, player:, side: "player")
            Components::Rivalries::GameGround(game:, player:)
            Components::Rivalries::Corner(game:, player: opponent, side: "opponent")
          else
            Components::Rivalries::Team(members: shared_team, side: "shared")
            Components::Rivalries::GameGround(game:, player:)
            Components::Rivalries::Team(members: game.rivals_of(player), side: "rivals")
          end
        end
      end

      private

      delegate :player, :opponent, to: :rivalry

      def shared_team
        pair = [ game.contestant(player), game.contestant(opponent) ].compact
        pair + (game.team_of(player).to_a - pair)
      end
    end
  end
end
