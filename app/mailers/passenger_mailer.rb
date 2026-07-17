class PassengerMailer < ApplicationMailer
  def confirmation_email(passenger)
    @passenger = passenger
    @flight = @passenger.booking.flight

    mail(to: @passenger.email, subject: "Votre billet a ete reserve")
  end
end
