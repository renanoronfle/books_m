# frozen_string_literal: true

module ReservationHelper
  def reservation_status_label(status)
    status.to_s.humanize
  end

  def transition_label(event)
    event.to_s.humanize
  end
end
