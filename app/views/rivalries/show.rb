# frozen_string_literal: true

module Views
  module Rivalries
    class Show < Views::Base
      attr_reader :player, :opponent, :rivalry, :error

      def initialize(player: nil, opponent: nil, rivalry: nil, error: nil)
        @player = player
        @opponent = opponent
        @rivalry = rivalry
        @error = error
      end

      def view_template
        content_for(:title, title)

        Components::ShieldOutline()
        main do
          Components::Rivalries::Arena(player:, opponent:, rivalry:, error:)
          Components::Rivalries::GameLogs(rivalry:) if rivalry&.games&.any?
        end
        Components::Credits()
      end

      private

      def title
        return t("app.name") unless rivalry

        t(".title", player: player.name, opponent: opponent.name, count: rivalry.battles.size)
      end
    end
  end
end
