# frozen_string_literal: true

require "rails_helper"

RSpec.describe Books::DeleteService do
  describe ".call" do
    let!(:book) { create(:book) }
    let(:args) { { id: book.id } }

    it "destroys the book" do
      expect {
        described_class.call(args)
      }.to change(Book, :count).by(-1)
    end

    it "returns the destroyed book" do
      result = described_class.call(args)
      expect(result).to eq(book)
      expect(Book.find_by(id: book.id)).to be_nil
    end

    context "when book does not exist" do
      let(:args) { { id: 999_999 } }

      it "raises ActiveRecord::RecordNotFound" do
        expect {
          described_class.call(args)
        }.to raise_error(ActiveRecord::RecordNotFound)
      end
    end
  end
end
