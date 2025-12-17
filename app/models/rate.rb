class Rate < ApplicationRecord
  belongs_to :provider

  include RateFields

  validates *RateFields::REQUIRED_FIELDS, presence: true

  validates :amount, :exchange_rate, numericality: { greater_than: 0 }
  validates :from_currency, uniqueness: { scope: [ :to_currency, :rate_date, :provider_id ] }
  validates :to_currency, uniqueness: { scope: [ :from_currency, :rate_date, :provider_id ] }
end
