class V1::ExchangeRatesController < ApplicationController
  def index
    render json: ExchangeRatesSerializer.render(rates)
  end

  private

  def rates
    scope = Rate.includes(:provider)
    if dates_params[:date]
      scope.where(rate_date: dates_params[:date])
    elsif dates_range_params[:from] && dates_range_params[:to]
      scope.where(rate_date: dates_range_params[:from]..dates_range_params[:to])
    else
      scope.all.limit(50)
    end
  end

  def dates_range_params
    params.permit(:from, :to)
  end

  def dates_params
    params.permit(:date)
  end
end
