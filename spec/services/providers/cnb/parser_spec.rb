require 'rails_helper'

describe Providers::Cnb::Parser do
  subject(:parser) { described_class.new }

  let(:sample_content) do
    <<~DATA
      16 Dec 2025 #241
      Country|Currency|Amount|Code|Rate
      Australia|dollar|1|AUD|15.123
      Eurozone|euro|1|EUR|25.456
      United States|dollar|1|USD|22.789
    DATA
  end

  it 'parses CNB daily.txt content correctly' do
    rates = parser.parse(sample_content)

    expect(rates.size).to eq(3)
    expect(rates[0]).to be_an(Providers::Rate)
    expect(rates[0]).to have_attributes(
      from_currency: 'AUD',
      to_currency: 'CZK',
      amount: 1,
      exchange_rate: BigDecimal('15.123'),
      rate_date: Date.new(2025, 12, 16)
    )
    expect(rates[1]).to be_an(Providers::Rate)
    expect(rates[1]).to have_attributes(
      from_currency: 'EUR',
      to_currency: 'CZK',
      amount: 1,
      exchange_rate: BigDecimal('25.456'),
      rate_date: Date.new(2025, 12, 16)
    )
    expect(rates[2]).to be_an(Providers::Rate)
    expect(rates[2]).to have_attributes(
      from_currency: 'USD',
      to_currency: 'CZK',
      amount: 1,
      exchange_rate: BigDecimal('22.789'),
      rate_date: Date.new(2025, 12, 16)
    )
  end

  context 'with malformed content' do
    let(:invalid_header_line) do
      <<~DATA
        Invalid Header Line
        Country|Currency|Amount|Code|Rate
        Australia|dollar|1|AUD|15.123
      DATA
    end

    let(:invalid_rate_line) do
      <<~DATA
        16 Dec 2025 #241
        Country|Currency|Amount|Code|Rate
        Australia|dollar|1|AUD
      DATA
    end

    let(:unexpected_rate_date_line) do
      <<~DATA
        32 Dec 2025 #241
        Country|Currency|Amount|Code|Rate
        Australia|dollar|1|AUD|15.123
      DATA
    end

    it 'raises an error when date line is malformed' do
      [ invalid_header_line, invalid_rate_line, unexpected_rate_date_line ].each do |malformed_content|
        expect {
          parser.parse(malformed_content)
        }.to raise_error(::Providers::Cnb::Parser::UnexpectedFormatError)
      end
    end
  end
end
