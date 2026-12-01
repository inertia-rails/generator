# A new app has not booted yet. In an existing app, Rails has loaded its engines.
action_cable_enabled = fresh_app ? !options[:skip_action_cable] : defined?(ActionCable)
use_live_props = false
if bundle_installed && action_cable_enabled
  # Existing Gemfiles can keep an older adapter that doesn't provide LiveChannel.
  lockfile = Bundler.with_original_env { Bundler.default_lockfile.read }
  adapter = Bundler::LockfileParser.new(lockfile).specs.find { |spec| spec.name == "inertia_rails" }
  use_live_props = adapter && adapter.version >= Gem::Version.new("3.24.0")
end

if use_live_props
  base_channel = "app/channels/application_cable/channel.rb"
  inertia_channel = "app/channels/inertia_channel.rb"
  file base_channel, <%= code("shared/application_cable/channel.rb") %> unless File.exist?(base_channel)
  file inertia_channel, <%= code("shared/inertia_channel.rb") %> unless File.exist?(inertia_channel)
  npm_packages.push("@inertiajs/core@^3.11", "@rails/actioncable")
  npm_dev_packages << "@types/rails__actioncable" if use_typescript
elsif use_typescript
  # The generated declarations augment core, including under pnpm's strict resolution.
  npm_dev_packages << "@inertiajs/core@^3.11"
end
