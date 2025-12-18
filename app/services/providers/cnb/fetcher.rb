require "net/http"

module Providers::Cnb
  class Fetcher
    class ServiceUnavailableError < ::Providers::Cnb::Error; end

    BASE_URL = "https://www.cnb.cz/en/financial-markets/foreign-exchange-market/" \
        "central-bank-exchange-rate-fixing/central-bank-exchange-rate-fixing/" \
        "daily.txt"

    # Exchange rates of commonly traded currencies are declared every working day
    # after 2.30 p.m. and are valid for the current working day and, where relevant,
    # the following Saturday, Sunday or public holiday (for example, an exchange rate
    # declared on Tuesday 23 December is valid for Tuesday 23 December, the public
    # holidays 24–26 December, and Saturday 27 December and Sunday 28 December).
    #
    # https://www.cnb.cz/en/financial-markets/foreign-exchange-market/central-bank-exchange-rate-fixing/central-bank-exchange-rate-fixing/
    def fetch(date:)
      uri = build_uri(date)
      response = Net::HTTP.get_response(uri)

      case response
      when Net::HTTPSuccess
        response.body
      when Net::HTTPTooManyRequests
        raise ServiceUnavailableError, "Too many requests"
      else
        raise ServiceUnavailableError, "Service unavailable"
      end
    end

    private

    def build_uri(date)
      date = date.is_a?(Date) ? date : Date.parse(date)
      uri = URI.parse(BASE_URL)
      uri.query = URI.encode_www_form({ date: date.strftime("%d.%m.%Y") })
      uri
    end
  end
end
