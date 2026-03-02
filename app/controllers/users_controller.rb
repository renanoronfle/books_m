class UsersController < ApplicationController
  def index
    @users = User.page(params[:page])
  end

  def show
    @user = User.find(params[:id])
  end

  def new
    @user = User.new
  end
  
  def create
    @user = Users::CreateProcessor.process(user_params)
    if @user.persisted?
      redirect_to @user, notice: "User created successfully"
    else
      render :new
    end
  end
  
  private

  def user_params
    params.require(:user).permit(:name, :email)
  end
end
