module Admin
  class OrdersController < BaseController
    before_action :set_order, only: [:show, :update]
    
    def index
      @orders = Order.includes(:user).recent.page(params[:page]).per(20)
      
      if params[:status].present?
        @orders = @orders.by_status(params[:status])
      end
      
      if params[:search].present?
        @orders = @orders.where('order_number LIKE ?', "%#{params[:search]}%")
      end
    end
    
    def show
      @order_items = @order.order_items.includes(:product)
    end
    
    def update
      if @order.update(order_update_params)
        flash[:success] = "Статус замовлення оновлено"
      else
        flash[:error] = "Помилка оновлення статусу"
      end
      redirect_to admin_order_path(@order)
    end
    
    private
    
    def set_order
      @order = Order.find(params[:id])
    end
    
    def order_update_params
      params.require(:order).permit(:status)
    end
  end
end