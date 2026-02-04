class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  
  enum status: { 
    pending: 0, 
    confirmed: 1, 
    processing: 2, 
    shipped: 3, 
    delivered: 4, 
    cancelled: 5 
  }
  
  enum payment_method: { 
    card: 0, 
    cash_on_delivery: 1, 
    online_banking: 2 
  }
  
  enum delivery_method: { 
    courier: 0, 
    post_office: 1, 
    pickup_point: 2 
  }
  
  validates :order_number, presence: true, uniqueness: true
  validates :subtotal, :grand_total, presence: true, 
            numericality: { greater_than_or_equal_to: 0 }
  validates :shipping_cost, :discount_amount, 
            numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  
  before_validation :generate_order_number, on: :create
  before_validation :calculate_totals
  
  scope :recent, -> { order(created_at: :desc) }
  scope :by_status, ->(status) { where(status: status) }
  
  private
  
  def generate_order_number
    self.order_number = "ORD-#{Time.current.strftime('%Y%m%d')}-#{SecureRandom.hex(4).upcase}"
  end
  
  def calculate_totals
    self.subtotal = order_items.sum(&:subtotal)
    self.shipping_cost ||= 0
    self.discount_amount ||= 0
    self.grand_total = subtotal + shipping_cost - discount_amount
  end
end