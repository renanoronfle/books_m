# frozen_string_literal: true

class Reservations::TransitionStatusProcessor < BaseProcessor
  def process
    reservation = Reservation.find(@args[:id])
    Reservations::TransitionStatusService.call(reservation, @args[:event])
  end
end
