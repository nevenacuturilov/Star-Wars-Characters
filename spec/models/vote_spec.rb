require 'rails_helper'

RSpec.describe Vote, type: :model do
  describe "callbacks" do
    let(:character) { create(:character) }
    let(:user) { create(:user) }

    context "after_create" do
      it "increments the voters_count for the associated character" do
        expect { create(:vote, character: character, user: user) }.to change { character.reload.voters_count }.by(1)
      end
    end

    context "after_destroy" do
      it "decrements the voters_count for the associated character" do
        vote = create(:vote, character: character, user: user)
        expect { vote.destroy }.to change { character.reload.voters_count }.by(-1)
      end
    end
  end
end
