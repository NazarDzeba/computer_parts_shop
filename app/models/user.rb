class User < ApplicationRecord
  has_secure_password
  
  has_many :orders, dependent: :destroy
  has_many :cart_items, dependent: :destroy
  has_many :reviews, dependent: :destroy
  
  enum role: { client: 0, manager: 1, admin: 2 }
  
  validates :email, presence: true, uniqueness: { case_sensitive: false }, 
            format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :full_name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :password, length: { minimum: 8 }, 
            format: { with: /\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+\z/, 
                     message: "must include at least one lowercase letter, one uppercase letter, and one digit" },
            if: -> { new_record? || !password.nil? }
  validates :phone_number, format: { with: /\A\+?[\d\s\-\(\)]+\z/, message: "invalid format" }, 
            allow_blank: true
  
  before_save :downcase_email
  
  private
  
  def downcase_email
    self.email = email.downcase
  end
end