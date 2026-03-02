# frozen_string_literal: true

require "rails_helper"

RSpec.describe User, type: :model do
  describe "validations" do
    it "is valid with valid attributes" do
      expect(build(:user)).to be_valid
    end

    it "is invalid without a name" do
      expect(build(:user, name: nil)).not_to be_valid
    end

    it "is invalid without an email" do
      expect(build(:user, email: nil)).not_to be_valid
    end

    it "requires unique email" do
      create(:user, email: "same@example.com")
      expect(build(:user, email: "same@example.com")).not_to be_valid
    end
  end

  describe "factory" do
    it "creates a valid user" do
      user = create(:user)
      expect(user).to be_persisted
      expect(user.name).to be_present
      expect(user.email).to be_present
    end
  end
end
