class UsersController < ApplicationController
  before_action :require_login, only: [:show, :edit, :update, :orders]
  before_action :set_user, only: [:show, :edit, :update, :orders]
  before_action :authorize_user, only: [:edit, :update, :orders]
  
  def new
    @user = User.new
  end
  
  def create
    @user = User.new(user_params)
    @user.role = :client
    
    if @user.save
      session[:user_id] = @user.id
      flash[:success] = "Реєстрація успішна! Ласкаво просимо!"
      redirect_to root_path
    else
      flash.now[:error] = "Помилка реєстрації"
      render :new, status: :unprocessable_entity
    end
  end
  
  def show
  end
  
  def edit
  end
  
  def update
    if @user.update(user_update_params)
      flash[:success] = "Профіль успішно оновлено"
      redirect_to user_path(@user)
    else
      flash.now[:error] = "Помилка оновлення профілю"
      render :edit, status: :unprocessable_entity
    end
  end
  
  def orders
    @orders = @user.orders.recent.includes(:order_items)
  end
  
  private
  
  def set_user
    @user = User.find(params[:id])
  end
  
  def authorize_user
    unless current_user == @user
      flash[:alert] = "Доступ заборонено"
      redirect_to root_path
    end
  end
  
  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :full_name, :phone_number)
  end
  
  def user_update_params
    params.require(:user).permit(:full_name, :phone_number, :password, :password_confirmation)
  end
end