# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Users", type: :request do
  describe "GET /users" do
    it "returns success and lists users" do
      user = create(:user, name: "Alice", email: "alice@example.com")
      get users_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Alice")
    end
  end

  describe "GET /users/:id" do
    it "returns success and shows the user" do
      user = create(:user, name: "Bob", email: "bob@example.com")
      get user_path(user)
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Bob").and include("bob@example.com")
    end
  end

  describe "GET /users/new" do
    it "returns success and shows the new form" do
      get new_user_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include("New User").and include("Create User")
    end
  end

  describe "POST /users" do
    context "with valid params" do
      it "creates a user and redirects to show" do
        expect {
          post users_path, params: { user: { name: "New User", email: "new@example.com" } }
        }.to change(User, :count).by(1)
        expect(response).to redirect_to(User.last)
        follow_redirect!
        expect(response.body).to include("New User").and include("new@example.com")
      end
    end

    context "with invalid params" do
      it "does not create and re-renders new" do
        expect {
          post users_path, params: { user: { name: "", email: "bad" } }
        }.not_to change(User, :count)
        expect(response).to have_http_status(:success)
        expect(response.body).to include("New User")
      end
    end
  end
end
