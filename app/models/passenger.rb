class Passenger < ApplicationRecord
  belongs_to :booking

  has_one :flight, through: :booking
  after_create :send_booking_confirmation

  private

  def send_booking_confirmation
    PassengerMailer.confirmation_email(self).deliver_now
  end
end
