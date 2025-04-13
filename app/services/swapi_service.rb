require 'dotenv/load'

class SwapiService
  def initialize; end

  def call
    base_url = ENV["BASE_URL"]

    while(base_url) do
      body = parse_response_body(base_url)
      results = body["results"]

      ActiveRecord::Base.transaction do
        results.each do |result|
          name = result["name"]
          gender = result["gender"]
          
          planet_url = result["homeworld"]
          planet_body = parse_response_body(planet_url)
          planet_name = planet_body["name"]

          films = []

          result["films"].each do |film_url|
            film_title = parse_response_body(film_url)["title"]
            films << film_title
          end

          Character.create!(name: name, gender: gender, planet: planet_name, films: films)
        end
      end

      base_url = body["next"]
    end
  end

  private

  def parse_response_body(url)
    response = HTTParty.get(url)
    JSON.parse(response.body)
  end
end
