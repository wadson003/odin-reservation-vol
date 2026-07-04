
class FlightsController < ApplicationController
  def index
    @airport_options = Airport.all.map { |a| [ a.code, a.id ] }

    @flight_dates = Flight.order(:start_datetime)
                          .map { |f| [ f.start_datetime.strftime("%d/%m/%Y"), f.start_datetime.to_date ] }
                          .uniq


    if params[:departure_id].present? && params[:arrival_id].present? && params[:date].present?
      search_date = Date.parse(params[:date])
    @flights = Flight.where(
        departure_airport_id: params[:departure_id],
        arrival_airport_id: params[:arrival_id],
        start_datetime:  search_date.all_day
      )
    else
      @flights = []
    end
  end
end
