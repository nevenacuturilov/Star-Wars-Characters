FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@test.com" }
    password { "password" }
    sequence(:username) { |n| "user#{n}" }
    admin { false }
  end
end
