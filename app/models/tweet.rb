class Tweet < ApplicationRecord
  belongs_to :user, optional: true   # マイグレーション状況により optional にできる

  has_many :likes, dependent: :destroy
  has_many :like_users, through: :likes, source: :user

  def like(user)
    likes.create(user_id: user.id) unless liked?(user)
  end

  def unlike(user)
    likes.find_by(user_id: user.id)&.destroy
  end

  def liked?(user)
    return false if user.nil?
    like_users.exists?(user.id)
  end
end
