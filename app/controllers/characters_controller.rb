class CharactersController < ApplicationController
  def index
    @characters = Character.all
  end

  def populate
    SwapiService.new.call
    redirect_to characters_path
  end
end
