class CharactersController < ApplicationController
  before_action :get_character, except: [:index, :populate]
  
  def index
    @characters = Character.all.page(params[:page])
  end

  def show; end

  def destroy
    @character.destroy
    redirect_to characters_path
  end

  def populate
    SwapiService.new.call
    redirect_to characters_path
  end

  private

  def get_character
    @character = Character.find(params[:id])
  end
end
