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
            p { a(href: "#together") { allied } } if rivalry&.allied_games&.any?
          end
        end
      end

      private

      def answer
        count = rivalry.battles.size
        return t(".not_lately") if count.zero? && rivalry.truncated?
        return t(".met_at_least", count:) if rivalry.truncated?

        count == 2 ? t(".met_twice") : t(".met", count:)
      end

      def summary
        return t(".intro") unless rivalry
        return never unless rivalry.met?
        return t(".tied", count: rivalry.score.first) if rivalry.tied?

        most, least = rivalry.score
        t(".leads", leader: rivalry.leader.name, most:, least:)
      end

      def never
        names = { player: rivalry.player.name, opponent: rivalry.opponent.name }
        return t(".never_lately", shown: rivalry.games.size, **names) if rivalry.truncated?

        t(".never", **names)
      end

      def allied
        t(".allied", count: rivalry.allied_games.size, wins: rivalry.allied_wins)
      end
    end
  end
end
