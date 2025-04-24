class CharactersController < ApplicationController
  before_action :get_character, except: %i[index populate]
  before_action :authorize_character

  def index
    @characters = Character.all.page(params[:page])
  end

  def show; end

  def destroy
    @character.destroy
    redirect_to characters_path
  end

  def populate
    SwapiService.new.call if !Character.exists? 
    redirect_to characters_path
  end

  private

  def get_character
    @character = Character.find(params[:id])
  end

  def authorize_character
    if %w[index populate].include?(params[:action])
      authorize Character
    else
      authorize @character
    end
  end
end
