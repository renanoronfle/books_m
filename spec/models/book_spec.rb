# frozen_string_literal: true

require "rails_helper"

RSpec.describe Book, type: :model do
  describe "validations" do
    it "is valid with valid attributes" do
      expect(build(:book)).to be_valid
    end

    it "is invalid without a name" do
      expect(build(:book, name: nil)).not_to be_valid
    end

    it "is invalid without an isbn" do
      expect(build(:book, isbn: nil)).not_to be_valid
    end

    it "requires unique isbn" do
      create(:book, isbn: "978-0123456789")
      expect(build(:book, isbn: "978-0123456789")).not_to be_valid
    end
  end

  describe "factory" do
    it "creates a valid book" do
      book = create(:book)
      expect(book).to be_persisted
      expect(book.name).to be_present
      expect(book.isbn).to be_present
    end
  end
end
