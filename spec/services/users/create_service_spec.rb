# frozen_string_literal: true

require "rails_helper"

RSpec.describe Users::CreateService do
  describe ".call" do
    let(:params) { { name: "Jane", email: "jane@example.com" } }

    it "creates a user with valid params" do
      expect {
        described_class.call(params)
      }.to change(User, :count).by(1)
    end

    it "returns the created user" do
      user = described_class.call(params)
      expect(user).to be_persisted
      expect(user.name).to eq("Jane")
      expect(user.email).to eq("jane@example.com")
    end

    context "with invalid params" do
      let(:params) { { name: "", email: "invalid" } }

      it "returns an invalid user" do
        user = described_class.call(params)
        expect(user).not_to be_persisted
        expect(user.errors[:name]).to be_present
      end
    end
  end
end
