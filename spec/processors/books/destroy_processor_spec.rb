# frozen_string_literal: true

require "rails_helper"

RSpec.describe Books::DestroyProcessor do
  describe ".process" do
    let!(:book) { create(:book) }
    let(:args) { { id: book.id } }

    it "delegates to DeleteService and destroys the book" do
      expect {
        described_class.process(args)
      }.to change(Book, :count).by(-1)
    end

    it "returns the destroyed book" do
      result = described_class.process(args)
      expect(result).to eq(book)
    end
  end
end
