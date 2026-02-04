class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product
  
  validates :quantity, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :unit_price, presence: true, numericality: { greater_than: 0 }
  
  before_validation :set_snapshot_data, on: :create
  
  def subtotal
    unit_price * quantity
  end
  
  private
  
  def set_snapshot_data
    if product
      self.unit_price ||= product.price
      self.snapshot_name ||= product.name
      self.snapshot_specifications ||= product.specifications
    end
  end
end