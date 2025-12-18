FactoryBot.define do
  factory :rate do
    association :provider

    from_currency { Faker::Currency.code }
    to_currency { Faker::Currency.code }
    amount { 1.0 }
    exchange_rate { 0.85 }
    rate_date { Date.today }
  end
end
