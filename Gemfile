# frozen_string_literal: true

source "https://rubygems.org", cooldown: 3

ruby File.read(".ruby-version").chomp

gem "active_hash", "~> 4.1"
gem "bootsnap", require: false
gem "faraday", "~> 2.17"
gem "importmap-rails", "~> 2.2"
gem "interactor", "~> 3.1"
gem "phlex-rails", "~> 3.1"
gem "propshaft", "~> 1.3"
gem "puma", "~> 8.2"
gem "rails", "~> 8.1.4"
gem "stimulus-rails", "~> 1.3"
gem "turbo-rails", "~> 2.0"
gem "tzinfo-data", platforms: [ :windows, :jruby ]

group :development, :test do
  gem "brakeman", require: false
  gem "bundler-audit", require: false
  gem "debug", platforms: [ :mri, :windows ], require: "debug/prelude"
  gem "rspec-rails", "~> 8.1"
  gem "rubocop", require: false
  gem "rubocop-performance", require: false
  gem "rubocop-rails", require: false
end

group :development do
  gem "web-console", "~> 4.3"
end

group :test do
  gem "capybara"
  gem "cuprite"
  gem "webmock", "~> 6.0"
end
