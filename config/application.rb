require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "rails/test_unit/railtie"

Bundler.require(*Rails.groups)

module RailsAgentDemo
  class Application < Rails::Application
    config.load_defaults 7.2
    config.eager_load = false
    config.secret_key_base = ENV.fetch("SECRET_KEY_BASE", "demo_development_secret_key_base_only_not_for_production_1234567890")
  end
end
