# frozen_string_literal: true

module Components
  module Players
    class Option < Components::Base
      attr_reader :player

      def initialize(player:)
        @player = player
      end

      def view_template
        div(
          class: "option", role: "option", aria: { selected: "false" },
          data: {
            player_field_target: "option", action: "mousedown->player-field#pick",
            profile_id: player.profile_id, name: player.name
          }
        ) do
          Components::Shield(player:)
          span(class: "option__name") { player.name }
          span(class: "option__detail") { detail } if detail
        end
      end

      private

      def detail
        if player.rating
          t(".rating", rating: player.rating)
        elsif player.last_game_at
          t(".last_seen", date: l(player.last_game_at.to_date, format: :month))
        end
      end
    end
  end
end
