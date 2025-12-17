# spec/support/vcr.rb (or test/support/vcr.rb if using Minitest)
VCR.configure do |c|
  # This is the directory where VCR will store its "cassettes" (recorded HTTP interactions)
  c.cassette_library_dir = Rails.root.join("spec", "vcr")

  # This line tells VCR which HTTP request/response mocking library to use
  c.hook_into :webmock

  # Optional: configure VCR to ignore requests to localhost, often useful for system/integration tests
  c.ignore_localhost = true

  # Optional: configure rspec metadata to use the :vcr tag automatically
  # c.configure_rspec_metadata!
end

# Make sure the directory exists
require 'fileutils'
FileUtils.mkdir_p(Rails.root.join("spec", "vcr"))
