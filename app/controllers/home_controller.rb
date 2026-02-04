class HomeController < ApplicationController
  def index
    @featured_products = Product.available.limit(8).order(created_at: :desc)
    @categories = Category.root_categories.includes(:subcategories)
    @popular_products = Product.available
                               .joins(:order_items)
                               .group('products.id')
                               .order('COUNT(order_items.id) DESC')
                               .limit(4)
  end
end