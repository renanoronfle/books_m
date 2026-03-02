# frozen_string_literal: true

require "rails_helper"

RSpec.describe Reservation, type: :model do
  describe "associations" do
    it "belongs to user" do
      association = described_class.reflect_on_association(:user)
      expect(association.macro).to eq(:belongs_to)
    end

    it "belongs to book" do
      association = described_class.reflect_on_association(:book)
      expect(association.macro).to eq(:belongs_to)
    end
  end

  describe "validations" do
    it "is valid with user, book and default status" do
      expect(build(:reservation)).to be_valid
    end

    it "is invalid without user" do
      expect(build(:reservation, user: nil)).not_to be_valid
    end

    it "is invalid without book" do
      expect(build(:reservation, book: nil)).not_to be_valid
    end
  end

  describe "state machine" do
    it "has initial state pending" do
      reservation = create(:reservation)
      expect(reservation).to be_pending
      expect(reservation.status).to eq("pending")
    end

    describe "event :confirm" do
      it "transitions from pending to confirmed" do
        reservation = create(:reservation, status: "pending")
        reservation.confirm
        expect(reservation).to be_confirmed
        expect(reservation.status).to eq("confirmed")
      end

      it "does not transition from confirmed" do
        reservation = create(:reservation, status: "confirmed")
        expect(reservation.confirm).to be_falsey
        expect(reservation).to be_confirmed
      end
    end

    describe "event :borrow" do
      it "transitions from confirmed to borrowed" do
        reservation = create(:reservation, status: "confirmed")
        reservation.borrow
        expect(reservation).to be_borrowed
        expect(reservation.status).to eq("borrowed")
      end

      it "does not transition from pending" do
        reservation = create(:reservation, status: "pending")
        expect(reservation.borrow).to be_falsey
        expect(reservation).to be_pending
      end
    end

    describe "event :return_book" do
      it "transitions from borrowed to returned" do
        reservation = create(:reservation, status: "borrowed")
        reservation.return_book
        expect(reservation).to be_returned
        expect(reservation.status).to eq("returned")
      end

      it "does not transition from pending" do
        reservation = create(:reservation, status: "pending")
        expect(reservation.return_book).to be_falsey
        expect(reservation).to be_pending
      end
    end

    describe "event :cancel" do
      it "transitions from pending to cancelled" do
        reservation = create(:reservation, status: "pending")
        reservation.cancel
        expect(reservation).to be_cancelled
        expect(reservation.status).to eq("cancelled")
      end

      it "transitions from confirmed to cancelled" do
        reservation = create(:reservation, status: "confirmed")
        reservation.cancel
        expect(reservation).to be_cancelled
      end

      it "does not transition from borrowed" do
        reservation = create(:reservation, status: "borrowed")
        expect(reservation.cancel).to be_falsey
        expect(reservation).to be_borrowed
      end
    end
  end

  describe "scopes" do
    it "filters by status with with_status" do
      create(:reservation, status: "pending")
      create(:reservation, status: "confirmed")
      expect(Reservation.with_status(:pending).count).to eq(1)
      expect(Reservation.with_status(:confirmed).count).to eq(1)
    end
  end

  describe "#available_transition_events" do
    it "returns confirm and cancel for pending" do
      reservation = create(:reservation, status: "pending")
      expect(reservation.available_transition_events).to contain_exactly("confirm", "cancel")
    end

    it "returns borrow and cancel for confirmed" do
      reservation = create(:reservation, status: "confirmed")
      expect(reservation.available_transition_events).to contain_exactly("borrow", "cancel")
    end

    it "returns return_book for borrowed" do
      reservation = create(:reservation, status: "borrowed")
      expect(reservation.available_transition_events).to contain_exactly("return_book")
    end

    it "returns empty for returned and cancelled" do
      expect(create(:reservation, status: "returned").available_transition_events).to eq([])
      expect(create(:reservation, status: "cancelled").available_transition_events).to eq([])
    end
  end
end
