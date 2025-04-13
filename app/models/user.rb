class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :validatable

  after_initialize do |user|
    user.username = user.email.split("@")[0]
  end
end
