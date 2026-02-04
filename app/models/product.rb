class Product < ApplicationRecord
  belongs_to :category
  has_many :cart_items, dependent: :destroy
  has_many :order_items, dependent: :restrict_with_error
  has_many :reviews, dependent: :destroy
  has_many_attached :images
  
  enum status: { draft: 0, active: 1, out_of_stock: 2, discontinued: 3 }
  
  validates :name, presence: true, length: { minimum: 3, maximum: 200 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :stock_quantity, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :sku, presence: true, uniqueness: true
  validates :manufacturer, presence: true
  
  scope :available, -> { where(status: :active).where('stock_quantity > 0') }
  scope :by_category, ->(category_id) { where(category_id: category_id) }
  scope :by_manufacturer, ->(manufacturer) { where(manufacturer: manufacturer) }
  scope :price_range, ->(min, max) { where(price: min..max) }
  scope :search_by_name, ->(query) { where('name ILIKE ?', "%#{query}%") }
  
  def in_stock?
    stock_quantity > 0
  end
  
  def average_rating
    reviews.average(:rating).to_f.round(1)
  end
  
  def reviews_count
    reviews.count
  end
end