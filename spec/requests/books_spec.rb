# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Books", type: :request do
  describe "GET /books" do
    it "returns success and lists books" do
      book = create(:book, name: "Ruby Book", isbn: "978-1111111111")
      get books_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Ruby Book")
    end
  end

  describe "GET /books/:id" do
    it "returns success and shows the book" do
      book = create(:book, name: "Rails Book", isbn: "978-2222222222")
      get book_path(book)
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Rails Book").and include("978-2222222222")
    end
  end

  describe "GET /books/new" do
    it "returns success and shows the new form" do
      get new_book_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Create Book")
    end
  end

  describe "POST /books" do
    context "with valid params" do
      it "creates a book and redirects to show" do
        expect {
          post books_path, params: { book: { name: "New Book", isbn: "978-3333333333" } }
        }.to change(Book, :count).by(1)
        expect(response).to redirect_to(Book.last)
        follow_redirect!
        expect(response.body).to include("Book created successfully")
      end
    end

    context "with invalid params" do
      it "does not create and re-renders new" do
        expect {
          post books_path, params: { book: { name: "", isbn: "" } }
        }.not_to change(Book, :count)
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Create Book")
      end
    end
  end

  describe "DELETE /books/:id" do
    it "destroys the book and redirects to index" do
      book = create(:book, name: "To Delete")
      expect {
        delete book_path(book)
      }.to change(Book, :count).by(-1)
      expect(response).to redirect_to(books_path)
      follow_redirect!
      expect(response.body).not_to include("To Delete")
    end
  end
end
