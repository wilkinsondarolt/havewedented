# frozen_string_literal: true

module Components
  module Rivalries
    class GameGround < Components::Base
      attr_reader :game, :player

      def initialize(game:, player:)
        @game = game
        @player = player
      end

      def view_template
        div(class: "game__ground") do
          a(href: aoe4_world_game_url(player, game)) { game.map }
          span { kind_label(game.kind) }
          time(datetime: game.started_at.iso8601) { l(game.started_at.to_date, format: :long) }
        end
      end
    end
  end
end
