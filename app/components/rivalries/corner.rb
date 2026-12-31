# frozen_string_literal: true

module Components
  module Rivalries
    class Corner < Components::Base
      attr_reader :game, :player, :side

      def initialize(game:, player:, side:)
        @game = game
        @player = player
        @side = side
      end

      def view_template
        div(class: [ "corner corner--#{side}", ("corner--won" if game.won_by?(player)) ]) do
          span(class: "corner__civilization") { civilization_label(game.contestant(player)&.civilization) }
          span(class: "corner__result") { t(".won") } if game.won_by?(player)
          span(class: "corner__allies") { t(".allies", names: allies.to_sentence) } if allies.any?
        end
      end

      private

      def allies
        game.allies_of(player).map(&:name)
      end
    end
  end
end
