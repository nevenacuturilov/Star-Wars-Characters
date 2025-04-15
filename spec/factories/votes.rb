FactoryBot.define do
  factory :vote do
    user
    character
    value { rand(1..10) }
    comment { "Comment" }
  end
end
