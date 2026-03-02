class BooksController < ApplicationController
  def index
    @books = Book.page(params[:page])
  end

  def show
    @book = Book.find(params[:id])
  end

  def new
    @book = Book.new
  end

  def create
    @book = Books::CreateProcessor.process(book_params)
    if @book.persisted?
      redirect_to @book, notice: "Book created successfully"
    else
      render :new
    end
  end

  def destroy
    Books::DestroyProcessor.process({ id: params[:id] })
    redirect_to books_path, notice: "Book deleted successfully"
  end

  private

  def book_params
    params.require(:book).permit(:name, :isbn)
  end
end
