# frozen_string_literal: true

require "rails_helper"

RSpec.describe Users::CreateProcessor do
  describe ".process" do
    let(:params) { { name: "Jane", email: "jane@example.com" } }

    it "delegates to CreateService and returns the user" do
      result = described_class.process(params)
      expect(result).to be_a(User)
      expect(result.name).to eq("Jane")
      expect(result.email).to eq("jane@example.com")
    end

    it "persists the user when params are valid" do
      expect { described_class.process(params) }.to change(User, :count).by(1)
    end
  end
end
