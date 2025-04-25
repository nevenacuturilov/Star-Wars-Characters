class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :character

  has_rich_text :comment
  has_one_attached :icon

  after_create do |vote|
    character = vote.character
    voters_count = character.voters_count

    character.update(voters_count: (voters_count || 0) + 1)
  end

  after_destroy do |vote|
    character = vote.character
    voters_count = character.voters_count

    character.update(voters_count: (voters_count || 0) - 1)
  end
end
