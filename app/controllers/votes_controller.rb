class VotesController < ApplicationController
  before_action :set_character
  before_action :set_vote, except: %i[new create]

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

  def edit; end

  def update
    respond_to do |format|
      if @vote.update(vote_params)
        format.turbo_stream
        format.html { redirect_to character_path(@character) }
      else
        format.html { render :edit }
      end
    end
  end

  def destroy
    @vote.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to character_path(@character) }
    end
  end

  private

  def vote_params
    params.require(:vote).permit(:value, :comment, :icon)
  end

  def set_character
    @character = Character.find(params[:character_id])
  end

  def set_vote
    @vote = Vote.find(params[:id])
  end
end
