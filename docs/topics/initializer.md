# Fae Initializer

Fae's default config can be overwritten in a `config/initializers/fae.rb` file.

| key | type | default | description |
| --- | ---- | ------- | ----------- |
| devise_secret_key | string | | unique Devise hash, generated on `rails g fae:install` |
| devise_mailer_sender | string | "change-me@example.com" | This email address will get passed to Devise and used as the from address in the password reset emails. |
| dashboard_exclusions | array | [] | The dashboard will show all objects with recent activity. |
| max_image_upload_size | integer | 2 | This will set a file size limit on image uploads in MBs. |
| max_file_upload_size | integer | 5 | This will set a file size limit on file uploads in MBs. |
| languages | hash | {} | This hash sets the supported languages for the multiple language toggle feature. |
| recreate_versions | boolean | false | Triggers `Fae::Image` to recreate Carrierwave versions after save. This is helpful when you have conditional versions that rely on attributes of `Fae::Image` by making sure they're saved before versions are created. |
| track_changes | boolean | true | This is the global toggle for the change tracker. |
| tracker_history_length | integer | 15 | This defines how many changes per object are kept in the DB. |
| disabled_environments | array | [] | This option will disable Fae complete when the app is running on one of the defined environments |
| per_page | integer | 25 | Sets the default number of items shown in paginated lists |
| use_cache | boolean | false | Determines whether or not Fae will utilize cache internally. See [docs](https://github.com/wearefine/fae/blob/master/docs/topics/caching.md) |
| mux_environment | string | ENV['MUX_ENVIRONMENT'] | Name of the Mux environment this deployment's tokens belong to. Stamped on uploaded videos and checked before Fae changes assets in Mux. Falls back to `Rails.env` when blank. See [Video (Mux)](../features/video.md#multiple-deployments-prod-and-dev). |
| mux_data_env_key | string | ENV['MUX_DATA_ENV_KEY'] | Mux Data environment key for your site's video players. See [Video (Mux)](../features/video.md#displaying-video-on-your-site). |
| mux_max_resolution_tier | string | '1440p' | Highest resolution Mux encodes and serves new videos at: `'1080p'`, `'1440p'` or `'2160p'`. Higher tiers cost more. Set it to `nil` to use Mux's default (1080p). See [Video (Mux)](../features/video.md#3-set-environment-variables). |
