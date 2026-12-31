# frozen_string_literal: true

module Components
  module Rivalries
    class GameLogs < Components::Base
      attr_reader :rivalry

      def initialize(rivalry:)
        @rivalry = rivalry
      end

      def view_template
        div(class: "logs") do
          p(class: "logs__note") { note } if rivalry.truncated?
          Components::Rivalries::GameLog(id: "battles", title: t(".battles"), games: rivalry.battles, rivalry:)
          Components::Rivalries::GameLog(id: "together", title: t(".together"), games: rivalry.allied_games, rivalry:)
        end
      end

      private

      def note
        t(".truncated", shown: rivalry.games.size, total: number_with_delimiter(rivalry.total_count))
      end
    end
  end
end
