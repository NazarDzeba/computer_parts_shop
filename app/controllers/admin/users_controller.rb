module Admin
  class UsersController < BaseController
    before_action :set_user, only: [:show, :update]
    
    def index
      @users = User.order(created_at: :desc).page(params[:page]).per(20)
      
      if params[:role].present?
        @users = @users.where(role: params[:role])
      end
      
      if params[:search].present?
        @users = @users.where('email LIKE ? OR full_name LIKE ?', 
                             "%#{params[:search]}%", 
                             "%#{params[:search]}%")
      end
    end
    
    def show
      @orders = @user.orders.recent.limit(10)
    end
    
    def update
      if @user.update(user_update_params)
        flash[:success] = "Дані користувача оновлено"
      else
        flash[:error] = "Помилка оновлення даних"
      end
      redirect_to admin_user_path(@user)
    end
    
    private
    
    def set_user
      @user = User.find(params[:id])
    end
    
    def user_update_params
      params.require(:user).permit(:role)
    end
  end
end