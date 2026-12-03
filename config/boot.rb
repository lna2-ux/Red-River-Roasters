ENV["BUNDLE_GEMFILE"] ||= File.expand_path("../Gemfile", __dir__)

require "bundler/setup" # Set up gems listed in the Gemfile.

unless ENV["DISABLE_BOOTSNAP"] == "1" || Gem::Version.new(RUBY_VERSION) < Gem::Version.new("3.2.0")
  require "bootsnap/setup" # Speed up boot time by caching expensive operations.
end
