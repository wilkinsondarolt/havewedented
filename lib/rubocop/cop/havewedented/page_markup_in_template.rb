# frozen_string_literal: true

module RuboCop
  module Cop
    module Havewedented
      # A page in app/views writes its markup in `view_template`. Any other method that renders markup (an HTML
      # element, `plain`, `render` or a component call) is a section of the page: extract it to a component in
      # `app/components/` and pass it the data it renders. Methods that return a value (a label, a path, a policy)
      # stay in the page.
      #
      # @example
      #   # bad
      #   def view_template
      #     filter_form
      #   end
      #
      #   def filter_form
      #     Components::FilterForm(action: admin_referees_path) { ... }
      #   end
      #
      #   # good
      #   def view_template
      #     Components::Admin::Referees::RefereeFilters(filters:, clubs:)
      #   end
      class PageMarkupInTemplate < Base
        MSG = "Move the markup in `%<method>s` into a component in app/components/; a page renders only in " \
              "`view_template`."

        TEMPLATE_METHODS = [ :view_template, :initialize, :around_template, :before_template, :after_template ].freeze

        ELEMENTS = [
          :a, :abbr, :address, :article, :aside, :b, :blockquote, :br, :button, :canvas, :caption, :cite,
          :code, :col, :colgroup, :dd, :details, :dialog, :div, :dl, :dt, :em, :fieldset, :figcaption,
          :figure, :footer, :form, :h1, :h2, :h3, :h4, :h5, :h6, :header, :hr, :i, :iframe, :img, :input,
          :kbd, :label, :legend, :li, :main, :mark, :nav, :ol, :optgroup, :option, :output, :p, :picture,
          :pre, :progress, :q, :s, :section, :select, :small, :source, :span, :strong, :sub, :summary, :sup,
          :svg, :table, :tbody, :td, :template, :textarea, :tfoot, :th, :thead, :time, :tr, :u, :ul, :video
        ].freeze

        VOID_ELEMENTS = [ :br, :hr, :col, :source ].freeze

        OUTPUT_METHODS = [ :plain, :whitespace, :render, :comment, :raw, :safe ].freeze

        CONVERSIONS = [
          :Array, :BigDecimal, :Complex, :Float, :Hash, :Integer, :Pathname, :Rational, :String, :URI
        ].freeze

        NON_COMPONENT_NAMESPACES = [ :Kernel ].freeze

        def on_def(node)
          return if TEMPLATE_METHODS.include?(node.method_name)
          return unless node.body&.each_node(:send, :csend)&.any? { |send| markup?(send) }

          add_offense(node.loc.name, message: MSG % { method: node.method_name })
        end
        alias on_defs on_def

        private

        def markup?(send)
          return component_call?(send) if send.method_name.match?(/\A[A-Z]/)
          return false unless send.receiver.nil?

          return true if VOID_ELEMENTS.include?(send.method_name)

          (ELEMENTS.include?(send.method_name) || OUTPUT_METHODS.include?(send.method_name)) &&
            (send.arguments? || send.block_node)
        end

        def component_call?(send)
          return CONVERSIONS.none?(send.method_name) if send.receiver.nil?

          send.receiver.const_type? && NON_COMPONENT_NAMESPACES.none?(send.receiver.short_name)
        end
      end
    end
  end
end
