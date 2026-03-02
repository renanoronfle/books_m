# frozen_string_literal: true

class ReservationsController < ApplicationController
  def index
    @reservations = Reservation.includes(:user, :book).page(params[:page])
  end

  def show
    @reservation = Reservation.find(params[:id])
  end

  def new
    @reservation = Reservation.new
    @users = User.order(:name)
    @books = Book.order(:name)
  end

  def create
    @reservation = Reservations::CreateProcessor.process(reservation_params)
    if @reservation.persisted?
      redirect_to @reservation, notice: "Reservation created successfully"
    else
      @users = User.order(:name)
      @books = Book.order(:name)
      render :new
    end
  end

  def edit
    @reservation = Reservation.find(params[:id])
    @users = User.order(:name)
    @books = Book.order(:name)
  end

  def update
    @reservation = Reservation.find(params[:id])
    if @reservation.update(reservation_params)
      redirect_to @reservation, notice: "Reservation updated successfully"
    else
      @users = User.order(:name)
      @books = Book.order(:name)
      render :edit
    end
  end

  def transition
    result = Reservations::TransitionStatusProcessor.process(
      id: params[:id],
      event: params[:event]
    )
    @reservation = result[:reservation]
    if result[:success]
      redirect_to @reservation, notice: t("reservations.transition.success")
    else
      redirect_to @reservation, alert: t("reservations.transition.invalid")
    end
  end

  private

  def reservation_params
    params.require(:reservation).permit(:user_id, :book_id)
  end
end
