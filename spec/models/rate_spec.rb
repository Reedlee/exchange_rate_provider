require 'rails_helper'

RSpec.describe Rate, type: :model do
  context 'validations' do
    let(:rate) { FactoryBot.build(:rate) }

    it 'is valid with valid attributes' do
      expect(rate).to be_valid
    end

    [ :from_currency, :to_currency, :amount, :exchange_rate, :rate_date ].each do |attribute|
      it "is invalid without a #{attribute}" do
        rate.send("#{attribute}=", nil)
        expect(rate).not_to be_valid
        expect(rate.errors[attribute]).to include("can't be blank")
      end
    end
  end
end
