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

  describe 'scopes' do
    context '.by_latest_date' do
      subject(:rates) { Rate.by_latest_date }

      let(:provider) { FactoryBot.create(:provider) }
      let(:provider2) { FactoryBot.create(:provider) }

      let!(:rate_provider1) { FactoryBot.create(:rate, provider: provider, rate_date: Date.new(2023, 1, 10)) }
      let!(:rate_provider1_later1) { FactoryBot.create(:rate, provider: provider, rate_date: Date.new(2023, 3, 1)) }
      let!(:rate_provider1_later2) { FactoryBot.create(:rate, provider: provider, rate_date: Date.new(2023, 3, 1)) }
      let!(:rate_provider2) { FactoryBot.create(:rate, provider: provider2, rate_date: Date.new(2023, 2, 5)) }
      let!(:rate_provider2_later1) { FactoryBot.create(:rate, provider: provider2, rate_date: Date.new(2023, 2, 20)) }
      let!(:rate_provider2_later2) { FactoryBot.create(:rate, provider: provider2, rate_date: Date.new(2023, 2, 20)) }

      it 'orders rates by rate_date in descending order' do
        expect(rates.pluck(:id)).to contain_exactly(
          rate_provider1_later1.id,
          rate_provider1_later2.id,
          rate_provider2_later1.id,
          rate_provider2_later2.id
        )
      end
    end
  end
end
