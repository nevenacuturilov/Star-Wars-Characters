class CharactersController < ApplicationController
  def index
    @characters = Character.all.page(params[:page])
  end

  def populate
    SwapiService.new.call
    redirect_to characters_path
  end
end
