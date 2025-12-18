require 'rails_helper'

RSpec.describe Provider, type: :model do
  context 'validations' do
    let(:provider) { FactoryBot.build(:provider) }

    it 'is valid with valid attributes' do
      expect(provider).to be_valid
    end

    [ :name, :code, :api_url, :time_zone ].each do |attribute|
      it "is invalid without a #{attribute}" do
        provider.send("#{attribute}=", nil)
        expect(provider).not_to be_valid
        expect(provider.errors[attribute]).to include("can't be blank")
      end
    end

    it 'is invalid with a duplicate name' do
      existing_provider = FactoryBot.create(:provider, name: 'UniqueName')
      provider = FactoryBot.build(:provider, name: 'UniqueName')
      expect(provider).not_to be_valid
      expect(provider.errors[:name]).to include("has already been taken")
    end
  end
end
