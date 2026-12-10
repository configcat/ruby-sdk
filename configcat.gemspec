lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'configcat/version'

Gem::Specification.new do |spec|
  spec.name          = 'configcat'
  spec.version       = ConfigCat::VERSION
  spec.authors       = ['ConfigCat']
  spec.email         = ["developer@configcat.com"]
  spec.licenses      = ["MIT"]
  spec.summary       = "ConfigCat SDK for Ruby."
  spec.description   = "Feature Flags created by developers for developers with ❤️. ConfigCat lets you manage feature flags across frontend, backend, mobile, and desktop apps without (re)deploying code. % rollouts, user targeting, segmentation. Feature toggle SDKs for all main languages. Alternative to LaunchDarkly. Host yourself, or use the hosted management app at https://configcat.com."

  spec.homepage      = "https://configcat.com"
  github_repo        = "https://github.com/configcat/ruby-sdk"
  spec.metadata      = {
    "homepage_uri"      => spec.homepage,
    "source_code_uri"   => "#{github_repo}/tree/v#{spec.version}",
    "changelog_uri"     => "#{github_repo}/releases/tag/v#{spec.version}",
    "bug_tracker_uri"   => "#{github_repo}/issues",
    "documentation_uri" => "https://configcat.com/docs/sdk-reference/ruby"
  }
  spec.files         = Dir['lib/*', 'lib/**/*.rb', 'README.md', 'LICENSE']
  spec.require_paths = ["lib"]
  spec.required_ruby_version = ">= 2.5"

  spec.add_dependency "concurrent-ruby", "~> 1.1"
  spec.add_dependency "semantic", "~> 1.6"
  spec.add_development_dependency "rspec", "~> 3.13.0"
  spec.add_development_dependency "rspec-retry", "~> 0.6.2"
  spec.add_development_dependency "rake", "~> 13.4.0"
  spec.add_development_dependency "simplecov", "~> 0.22.0"
  spec.add_development_dependency "simplecov-cobertura", "~> 3.1.0"
  if Gem::Version.new(RUBY_VERSION) < Gem::Version.new('2.6')
    spec.add_development_dependency "webmock", "= 3.25.0"
  else
    spec.add_development_dependency "webmock", "~> 3.27"
  end
  spec.add_development_dependency "rubocop", "~> 1.28.2"
end
