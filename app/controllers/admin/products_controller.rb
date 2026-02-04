module Admin
  class ProductsController < BaseController
    before_action :set_product, only: [:show, :edit, :update, :destroy]
    
    def index
      @products = Product.includes(:category).order(created_at: :desc).page(params[:page]).per(20)
      
      if params[:search].present?
        @products = @products.search_by_name(params[:search])
      end
      
      if params[:category_id].present?
        @products = @products.by_category(params[:category_id])
      end
      
      if params[:status].present?
        @products = @products.where(status: params[:status])
      end
    end
    
    def show
    end
    
    def new
      @product = Product.new
      @categories = Category.all.order(:name)
    end
    
    def create
      @product = Product.new(product_params)
      
      if @product.save
        flash[:success] = "Товар успішно створено"
        redirect_to admin_product_path(@product)
      else
        @categories = Category.all.order(:name)
        flash.now[:error] = "Помилка створення товару"
        render :new, status: :unprocessable_entity
      end
    end
    
    def edit
      @categories = Category.all.order(:name)
    end
    
    def update
      if @product.update(product_params)
        flash[:success] = "Товар успішно оновлено"
        redirect_to admin_product_path(@product)
      else
        @categories = Category.all.order(:name)
        flash.now[:error] = "Помилка оновлення товару"
        render :edit, status: :unprocessable_entity
      end
    end
    
    def destroy
      if @product.order_items.exists?
        flash[:error] = "Неможливо видалити товар, який присутній в замовленнях"
        redirect_to admin_product_path(@product)
      else
        @product.destroy
        flash[:success] = "Товар видалено"
        redirect_to admin_products_path
      end
    end
    
    private
    
    def set_product
      @product = Product.find(params[:id])
    end
    
    def product_params
      params.require(:product).permit(
        :name, :description, :price, :stock_quantity, 
        :category_id, :manufacturer, :sku, :status,
        specifications: {}, images: []
      )
    end
  end
end