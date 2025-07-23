require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Officerseg
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.0

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    config.time_zone = "Brasilia"
    # config.eager_load_paths << Rails.root.join("extras")

    config.i18n.default_locale = :'pt-BR'

  # Configurar tipos de arquivo permitidos
  config.active_storage.variant_processor = :mini_magick
  config.active_storage.web_image_content_types = %w[image/png image/jpeg image/jpg image/gif]

  end
end
