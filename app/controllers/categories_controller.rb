class CategoriesController < ApplicationController
  def index
    @categories = Category.root_categories.includes(:subcategories)
  end
  
  def show
    @category = Category.includes(:subcategories).find(params[:id])
    @products = Product.available
                       .by_category(@category.id)
                       .page(params[:page])
                       .per(12)
  end
end