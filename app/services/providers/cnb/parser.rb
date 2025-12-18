require "date"
require "bigdecimal"

module Providers::Cnb
  class Parser
    class UnexpectedFormatError < ::Providers::Cnb::Error; end
    def parse(content)
      lines = content.lines.map(&:strip)
      date_line = lines.shift
      rate_date = parse_date(date_line)
      validate_header(lines.shift)

      rates = lines.map do |line|
        _, _, amount_str, code, rate_str = line.split("|")
        raise UnexpectedFormatError, "Malformed line: #{line}" unless amount_str && code && rate_str

        Providers::Rate.new(
          from_currency: code,
          to_currency: "CZK",
          amount: amount_str.to_i,
          exchange_rate: BigDecimal(rate_str),
          rate_date: rate_date
        )
      end

      rates
    rescue ArgumentError => e
      raise UnexpectedFormatError, "Error parsing rates: #{e.message}"
    end

    private

    def parse_date(date_line)
      # Example date line: "16 Dec 2025 #241"
      date_str = date_line.split("#").first.strip
      Date.strptime(date_str, "%d %b %Y")
    rescue Date::Error => e
      raise UnexpectedFormatError, "Malformed date line: #{date_line}"
    end

    def validate_header(headers)
      expected_headers = [ "Country", "Currency", "Amount", "Code", "Rate" ]
      actual_headers = headers.split("|").map(&:strip)
      unless actual_headers == expected_headers
        raise UnexpectedFormatError, "Unexpected header format: #{headers}"
      end
    end
  end
end
