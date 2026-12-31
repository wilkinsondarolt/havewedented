# frozen_string_literal: true

module Components
  module Rivalries
    class Corner < Components::Base
      attr_reader :game, :player, :other, :side

      def initialize(game:, player:, other:, side:)
        @game = game
        @player = player
        @other = other
        @side = side
      end

      def view_template
        div(class: [ "corner corner--#{side}", ("corner--won" if game.won_by?(player)) ]) do
          span(class: "corner__civilization") { civilization_label(game.contestant(player)&.civilization) }
          span(class: "corner__result") { result } if result
          span(class: "corner__allies") { t(".allies", names: allies.to_sentence) } if allies.any?
        end
      end

      private

      def result
        return t(".won") if game.won_by?(player)

        t(".lost") if game.lost_by?(player) && !game.opposed?(player, other)
      end

      def allies
        game.allies_of(player).reject { |ally| ally.profile_id == other.profile_id }.map(&:name)
      end
    end
  end
end
