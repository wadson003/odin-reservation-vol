
class BookingsController < ApplicationController
  def new
    if params[:flight_id].blank?
      flash[:danger] = "Veuillez selectionner un vol."
      redirect_to root_path and return
    end

    @flight = Flight.find(params[:flight_id])
    @booking = Booking.new(flight_id: @flight.id)

    num_tickets = (params[:num_tickets] || params[:passengers]).to_i
    num_tickets = 1 if num_tickets <= 0

    num_tickets.times { @booking.passengers.build }
  end

  def create
    @booking = Booking.new(booking_params)

    if @booking.save
      @booking.passengers.each do |passenger|
        PassengerMailer.confirmation_email(passenger).deliver_later
      end

      redirect_to booking_path(@booking), notice: "Votre réservation a été validée avec succès !"
    else
      @flight = Flight.find(params[:booking][:flight_id])
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @booking = Booking.find(params[:id])
  end

  private

  def booking_params
    params.require(:booking).permit(:flight_id, passengers_attributes: [ :name, :email ])
  end
end
