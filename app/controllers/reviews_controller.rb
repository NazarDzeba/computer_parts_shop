class ReviewsController < ApplicationController
  before_action :require_login
  before_action :set_product
  
  def create
    @review = @product.reviews.build(review_params)
    @review.user = current_user
    
    if @review.save
      flash[:success] = "Дякуємо за ваш відгук!"
    else
      flash[:error] = @review.errors.full_messages.join(', ')
    end
    
    redirect_to product_path(@product)
  end
  
  def destroy
    @review = @product.reviews.find(params[:id])
    
    if @review.user == current_user || current_user.admin?
      @review.destroy
      flash[:success] = "Відгук видалено"
    else
      flash[:error] = "Доступ заборонено"
    end
    
    redirect_to product_path(@product)
  end
  
  private
  
  def set_product
    @product = Product.find(params[:product_id])
  end
  
  def review_params
    params.require(:review).permit(:rating, :comment)
  end
end