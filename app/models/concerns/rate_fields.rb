module RateFields
  extend ActiveSupport::Concern

  REQUIRED_FIELDS = %i[
    rate_date
    from_currency
    to_currency
    amount
    exchange_rate
  ].freeze
end
