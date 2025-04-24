require 'rails_helper'

RSpec.describe SwapiService, type: :model do
  let(:swapi_service) { SwapiService.new }

  describe "#call" do
    context "when vote is valid" do
      let(:first_character) { Character.first }
      let(:last_character) { Character.last }
      let(:films) { ["A New Hope", "The Empire Strikes Back", "Return of the Jedi", "Revenge of the Sith"] }

      before { swapi_service.call }

      it { expect(Character.count).to be 82 }

      it { expect(first_character.name).to eq "Luke Skywalker" }
      it { expect(first_character.gender).to eq "male" }
      it { expect(first_character.planet).to eq "Tatooine" }
      it { expect(first_character.films).to eq films }

      it { expect(last_character.name).to eq "Tion Medon" }
      it { expect(last_character.gender).to eq "male" }
      it { expect(last_character.planet).to eq "Utapau" }
      it { expect(last_character.films).to eq ["Revenge of the Sith"] }
    end
  end
end
