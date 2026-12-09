class User < ApplicationRecord
  # Devise modules handle hashing (bcrypt), validation, and sessions
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :posts, dependent: :destroy   # Remove a user's posts if the user is deleted

  validates :name, presence: true
end
