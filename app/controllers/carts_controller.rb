class CartsController < ApplicationController
  before_action :require_login
  
  def show
    @cart_items = current_user.cart_items.includes(product: [images_attachments: :blob])
    @subtotal = @cart_items.sum(&:subtotal)
  end
  
  def add_item
    product = Product.find(params[:product_id])
    cart_item = current_user.cart_items.find_or_initialize_by(product: product)
    
    quantity = params[:quantity]&.to_i || 1
    cart_item.quantity = (cart_item.quantity || 0) + quantity
    
    if cart_item.save
      flash[:success] = "Товар додано до кошика"
    else
      flash[:error] = cart_item.errors.full_messages.join(', ')
    end
    
    redirect_back(fallback_location: product_path(product))
  end
  
  def update_item
    cart_item = current_user.cart_items.find_by(product_id: params[:product_id])
    
    if cart_item
      new_quantity = params[:quantity].to_i
      
      if new_quantity > 0
        if cart_item.update(quantity: new_quantity)
          flash[:success] = "Кількість оновлено"
        else
          flash[:error] = cart_item.errors.full_messages.join(', ')
        end
      else
        cart_item.destroy
        flash[:success] = "Товар видалено з кошика"
      end
    end
    
    redirect_to cart_path
  end
  
  def remove_item
    cart_item = current_user.cart_items.find_by(product_id: params[:product_id])
    
    if cart_item&.destroy
      flash[:success] = "Товар видалено з кошика"
    else
      flash[:error] = "Помилка видалення товару"
    end
    
    redirect_to cart_path
  end
  
  def clear
    current_user.cart_items.destroy_all
    flash[:success] = "Кошик очищено"
    redirect_to cart_path
  end
end