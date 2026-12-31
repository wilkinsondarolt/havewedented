# frozen_string_literal: true

module RuboCop
  module Cop
    module Havewedented
      # Components and views render the data they're given. Load and preload records in the controller, a
      # query object or the page, so a list of components can't turn into N+1 queries.
      #
      # @example
      #   # bad
      #   def view_template
      #     athlete.results.includes(:competition).each { |result| render ResultRow.new(result:) }
      #   end
      #
      #   # good
      #   def view_template
      #     results.each { |result| render ResultRow.new(result:) }
      #   end
      class ComponentNoQueries < Base
        MSG = "Components and views don't query: load `%<method>s` in the controller, a query object or the page " \
              "and pass it in."
        QUERY_METHODS = [
          :where, :find_by, :find_by!, :find_sole_by, :find_each, :find_in_batches, :exists?,
          :includes, :preload, :eager_load, :joins, :left_joins, :left_outer_joins, :order, :reorder
        ].freeze
        RESTRICT_ON_SEND = [ *QUERY_METHODS, :find ].freeze

        def on_send(node)
          return if node.receiver.nil?
          return if node.method?(:find) && (node.block_node || node.block_argument? || node.arguments.empty?)

          add_offense(node, message: MSG % { method: node.method_name })
        end
      end
    end
  end
end
