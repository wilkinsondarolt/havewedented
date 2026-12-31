# frozen_string_literal: true

module RuboCop
  module Cop
    module Havewedented
      # Controller redirects answer with 303 See Other, as the Rails Hotwire guide does, so the
      # browser and Turbo always follow a form submission with a GET.
      #
      # Any explicit `status:` is accepted, so a redirect that needs another code can say so.
      #
      # @example
      #   # bad
      #   redirect_to club_path(club), notice: t(".updated")
      #
      #   # good
      #   redirect_to club_path(club), notice: t(".updated"), status: :see_other
      class RedirectSeeOther < Base
        extend AutoCorrector

        MSG = "Pass `status: :see_other` to `%<method>s`."
        RESTRICT_ON_SEND = [ :redirect_to, :redirect_back_or_to, :redirect_back ].freeze

        def on_send(node)
          return if node.receiver
          return if status_given?(node)

          add_offense(node, message: MSG % { method: node.method_name }) { |corrector| add_status(corrector, node) }
        end

        private

        def status_given?(node)
          node.arguments.any? do |argument|
            argument.hash_type? && argument.pairs.any? do |pair|
              pair.key.type?(:sym, :str) && pair.key.value.to_s == "status"
            end
          end
        end

        def add_status(corrector, node)
          last_argument = node.last_argument

          if last_argument.nil?
            add_status_without_arguments(corrector, node)
          elsif last_argument.hash_type? && last_argument.braces? && last_argument.children.any?
            corrector.insert_after(last_argument.children.last, ", status: :see_other")
          else
            corrector.insert_after(last_argument, ", status: :see_other")
          end
        end

        def add_status_without_arguments(corrector, node)
          if node.parenthesized?
            corrector.insert_after(node.loc.begin, "status: :see_other")
          else
            corrector.insert_after(node.loc.selector, " status: :see_other")
          end
        end
      end
    end
  end
end
