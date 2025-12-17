class ExchangeRatesSerializer < ApplicationSerializer
  def to_hash
    {
      "amount" => data.amount,
      "exchange_rate" => data.exchange_rate,
      "from_currency" => data.from_currency,
      "to_currency" => data.to_currency,
      "rate_date" => data.rate_date,
      "provider" => {
        "name" => data.provider.name,
        "api_url" => data.provider.api_url,
        "time_zone" => data.provider.time_zone
      }
    }
  end
end
