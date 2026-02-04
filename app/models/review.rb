class Review < ApplicationRecord
  belongs_to :user
  belongs_to :product
  
  validates :rating, presence: true, numericality: { only_integer: true, in: 1..5 }
  validates :comment, length: { minimum: 10, maximum: 1000 }, allow_blank: true
  validates :user_id, uniqueness: { scope: :product_id, message: "can only review a product once" }
  
  scope :recent, -> { order(created_at: :desc) }
  scope :by_rating, ->(rating) { where(rating: rating) }
end