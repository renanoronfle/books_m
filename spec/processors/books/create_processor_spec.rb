# frozen_string_literal: true

require "rails_helper"

RSpec.describe Books::CreateProcessor do
  describe ".process" do
    let(:params) { { name: "Rails Guide", isbn: "978-0987654321" } }

    it "delegates to CreateService and returns the book" do
      result = described_class.process(params)
      expect(result).to be_a(Book)
      expect(result.name).to eq("Rails Guide")
      expect(result.isbn).to eq("978-0987654321")
    end

    it "persists the book when params are valid" do
      expect { described_class.process(params) }.to change(Book, :count).by(1)
    end
  end
end
