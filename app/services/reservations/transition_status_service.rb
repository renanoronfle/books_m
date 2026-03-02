# frozen_string_literal: true

class Reservations::TransitionStatusService < BaseService
  ALLOWED_EVENTS = %w[confirm borrow return_book cancel].freeze

  def initialize(reservation, event)
    @reservation = reservation
    @event = event.to_s
  end

  def call
    unless allowed_event? && @reservation.respond_to?(event_method, true)
      return { reservation: @reservation, success: false }
    end

    success = @reservation.public_send(event_method)
    @reservation.reload if success
    { reservation: @reservation, success: success }
  end

  def self.call(reservation, event)
    new(reservation, event).call
  end

  private

  def allowed_event?
    ALLOWED_EVENTS.include?(@event)
  end

  def event_method
    @event.to_sym
  end
end
