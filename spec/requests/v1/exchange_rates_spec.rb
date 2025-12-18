require 'rails_helper'

RSpec.describe 'V1::ExchangeRates', type: :request do
  describe 'GET /api/v1/exchange_rates' do
    before do
      provider1 = FactoryBot.create(:provider, name: 'Provider1', api_url: 'https://api.provider1.com')
      provider2 = FactoryBot.create(:provider, name: 'Provider2', api_url: 'https://api.provider2.com')
      FactoryBot.create(:rate, from_currency: 'USD', to_currency: 'EUR', amount: 1.0, exchange_rate: 0.85, rate_date: Date.parse('2023-01-15'), provider: provider1)
      FactoryBot.create(:rate, from_currency: 'CZK', to_currency: 'GBP', amount: 1.0, exchange_rate: 0.75, rate_date: Date.parse('2023-01-15'), provider: provider1)
      FactoryBot.create(:rate, from_currency: 'CZK', to_currency: 'GBP', amount: 1.0, exchange_rate: 0.75, rate_date: Date.parse('2023-01-20'), provider: provider2)
      FactoryBot.create(:rate, from_currency: 'GBP', to_currency: 'JPY', amount: 1.0, exchange_rate: 100.0, rate_date: Date.parse('2023-02-10'), provider: provider1)
      FactoryBot.create(:rate, from_currency: 'USD', to_currency: 'JPY', amount: 1.0, exchange_rate: 110.0, rate_date: Date.parse('2023-02-10'), provider: provider1)
    end

    it 'returns for specific date range' do
      get '/api/v1/exchange_rates', params: { from: '2023-01-01', to: '2023-01-31' }
      expect(response).to have_http_status(:success)
      response_body = JSON.parse(response.body)
      expect(response_body).to be_an(Array)
      expect(response_body).to eq([
        {
          'from_currency' => 'CZK', 'to_currency' => 'GBP', 'amount' => '1.0', 'exchange_rate' => '0.75', 'rate_date' => '2023-01-20',
          'provider' => { 'name' => 'Provider2', 'api_url' => 'https://api.provider2.com', 'time_zone' => 'UTC' }
        },
        {
          'from_currency' => 'CZK', 'to_currency' => 'GBP', 'amount' => '1.0', 'exchange_rate' => '0.75', 'rate_date' => '2023-01-15',
          'provider' => { 'name' => 'Provider1', 'api_url' => 'https://api.provider1.com', 'time_zone' => 'UTC' }
        },
        {
          'from_currency' => 'USD', 'to_currency' => 'EUR', 'amount' => '1.0', 'exchange_rate' => '0.85', 'rate_date' => '2023-01-15',
          'provider' => { 'name' => 'Provider1', 'api_url' => 'https://api.provider1.com', 'time_zone' => 'UTC' }
        }
      ])
    end

    it 'returns for specific date' do
      get '/api/v1/exchange_rates', params: { date: '2023-01-15' }
      expect(response).to have_http_status(:success)
      response_body = JSON.parse(response.body)
      expect(response_body).to be_an(Array)
      expect(response_body).to eq([
        {
          'from_currency' => 'CZK', 'to_currency' => 'GBP', 'amount' => '1.0', 'exchange_rate' => '0.75', 'rate_date' => '2023-01-15',
          'provider' => { 'name' => 'Provider1', 'api_url' => 'https://api.provider1.com', 'time_zone' => 'UTC' }
        },
        {
          'from_currency' => 'USD', 'to_currency' => 'EUR', 'amount' => '1.0', 'exchange_rate' => '0.85', 'rate_date' => '2023-01-15',
          'provider' => { 'name' => 'Provider1', 'api_url' => 'https://api.provider1.com', 'time_zone' => 'UTC' }
        }
      ])
    end

    it 'returns empty array for date with no rates' do
      get '/api/v1/exchange_rates', params: { date: '2022-12-31' }
      expect(response).to have_http_status(:success)
      response_body = JSON.parse(response.body)
      expect(response_body).to be_an(Array)
      expect(response_body).to be_empty
    end

    it 'returns latest rates when no date params provided' do
      get '/api/v1/exchange_rates'
      expect(response).to have_http_status(:success)
      response_body = JSON.parse(response.body)
      expect(response_body).to be_an(Array)
      expect(response_body).to eq([
        { 'from_currency' => 'GBP', 'to_currency' => 'JPY', 'amount' => '1.0', 'exchange_rate' => '100.0', 'rate_date' => '2023-02-10',
          'provider' => { 'name' => 'Provider1', 'api_url' => 'https://api.provider1.com', 'time_zone' => 'UTC' }
        },
        {
          'from_currency' => 'USD', 'to_currency' => 'JPY', 'amount' => '1.0', 'exchange_rate' => '110.0', 'rate_date' => '2023-02-10',
          'provider' => { 'name' => 'Provider1', 'api_url' => 'https://api.provider1.com', 'time_zone' => 'UTC' }
        },
        {
          'from_currency' => 'CZK', 'to_currency' => 'GBP', 'amount' => '1.0', 'exchange_rate' => '0.75', 'rate_date' => '2023-01-20',
          'provider' => { 'name' => 'Provider2', 'api_url' => 'https://api.provider2.com', 'time_zone' => 'UTC' }
        }
      ])
    end
  end
end
