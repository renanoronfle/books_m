# frozen_string_literal: true

class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :book

  validates :status, presence: true

  paginates_per 10

  state_machine :status, initial: :pending do
    state :pending
    state :confirmed
    state :borrowed
    state :returned
    state :cancelled

    event :confirm do
      transition pending: :confirmed
    end

    event :borrow do
      transition confirmed: :borrowed
    end

    event :return_book do
      transition borrowed: :returned
    end

    event :cancel do
      transition %i[pending confirmed] => :cancelled
    end
  end

  # Events allowed to be triggered via UI/API (whitelist for transition_status)
  ALLOWED_TRANSITION_EVENTS = %w[confirm borrow return_book cancel].freeze

  # Returns event names that can be fired from the current state (for UI)
  def available_transition_events
    ALLOWED_TRANSITION_EVENTS.select { |e| public_send(:"can_#{e}?") }
  end
end
