# frozen_string_literal: true

module Components
  module Rivalries
    class Arena < Components::Base
      attr_reader :player, :opponent, :rivalry, :error

      def initialize(player:, opponent:, rivalry:, error:)
        @player = player
        @opponent = opponent
        @rivalry = rivalry
        @error = error
      end

      def view_template
        section(class: [ "arena", ("arena--fought" if rivalry&.met?) ]) do
          Components::Rivalries::Verdict(rivalry:, error:)

          form(action: rivalry_path, method: "get", class: "arena__form") do
            Components::Rivalries::Side(name: "player", label: t(".player"), player:, rivalry:)
            Components::Rivalries::Side(name: "opponent", label: t(".opponent"), player: opponent, rivalry:)
            button(type: "submit", class: "arena__submit", data: { turbo_submits_with: t(".submitting") }) do
              t(".submit")
            end
          end
        end
      end
    end
  end
end
