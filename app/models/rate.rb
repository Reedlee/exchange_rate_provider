class Rate < ApplicationRecord
  belongs_to :provider

  include RateFields

  validates *RateFields::REQUIRED_FIELDS, presence: true

  validates :amount, :exchange_rate, numericality: { greater_than: 0 }
  validates :from_currency, uniqueness: { scope: [ :to_currency, :rate_date, :provider_id ] }
  validates :to_currency, uniqueness: { scope: [ :from_currency, :rate_date, :provider_id ] }

  scope :by_latest_date, lambda {
    subquery = select("MAX(rate_date) AS max_rate_date, provider_id")
               .group(:provider_id)

    joins("INNER JOIN (#{subquery.to_sql}) AS latest_rates ON rates.provider_id = latest_rates.provider_id AND rates.rate_date = latest_rates.max_rate_date")
      .order(rate_date: :desc)
  }
end
