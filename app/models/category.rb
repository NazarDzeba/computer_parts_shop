class Category < ApplicationRecord
  has_many :products, dependent: :destroy
  belongs_to :parent, class_name: 'Category', optional: true
  has_many :subcategories, class_name: 'Category', foreign_key: 'parent_id'
  
  validates :name, presence: true, uniqueness: { scope: :parent_id }
  validates :position, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, 
            allow_nil: true
  
  scope :root_categories, -> { where(parent_id: nil).order(:position) }
  scope :ordered, -> { order(:position, :name) }
  
  def full_path
    return name if parent.nil?
    "#{parent.full_path} > #{name}"
  end
end