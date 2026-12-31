# frozen_string_literal: true

module Components
  module Rivalries
    class GameLog < Components::Base
      attr_reader :id, :title, :games, :rivalry

      def initialize(id:, title:, games:, rivalry:)
        @id = id
        @title = title
        @games = games
        @rivalry = rivalry
      end

      def view_template
        return if games.empty?

        section(id:, class: "log", aria: { labelledby: "#{id}-title" }) do
          h2(id: "#{id}-title") { title }
          ol { games.each { |game| Components::Rivalries::GameRow(game:, rivalry:) } }
        end
      end
    end
  end
end
