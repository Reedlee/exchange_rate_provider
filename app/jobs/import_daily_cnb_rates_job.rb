class ImportDailyCnbRatesJob < ApplicationJob
  queue_as :default
  retry_on Providers::Cnb::Fetcher::ServiceUnavailableError, wait: :polynomially_longer, attempts: 10

  def perform(date: Date.today)
    Rails.logger.info("Starting ImportDailyRatesJob for date #{date}")
    date = date.is_a?(Date) ? date : Date.iso8601(date)

    provider = Provider.find_by!(code: "cnb")
    begin
      rates = fetch_rates_from_provider(provider, date)
      rates.each do |rate|
        Rate.find_or_create_by!(
          provider: provider,
          from_currency: rate.from_currency,
          to_currency: rate.to_currency,
          amount: rate.amount,
          exchange_rate: rate.exchange_rate,
          rate_date: rate.rate_date
        )
      end
      Rails.logger.info("Successfully imported #{rates.size} rates for provider #{provider.name} on #{date}")
    rescue Providers::Cnb::Parser::UnexpectedFormatError => e
      Rails.logger.error("Failed to parse rates for provider #{provider.name}: #{e.message}")
    end
  end

  def fetch_rates_from_provider(provider, date)
    raw_data = Providers::Cnb::Fetcher.new.fetch(date: date.strftime("%d.%m.%Y"))
    Providers::Cnb::Parser.new.parse(raw_data)
  end
end
