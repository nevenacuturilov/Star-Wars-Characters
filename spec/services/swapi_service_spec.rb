require 'rails_helper'

RSpec.describe SwapiService, type: :model do
  describe "#call" do
    let(:results) do
      [
        {
          name: "Luke Skywalker",
          gender: "male",
          homeworld: "https://swapi.dev/api/planets/1/",
          films: [
            "https://swapi.dev/api/films/1/",
            "https://swapi.dev/api/films/2/",
            "https://swapi.dev/api/films/3/",
            "https://swapi.dev/api/films/4/"
          ]
        }
      ]
    end

    before do
      stub_const("ENV", ENV.to_h.merge("BASE_URL" => "https://swapi.dev/api/people/"))

      stub_request(:get, "https://swapi.dev/api/people/")
        .to_return(body: { results: results, next: nil }.to_json)

      stub_request(:get, "https://swapi.dev/api/planets/1/")
        .to_return(body: { name: "Tatooine" }.to_json)

      stub_request(:get, "https://swapi.dev/api/films/1/")
        .to_return(body: { title: "A New Hope" }.to_json)

      stub_request(:get, "https://swapi.dev/api/films/2/")
        .to_return(body: { title: "The Empire Strikes Back" }.to_json)
      
      stub_request(:get, "https://swapi.dev/api/films/3/")
        .to_return(body: { title: "Return of the Jedi" }.to_json)

      stub_request(:get, "https://swapi.dev/api/films/4/")
        .to_return(body: { title: "Revenge of the Sith" }.to_json)
    end

    let(:films) { ["A New Hope", "The Empire Strikes Back", "Return of the Jedi", "Revenge of the Sith"] }

    it "creates records with correct attributes" do
      expect { SwapiService.new.call }.to change { Character.count }.by(1)

      character = Character.first
      expect(character.name).to eq("Luke Skywalker")
      expect(character.gender).to eq("male")
      expect(character.planet).to eq("Tatooine")
      expect(character.films).to match_array(films)
    end
  end
end
