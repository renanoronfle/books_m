# frozen_string_literal: true

class Reservations::CreateService < BaseService
  def call
    Reservation.create(@model)
  end
end
