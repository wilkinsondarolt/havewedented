# frozen_string_literal: true

module Components
  class Base < Phlex::HTML
    include Phlex::Rails::Helpers::Routes
    include Phlex::Rails::Helpers::L
    include Phlex::Rails::Helpers::NumberWithDelimiter
    include Labels
    include Translatable
  end
end
