class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?, :current_cart_items_count
  
  before_action :set_cache_headers
  
  private
  
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  
  def logged_in?
    !current_user.nil?
  end
  
  def require_login
    unless logged_in?
      flash[:alert] = "Будь ласка, увійдіть в систему"
      redirect_to login_path
    end
  end
  
  def require_admin
    unless logged_in? && (current_user.admin? || current_user.manager?)
      flash[:alert] = "Доступ заборонено"
      redirect_to root_path
    end
  end
  
  def current_cart_items_count
    return 0 unless logged_in?
    current_user.cart_items.sum(:quantity)
  end
  
  def set_cache_headers
    response.headers["Cache-Control"] = "no-cache, no-store"
    response.headers["Pragma"] = "no-cache"
    response.headers["Expires"] = "Mon, 01 Jan 1990 00:00:00 GMT"
  end
end