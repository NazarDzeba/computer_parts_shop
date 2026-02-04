class SessionsController < ApplicationController
  def new
  end
  
  def create
    user = User.find_by(email: params[:session][:email].downcase)
    
    if user && user.authenticate(params[:session][:password])
      reset_session
      session[:user_id] = user.id
      flash[:success] = "Ви успішно увійшли в систему"
      redirect_to root_path
    else
      flash.now[:error] = "Невірний email або пароль"
      render :new, status: :unprocessable_entity
    end
  end
  
  def destroy
    reset_session
    flash[:success] = "Ви вийшли з системи"
    redirect_to root_path
  end
end