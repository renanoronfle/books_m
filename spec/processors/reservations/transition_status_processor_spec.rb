# frozen_string_literal: true

require "rails_helper"

RSpec.describe Reservations::TransitionStatusProcessor do
  describe ".process" do
    let(:reservation) { create(:reservation, status: "pending") }

    it "finds reservation and delegates to TransitionStatusService" do
      result = described_class.process(id: reservation.id, event: "confirm")

      expect(result).to be_a(Hash)
      expect(result[:success]).to be true
      expect(result[:reservation]).to be_confirmed
    end

    it "returns failure when transition is not allowed" do
      result = described_class.process(id: reservation.id, event: "borrow")

      expect(result[:success]).to be false
      expect(result[:reservation]).to be_pending
    end
  end
end
