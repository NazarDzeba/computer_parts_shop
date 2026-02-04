class OrdersController < ApplicationController
  before_action :require_login
  
  def index
    @orders = current_user.orders.recent.includes(:order_items)
  end
  
  def show
    @order = current_user.orders.includes(order_items: :product).find(params[:id])
  end
  
  def new
    @cart_items = current_user.cart_items.includes(:product)
    
    if @cart_items.empty?
      flash[:alert] = "Ваш кошик порожній"
      redirect_to cart_path and return
    end
    
    @order = Order.new
    @subtotal = @cart_items.sum(&:subtotal)
  end
  
  def create
    @order = current_user.orders.build(order_params)
    
    ActiveRecord::Base.transaction do
      # Створюємо замовлення
      if @order.save
        # Переносимо товари з кошика в замовлення
        current_user.cart_items.each do |cart_item|
          @order.order_items.create!(
            product: cart_item.product,
            quantity: cart_item.quantity,
            unit_price: cart_item.product.price
          )
          
          cart_item.product.decrement!(:stock_quantity, cart_item.quantity)
        end
        
        current_user.cart_items.destroy_all
        
        flash[:success] = "Замовлення успішно оформлено! Номер замовлення: #{@order.order_number}"
        redirect_to order_path(@order)
      else
        flash.now[:error] = "Помилка оформлення замовлення"
        @cart_items = current_user.cart_items.includes(:product)
        @subtotal = @cart_items.sum(&:subtotal)
        render :new, status: :unprocessable_entity
      end
    end
  rescue ActiveRecord::RecordInvalid => e
    flash[:error] = "Помилка: #{e.message}"
    redirect_to new_order_path
  end
  
  def cancel
    @order = current_user.orders.find(params[:id])
    
    if @order.pending? || @order.confirmed?
      @order.update(status: :cancelled)
      
      @order.order_items.each do |item|
        item.product.increment!(:stock_quantity, item.quantity)
      end
      
      flash[:success] = "Замовлення скасовано"
    else
      flash[:error] = "Неможливо скасувати замовлення в поточному статусі"
    end
    
    redirect_to order_path(@order)
  end
  
  private
  
  def order_params
    params.require(:order).permit(
      :payment_method, 
      :delivery_method, 
      :shipping_cost,
      delivery_address: [:full_name, :phone, :city, :street, :building, :apartment, :postal_code]
    )
  end
end