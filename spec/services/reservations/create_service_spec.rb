# frozen_string_literal: true

require "rails_helper"

RSpec.describe Reservations::CreateService do
  describe ".call" do
    let(:user) { create(:user) }
    let(:book) { create(:book) }
    let(:params) { { user_id: user.id, book_id: book.id } }

    it "creates a reservation with valid params" do
      expect {
        described_class.call(params)
      }.to change(Reservation, :count).by(1)
    end

    it "returns a reservation with pending status" do
      reservation = described_class.call(params)
      expect(reservation).to be_persisted
      expect(reservation.status).to eq("pending")
      expect(reservation.user_id).to eq(user.id)
      expect(reservation.book_id).to eq(book.id)
    end

    context "with invalid params" do
      let(:params) { { user_id: nil, book_id: book.id } }

      it "returns an invalid reservation" do
        reservation = described_class.call(params)
        expect(reservation).not_to be_persisted
        expect(reservation.errors[:user]).to be_present
      end
    end
  end
end
