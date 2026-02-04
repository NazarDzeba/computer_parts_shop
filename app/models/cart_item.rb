class CartItem < ApplicationRecord
  belongs_to :user
  belongs_to :product
  
  validates :quantity, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validate :product_availability
  
  def subtotal
    product.price * quantity
  end
  
  private
  
  def product_availability
    if product && quantity > product.stock_quantity
      errors.add(:quantity, "exceeds available stock (#{product.stock_quantity} available)")
    end
  end
end