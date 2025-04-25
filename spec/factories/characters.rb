FactoryBot.define do
  factory :character do
    name { "Name" }
    gender { "Male" }
    planet { "Planet" }
    voters_count { 0 }
    films { ["Film 1", "Film 2"] }
  end
end
