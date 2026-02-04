module Admin
  class DashboardController < BaseController
    def index
      @total_products = Product.count
      @total_orders = Order.count
      @total_users = User.where(role: :client).count
      @pending_orders = Order.pending.count
      
      @recent_orders = Order.includes(:user).recent.limit(10)
      @low_stock_products = Product.where('stock_quantity < ?', 5).limit(10)
      
      # Статистика за останній місяць
      @monthly_revenue = Order.where('created_at >= ?', 1.month.ago)
                              .where(status: [:delivered, :shipped, :processing])
                              .sum(:grand_total)
      
      @monthly_orders = Order.where('created_at >= ?', 1.month.ago).count
    end
  end
end