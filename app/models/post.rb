class Post < ApplicationRecord
  belongs_to :user

  validates :title, presence: true, length: { maximum: 100 }
  validates :body,  presence: true

  # True when the given user wrote this post (nil-safe for guests)
  def owned_by?(user)
    user.present? && user_id == user.id
  end
end
