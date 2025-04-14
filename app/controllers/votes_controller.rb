class VotesController < ApplicationController
  before_action :set_character

  def new
    @vote = Vote.new
  end

  def create
    @vote = @character.votes.new(vote_params.merge({ user: current_user }))

    respond_to do |format|
      if @vote.save
        format.turbo_stream
        format.html { redirect_to character_path(@character) }
      else
        format.html { render :new }
      end
    end
  end

  private

  def vote_params
    params.require(:vote).permit(:value)
  end

  def set_character
    @character = Character.find(params[:character_id])
  end
end
