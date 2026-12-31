# frozen_string_literal: true

module Components
  module Rivalries
    class Team < Components::Base
      attr_reader :members, :side

      def initialize(members:, side:)
        @members = members
        @side = side
      end

      def view_template
        div(class: [ "team team--#{side}", ("team--won" if won?) ]) do
          ul do
            members.each do |member|
              li do
                span(class: "team__name") { member.name }
                whitespace
                span(class: "team__civilization") { civilization_label(member.civilization) }
              end
            end
          end
          span(class: "team__result") { t(".won") } if won?
        end
      end

      private

      def won?
        members.any? { |member| member.result == "win" }
      end
    end
  end
end
