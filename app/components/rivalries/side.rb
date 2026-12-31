# frozen_string_literal: true

module Components
  module Rivalries
    class Side < Components::Base
      attr_reader :name, :label_text, :player, :rivalry

      def initialize(name:, label:, player:, rivalry:)
        @name = name
        @label_text = label
        @player = player
        @rivalry = rivalry
      end

      def view_template
        div(class: "side side--#{name}", data: controller_data) do
          div(class: "side__shield", data: { player_field_target: "shield" }) do
            Components::Shield(player:, dents: losses)
          end

          div(class: "side__field") do
            label(for: name) { label_text }
            input(**input_attributes)
            input(type: "hidden", name:, value: player&.profile_id, data: { player_field_target: "id" })
            div(
              id: "#{name}-options", class: "options", role: "listbox", hidden: true,
              aria: { label: t(".options") }, data: { player_field_target: "list" }
            )
          end

          p(class: "side__score") { t(".wins", count: rivalry.wins_of(player)) } if rivalry&.met?
        end
      end

      private

      def losses
        rivalry ? rivalry.losses_of(player).size : 0
      end

      def controller_data
        {
          controller: "player-field",
          player_field_url_value: players_path,
          player_field_min_length_value: ::Players::Search::MIN_LENGTH,
          player_field_pick_message_value: t(".pick_from_list")
        }
      end

      def input_attributes
        {
          id: name, type: "text", value: player&.name, required: true, role: "combobox", autocomplete: "off",
          autocapitalize: "off", spellcheck: "false", placeholder: t(".placeholder"),
          aria: { expanded: "false", autocomplete: "list", controls: "#{name}-options" },
          data: {
            player_field_target: "input",
            action: "input->player-field#search keydown->player-field#navigate blur->player-field#close"
          }
        }
      end
    end
  end
end
