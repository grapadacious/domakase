# frozen_string_literal: true

require_relative "lib/domakase/version"

Gem::Specification.new do |gem|
  gem.authors = ["Patrick McDonald"]
  gem.email = ["patrick@mcdonald.fyi"]
  gem.summary = "Domain-driven design for Ruby on Rails"
  gem.description = "Domain-driven design for Ruby on Rails"
  gem.homepage = "https://github.com/grapadacious/domakase"
  gem.license = "MIT"

  gem.files = %w[domakase.gemspec README.md CHANGELOG.md LICENSE] + `git ls-files | grep -E '^lib'`.split("\n")
  gem.name = "domakase"
  gem.version = Domakase::VERSION
  gem.required_ruby_version = ">= 3.3.0"

  gem.add_dependency "rails", "~> 8.0"

  gem.metadata = {
    "homepage_uri" => "https://github.com/grapadacious/domakase",
    "bug_tracker_uri" => "https://github.com/grapadacious/domakase/issues",
    "documentation_uri" => "https://github.com/grapadacious/domakase/wiki",
    "changelog_uri" => "https://github.com/grapadacious/domakase/blob/main/CHANGELOG.md",
    "source_code_uri" => "https://github.com/grapadacious/domakase",
    "rubygems_mfa_required" => "true"
  }
end
