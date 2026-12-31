# frozen_string_literal: true

module Components
  module Rivalries
    class Verdict < Components::Base
      attr_reader :rivalry, :error

      def initialize(rivalry:, error:)
        @rivalry = rivalry
        @error = error
      end

      def view_template
        header(class: "verdict") do
          if rivalry
            a(href: root_path, class: "verdict__question") { t("app.name") }
            h1 { answer }
          else
            h1 { t("app.name") }
          end

          if error
            p(class: "verdict__error", role: "alert") { error }
          else
            p { summary }
          end
        end
      end

      private

      def answer
        rivalry.total_count == 2 ? t(".met_twice") : t(".met", count: rivalry.total_count)
      end

      def summary
        return t(".intro") unless rivalry
        return t(".never", player: rivalry.player.name, opponent: rivalry.opponent.name) unless rivalry.met?
        return t(".tied", count: rivalry.score.first) if rivalry.tied?

        most, least = rivalry.score
        t(".leads", leader: rivalry.leader.name, most:, least:)
      end
    end
  end
end
