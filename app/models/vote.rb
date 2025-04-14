class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :character

  has_rich_text :comment
end
