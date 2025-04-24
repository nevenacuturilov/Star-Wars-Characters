class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :validatable

  has_many :votes

  after_initialize do |user|
    user.username = user.email.partition("@").first
  end
end
