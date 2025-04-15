require 'rails_helper'

RSpec.describe Character, type: :model do
  let(:character) { create(:character) }

  describe "validation" do
    context "when character is valid" do
      it { expect(character).to be_valid }
    end
  end
end
