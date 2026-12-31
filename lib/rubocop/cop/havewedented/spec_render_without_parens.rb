# frozen_string_literal: true

module RuboCop
  module Cop
    module Havewedented
      # Component and view specs call `render component`, without parentheses.
      #
      # @example
      #   # bad
      #   render(described_class.new(name: "Ana"))
      #
      #   # good
      #   render described_class.new(name: "Ana")
      class SpecRenderWithoutParens < Base
        MSG = "Call `render component` without parentheses."

        def on_send(node)
          return unless node.receiver.nil? && node.method?(:render)
          return unless node.parenthesized? && node.arguments.one?
          return if node.block_literal?

          add_offense(node)
        end
      end
    end
  end
end
