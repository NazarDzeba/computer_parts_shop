class ProductsController < ApplicationController
  def index
    @products = Product.available.includes(:category, images_attachments: :blob)
    
    # Фільтрація за категорією
    if params[:category_id].present?
      @products = @products.by_category(params[:category_id])
      @current_category = Category.find_by(id: params[:category_id])
    end
    
    # Фільтрація за виробником
    if params[:manufacturer].present?
      @products = @products.by_manufacturer(params[:manufacturer])
    end
    
    # Фільтрація за ціновим діапазоном
    if params[:min_price].present? && params[:max_price].present?
      @products = @products.price_range(params[:min_price], params[:max_price])
    end
    
    # Пошук за назвою
    if params[:query].present?
      @products = @products.search_by_name(params[:query])
    end
    
    # Сортування
    case params[:sort]
    when 'price_asc'
      @products = @products.order(price: :asc)
    when 'price_desc'
      @products = @products.order(price: :desc)
    when 'name'
      @products = @products.order(name: :asc)
    when 'newest'
      @products = @products.order(created_at: :desc)
    else
      @products = @products.order(created_at: :desc)
    end
    
    @products = @products.page(params[:page]).per(12)
    
    # Дані для фільтрів
    @categories = Category.root_categories
    @manufacturers = Product.distinct.pluck(:manufacturer).compact.sort
  end
  
  def show
    @product = Product.includes(:category, :reviews, images_attachments: :blob).find(params[:id])
    @reviews = @product.reviews.includes(:user).recent.page(params[:page]).per(5)
    @average_rating = @product.average_rating
    @reviews_count = @product.reviews_count
    @related_products = Product.available
                               .where(category_id: @product.category_id)
                               .where.not(id: @product.id)
                               .limit(4)
  end
  
  def search
    @query = params[:q]
    @products = Product.available.search_by_name(@query).page(params[:page]).per(12)
    render :index
  end
end