# frozen_string_literal: true

module PhlexHelper
  attr_reader :rendered_content

  delegate :view_context, to: :controller

  def render(...)
    @page = nil
    @rendered_content = view_context.render(...)
  end

  def controller
    @controller ||= ActionView::TestCase::TestController.new
  end

  def page
    @page ||= Capybara::Node::Simple.new(rendered_content)
  end
end
