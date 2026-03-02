# frozen_string_literal: true

require "rails_helper"

RSpec.describe Books::CreateService do
  describe ".call" do
    let(:params) { { name: "Ruby Guide", isbn: "978-0123456789" } }

    it "creates a book with valid params" do
      expect {
        described_class.call(params)
      }.to change(Book, :count).by(1)
    end

    it "returns the created book" do
      book = described_class.call(params)
      expect(book).to be_persisted
      expect(book.name).to eq("Ruby Guide")
      expect(book.isbn).to eq("978-0123456789")
    end

    context "with invalid params" do
      let(:params) { { name: "", isbn: "" } }

      it "returns an invalid book" do
        book = described_class.call(params)
        expect(book).not_to be_persisted
        expect(book.errors[:name]).to be_present
      end
    end
  end
end
