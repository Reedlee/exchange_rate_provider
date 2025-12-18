class V1::ExchangeRatesController < ApplicationController
  def index
    render json: ExchangeRatesSerializer.render(rates)
  end

  private

  def rates
    scope = Rate.includes(:provider)
    scope = if dates_params[:date]
      scope.where(rate_date: dates_params[:date])
    elsif dates_range_params[:from] && dates_range_params[:to]
      scope.where(rate_date: dates_range_params[:from]..dates_range_params[:to])
    else
      scope.by_latest_date
    end

    scope.order(rate_date: :desc, from_currency: :asc).limit(100)
  end

  def dates_range_params
    params.permit(:from, :to)
  end

  def dates_params
    params.permit(:date)
  end
end
