require 'rails_helper'

RSpec.describe ImportDailyCnbRatesJob, type: :job do
  subject(:job) { described_class.new.perform }
  let!(:provider) { FactoryBot.create(:provider, code: 'cnb', api_url: 'https://api.testprovider.com', time_zone: 'UTC') }


  describe '#perform' do
    let(:client) { instance_double(Providers::Cnb::Fetcher) }
    let(:client_data) do
      <<~DATA
        16 Dec 2025 # Date of rates
        Country|Currency|Amount|Code|Rate
        Australia|dollar|1|AUD|15.123
        Eurozone|euro|1|EUR|25.456
        United States|dollar|1|USD|22.789
      DATA
    end

    before do
      allow(Date).to receive(:today).and_return(Date.new(2025, 12, 16))
      allow(client).to receive(:fetch).with(date: '16.12.2025').and_return(client_data)
      allow(Providers::Cnb::Fetcher).to receive(:new).and_return(client)
    end

    it 'imports daily rates for the provider' do
      expect { job }.to change { Rate.count }.by(3)

      rates = Rate.where(rate_date: Date.new(2025, 12, 16), provider: provider)
      expect(rates.find_by(from_currency: 'AUD')).to have_attributes(
        to_currency: 'CZK',
        amount: 1,
        exchange_rate: BigDecimal('15.123')
      )
      expect(rates.find_by(from_currency: 'EUR')).to have_attributes(
        to_currency: 'CZK',
        amount: 1,
        exchange_rate: BigDecimal('25.456')
      )
      expect(rates.find_by(from_currency: 'USD')).to have_attributes(
        to_currency: 'CZK',
        amount: 1,
        exchange_rate: BigDecimal('22.789')
      )
    end

    context 'with date parameter' do
      subject(:job) { described_class.new.perform(date: '2025-12-17') }

      before do
        allow(client).to receive(:fetch).with(date: '17.12.2025').and_return(client_data)
      end

      it 'imports daily rates for the specified date' do
        expect { job }.to change { Rate.count }.by(3)

        rates = Rate.where(rate_date: Date.new(2025, 12, 16), provider: provider)
        expect(rates.find_by(from_currency: 'AUD')).to have_attributes(
          to_currency: 'CZK',
          amount: 1,
          exchange_rate: BigDecimal('15.123')
        )
      end
    end

    context 'when rates for the date already exist' do
      let!(:existing_rate) do
        FactoryBot.create(
          :rate,
          provider: provider,
          from_currency: 'AUD',
          to_currency: 'CZK',
          amount: 1,
          exchange_rate: BigDecimal('15.123'),
          rate_date: Date.new(2025, 12, 16)
        )
      end

      it 'does not create duplicate rates' do
        expect { job }.not_to change { existing_rate.updated_at }
      end
    end
  end
end
