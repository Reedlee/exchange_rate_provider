FactoryBot.define do
  factory :provider do
    name { Faker::Company.name }
    code { Faker::Company.name.downcase }
    api_url { Faker::Internet.url }
    time_zone { 'UTC' }
  end
end
