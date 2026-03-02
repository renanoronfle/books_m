# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Reservations", type: :request do
  let(:user) { create(:user) }
  let(:book) { create(:book) }

  describe "GET /reservations" do
    it "returns success and lists reservations" do
      create(:reservation, user: user, book: book)
      get reservations_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include(user.name).and include(book.name)
    end
  end

  describe "GET /reservations/:id" do
    let(:reservation) { create(:reservation, user: user, book: book) }

    it "returns success and shows the reservation" do
      get reservation_path(reservation)
      expect(response).to have_http_status(:success)
      expect(response.body).to include(user.name).and include(book.name).and include(reservation.status.humanize)
    end
  end

  describe "GET /reservations/new" do
    it "returns success and shows the new form" do
      get new_reservation_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include("New Reservation").and include("Create Reservation")
    end
  end

  describe "POST /reservations" do
    context "with valid params" do
      it "creates a reservation and redirects to show" do
        expect {
          post reservations_path, params: { reservation: { user_id: user.id, book_id: book.id } }
        }.to change(Reservation, :count).by(1)
        expect(response).to redirect_to(Reservation.last)
        follow_redirect!
        expect(response.body).to include("Reservation created successfully")
      end
    end

    context "with invalid params" do
      it "does not create and re-renders new" do
        expect {
          post reservations_path, params: { reservation: { user_id: nil, book_id: book.id } }
        }.not_to change(Reservation, :count)
        expect(response).to have_http_status(:success)
        expect(response.body).to include("New Reservation")
      end
    end
  end

  describe "GET /reservations/:id/edit" do
    let(:reservation) { create(:reservation, user: user, book: book) }

    it "returns success and shows the edit form" do
      get edit_reservation_path(reservation)
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Edit Reservation").and include("Update Reservation")
    end
  end

  describe "PATCH /reservations/:id" do
    let(:reservation) { create(:reservation, user: user, book: book) }
    let(:other_user) { create(:user) }

    context "with valid params" do
      it "updates and redirects to show" do
        patch reservation_path(reservation), params: { reservation: { user_id: other_user.id, book_id: book.id } }
        expect(reservation.reload.user_id).to eq(other_user.id)
        expect(response).to redirect_to(reservation)
        follow_redirect!
        expect(response.body).to include("Reservation updated successfully")
      end
    end

    context "with invalid params" do
      it "re-renders edit" do
        patch reservation_path(reservation), params: { reservation: { user_id: nil, book_id: book.id } }
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Edit Reservation")
      end
    end
  end

  describe "PATCH /reservations/:id/transition" do
    let(:reservation) { create(:reservation, user: user, book: book, status: "pending") }

    it "transitions status and redirects with notice" do
      patch transition_reservation_path(reservation), params: { event: "confirm" }
      expect(response).to redirect_to(reservation_path(reservation))
      follow_redirect!
      expect(response.body).to include("Status updated successfully")
      expect(reservation.reload).to be_confirmed
    end

    it "rejects invalid transition and redirects with alert" do
      patch transition_reservation_path(reservation), params: { event: "borrow" }
      expect(response).to redirect_to(reservation_path(reservation))
      follow_redirect!
      expect(response.body).to include("This status transition is not allowed")
      expect(reservation.reload).to be_pending
    end

    it "rejects unknown event and does not change status" do
      patch transition_reservation_path(reservation), params: { event: "invalid" }
      expect(response).to redirect_to(reservation_path(reservation))
      expect(reservation.reload).to be_pending
    end
  end
end
