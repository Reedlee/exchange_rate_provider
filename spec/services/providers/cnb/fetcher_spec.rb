require 'rails_helper'

RSpec.describe Providers::Cnb::Fetcher do
  subject(:fetcher) { described_class.new }

  it "records working day response" do
    VCR.use_cassette("cnb/daily_txt_16-12-2025") do
      body = fetcher.fetch(date: "16.12.2025")
      expect(body).to include("16 Dec 2025")
      expect(body).to include("Country|Currency|Amount|Code|Rate")
    end
  end

  it "records weekend response falling back to previous Friday" do
    VCR.use_cassette("cnb/daily_txt_14-12-2025") do
      body = fetcher.fetch(date: "14.12.2025")
      expect(body).to include("12 Dec 2025")
      expect(body).to include("Country|Currency|Amount|Code|Rate")
    end
  end

  context 'when the service is unavailable' do
    it "raises TooManyRequestsError on 429" do
      response = instance_double(
        Net::HTTPTooManyRequests,
        body: "Too many requests"
      )

      allow(Net::HTTP).to receive(:get_response).and_return(response)

      expect {
        described_class.new.fetch(date: "14.12.2025")
      }.to raise_error(Providers::Cnb::Fetcher::ServiceUnavailableError)
    end
  end
end
