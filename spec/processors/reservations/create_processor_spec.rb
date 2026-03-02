# frozen_string_literal: true

require "rails_helper"

RSpec.describe Reservations::CreateProcessor do
  describe ".process" do
    let(:user) { create(:user) }
    let(:book) { create(:book) }
    let(:params) { { user_id: user.id, book_id: book.id } }

    it "delegates to CreateService and returns the reservation" do
      result = described_class.process(params)
      expect(result).to be_a(Reservation)
      expect(result).to be_persisted
      expect(result.user_id).to eq(user.id)
      expect(result.book_id).to eq(book.id)
    end
  end
end
