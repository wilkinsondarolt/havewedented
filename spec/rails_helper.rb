# frozen_string_literal: true

require "spec_helper"
require "capybara/cuprite"
require "webmock/rspec"

ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
abort("The Rails environment is running in production mode!") if Rails.env.production?
require "rspec/rails"

Rails.root.glob("spec/support/**/*.rb").sort_by(&:to_s).each { |file| require file }

WebMock.disable_net_connect!(allow_localhost: true)

Capybara.register_driver(:cuprite_headless) do |app|
  Capybara::Cuprite::Driver.new(app, process_timeout: 60, browser_options: { "no-sandbox" => nil })
end
Capybara.default_driver = :cuprite_headless
Capybara.javascript_driver = :cuprite_headless
Capybara.disable_animation = true

RSpec.configure do |config|
  config.include Aoe4WorldHelper
  config.include PhlexHelper, type: :component

  config.use_active_record = false
  config.infer_spec_type_from_file_location!
  config.define_derived_metadata(file_path: %r{/spec/components/}) { |metadata| metadata[:type] = :component }
  config.filter_rails_from_backtrace!
end
