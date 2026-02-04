require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module ComputerPartsShop
  class Application < Rails::Application
    config.load_defaults 7.2

    config.i18n.default_locale = :uk
    config.i18n.available_locales = [:uk]
    config.time_zone = 'Europe/Kyiv'
  end
end