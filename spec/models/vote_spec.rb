require 'rails_helper'

RSpec.describe Vote, type: :model do
  let(:user) { create(:user) }
  let(:character) { create(:character) }
  let(:vote) { create(:vote, user: user, character: character) }

  describe "validation" do
    context "when vote is valid" do
      it { expect(vote).to be_valid }
    end
  end
end
