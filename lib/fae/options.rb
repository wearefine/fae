require 'devise'
require 'judge'
require_relative 'validation_helper_collection'

module Fae
  # configurable defaults
  mattr_accessor :devise_secret_key, :devise_mailer_sender, :dashboard_exclusions, :max_image_upload_size, :max_file_upload_size, :languages, :recreate_versions, :validation_helpers, :track_changes, :tracker_history_length, :slug_separator, :disabled_environments, :per_page, :use_cache, :use_form_manager, :netlify, :open_ai_api_key, :open_ai_describe_image_prompt, :open_ai_model, :mux_environment, :mux_data_env_key, :mux_max_resolution_tier

  self.devise_secret_key      = ''
  self.devise_mailer_sender   = 'change-me@example.com'
  self.dashboard_exclusions   = []
  self.max_image_upload_size  = 2
  self.max_file_upload_size   = 5
  self.languages              = {}
  self.recreate_versions      = false
  self.validation_helpers     = ValidationHelperCollection.new
  self.track_changes          = true
  self.tracker_history_length = 15
  self.slug_separator         = '-'
  self.disabled_environments  = []
  self.per_page               = 25
  self.use_cache              = false
  self.use_form_manager       = false
  self.netlify                = {}
  self.open_ai_api_key        = ''
  self.open_ai_describe_image_prompt = "Describe this image in 150 characters or less. Avoid references to 'The image'."
  self.open_ai_model           = 'gpt-6-luna'
  # Name of the Mux environment this deployment's tokens belong to; stamped on uploads and checked before Mux API changes.
  self.mux_environment        = ENV['MUX_ENVIRONMENT']
  # Mux Data env key for host app players, so each deployment reports to its own environment.
  self.mux_data_env_key       = ENV['MUX_DATA_ENV_KEY']
  # Highest resolution Mux encodes and serves new assets at: '1080p', '1440p' or '2160p'. Mux's own default is 1080p.
  self.mux_max_resolution_tier = '1440p'

  # this function maps the vars from your app into your engine
  def self.setup(&block)
    yield self

    # assign initializer configs
    Devise.secret_key = Fae.devise_secret_key
    Devise.mailer_sender = Fae.devise_mailer_sender
    Kaminari.config.default_per_page = Fae.per_page
  end
end
