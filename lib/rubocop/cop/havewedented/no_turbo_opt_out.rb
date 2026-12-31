# frozen_string_literal: true

module RuboCop
  module Cop
    module Havewedented
      # The app is Turbo first: forms and links stay on Turbo instead of opting out of it.
      #
      # @example
      #   # bad
      #   form(action: login_path, data: { turbo: false })
      #
      #   # good
      #   form(action: login_path)
      class NoTurboOptOut < Base
        MSG = "Don't opt out of Turbo: drop `turbo: false` and let Turbo handle the request."

        KEYS = %w[turbo data-turbo].freeze

        def on_pair(node)
          return unless node.key.type?(:sym, :str) && KEYS.include?(node.key.value.to_s)
          return unless node.value.false_type? || (node.value.str_type? && node.value.value == "false")

          add_offense(node)
        end
      end
    end
  end
end
