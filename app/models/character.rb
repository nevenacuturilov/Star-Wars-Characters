class Character < ApplicationRecord
  paginates_per 50

  has_many :votes, dependent: :destroy
end
