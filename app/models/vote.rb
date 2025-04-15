class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :character

  has_rich_text :comment
  has_one_attached :icon

  after_save do |vote|
    character = vote.character
    voters_count = character.voters_count

    if voters_count == nil
      character.update(voters_count: 1)
    else
      character.update(voters_count: character.voters_count + 1)
    end
  end
end
