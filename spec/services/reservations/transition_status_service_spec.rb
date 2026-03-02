# frozen_string_literal: true

require "rails_helper"

RSpec.describe Reservations::TransitionStatusService do
  describe ".call" do
    context "with allowed event and valid transition" do
      it "transitions pending to confirmed and returns success" do
        reservation = create(:reservation, status: "pending")
        result = described_class.call(reservation, "confirm")

        expect(result[:success]).to be true
        expect(result[:reservation]).to be_confirmed
      end

      it "transitions confirmed to borrowed and returns success" do
        reservation = create(:reservation, status: "confirmed")
        result = described_class.call(reservation, "borrow")

        expect(result[:success]).to be true
        expect(result[:reservation]).to be_borrowed
      end

      it "transitions borrowed to returned and returns success" do
        reservation = create(:reservation, status: "borrowed")
        result = described_class.call(reservation, "return_book")

        expect(result[:success]).to be true
        expect(result[:reservation]).to be_returned
      end

      it "transitions pending to cancelled and returns success" do
        reservation = create(:reservation, status: "pending")
        result = described_class.call(reservation, "cancel")

        expect(result[:success]).to be true
        expect(result[:reservation]).to be_cancelled
      end
    end

    context "with invalid transition (wrong state)" do
      it "returns success false when confirm from confirmed" do
        reservation = create(:reservation, status: "confirmed")
        result = described_class.call(reservation, "confirm")

        expect(result[:success]).to be false
        expect(result[:reservation]).to be_confirmed
      end

      it "returns success false when borrow from pending" do
        reservation = create(:reservation, status: "pending")
        result = described_class.call(reservation, "borrow")

        expect(result[:success]).to be false
        expect(result[:reservation]).to be_pending
      end
    end

    context "with disallowed event name" do
      it "returns success false and does not call arbitrary methods" do
        reservation = create(:reservation, status: "pending")
        result = described_class.call(reservation, "destroy")

        expect(result[:success]).to be false
        expect(result[:reservation]).to be_pending
      end

      it "ignores invalid event and returns success false" do
        reservation = create(:reservation, status: "pending")
        result = described_class.call(reservation, "invalid_event")

        expect(result[:success]).to be false
      end
    end
  end
end
