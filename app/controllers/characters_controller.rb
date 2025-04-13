class CharactersController < ApplicationController
  def index
    @characters = Character.all.page(params[:page])
  end

  def destroy
    @character = Character.find(params[:id])
    @character.destroy
    redirect_to characters_path
  end

  def populate
    SwapiService.new.call
    redirect_to characters_path
  end
end
