module Admin
  class CategoriesController < BaseController
    before_action :set_category, only: [:show, :edit, :update, :destroy]
    
    def index
      @categories = Category.includes(:parent, :subcategories).order(:position, :name)
    end
    
    def show
      @products = @category.products.page(params[:page]).per(20)
    end
    
    def new
      @category = Category.new
      @parent_categories = Category.where(parent_id: nil)
    end
    
    def create
      @category = Category.new(category_params)
      
      if @category.save
        flash[:success] = "Категорію успішно створено"
        redirect_to admin_categories_path
      else
        @parent_categories = Category.where(parent_id: nil)
        flash.now[:error] = "Помилка створення категорії"
        render :new, status: :unprocessable_entity
      end
    end
    
    def edit
      @parent_categories = Category.where(parent_id: nil).where.not(id: @category.id)
    end
    
    def update
      if @category.update(category_params)
        flash[:success] = "Категорію успішно оновлено"
        redirect_to admin_categories_path
      else
        @parent_categories = Category.where(parent_id: nil).where.not(id: @category.id)
        flash.now[:error] = "Помилка оновлення категорії"
        render :edit, status: :unprocessable_entity
      end
    end
    
    def destroy
      if @category.products.exists? || @category.subcategories.exists?
        flash[:error] = "Неможливо видалити категорію, яка містить товари або підкатегорії"
      else
        @category.destroy
        flash[:success] = "Категорію видалено"
      end
      redirect_to admin_categories_path
    end
    
    private
    
    def set_category
      @category = Category.find(params[:id])
    end
    
    def category_params
      params.require(:category).permit(:name, :description, :parent_id, :position)
    end
  end
end