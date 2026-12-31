# frozen_string_literal: true

module RuboCop
  module Cop
    module Havewedented
      # A section of a view or component that needs its own `render_*` method is its own component: extract it to
      # `app/components/` and pass it the data it renders.
      #
      # @example
      #   # bad
      #   def view_template
      #     render_medals
      #   end
      #
      #   def render_medals
      #     div { ... }
      #   end
      #
      #   # good
      #   def view_template
      #     Components::Athletes::PodiumSummary(results:)
      #   end
      class NoRenderMethods < Base
        MSG = "Extract `%<method>s` into a component in app/components/ instead of a `render_*` method."

        def on_def(node)
          return unless node.method_name.to_s.start_with?("render_")

          add_offense(node.loc.name, message: MSG % { method: node.method_name })
        end
        alias on_defs on_def
      end
    end
  end
end
