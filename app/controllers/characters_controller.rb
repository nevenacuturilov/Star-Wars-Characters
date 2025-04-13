class CharactersController < ApplicationController
  def index  
  end

  def populate
    SwapiService.new.call
    redirect_to characters_path
  end
end
