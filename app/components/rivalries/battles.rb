# frozen_string_literal: true

module Components
  module Rivalries
    class Battles < Components::Base
      attr_reader :rivalry

      def initialize(rivalry:)
        @rivalry = rivalry
      end

      def view_template
        section(class: "battles", aria: { labelledby: "battles-title" }) do
          h2(id: "battles-title") { t(".title") }
          p(class: "battles__note") { note }
          ol { rivalry.games.each { |game| Components::Rivalries::Battle(game:, rivalry:) } }
        end
      end

      private

      def note
        return t(".explanation") unless rivalry.truncated?

        t(".truncated", shown: rivalry.games.size, total: number_with_delimiter(rivalry.total_count))
      end
    end
  end
end
