if ENV['COV'] == 'true'
  require 'simplecov'
  require 'simplecov-cobertura'
  SimpleCov.formatter = SimpleCov::Formatter::CoberturaFormatter
  SimpleCov.start do
    track_files 'lib/**/*.rb'
  end
end

require 'configcat'
require 'webmock/rspec'
require 'rspec/retry'
WebMock.allow_net_connect!
ConfigCat.logger.level = Logger::WARN

# The number of tries is set by the RSPEC_RETRY_RETRY_COUNT environment variable (no retry by default).
RSpec.configure do |config|
  config.verbose_retry = true
end
