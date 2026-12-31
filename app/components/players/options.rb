# frozen_string_literal: true

module Components
  module Players
    class Options < Components::Base
      attr_reader :players, :error

      def initialize(players:, error: nil)
        @players = players.to_a
        @error = error
      end

      def view_template
        return p(class: "options__empty", role: "status") { error || t(".nobody") } if players.empty?

        players.each { |player| Components::Players::Option(player:) }
      end
    end
  end
end
