require 'rails_helper'

RSpec.describe CharacterPolicy, type: :policy do
  subject { described_class.new(user, character) }

  let(:user) { create(:user) }
  let(:character) { create(:character) }

  context "when a user isn't an admin" do
    it { is_expected.to permit_action(:index) }
    it { is_expected.to permit_action(:show) }
    it { is_expected.to forbid_action(:destroy) }
    it { is_expected.to forbid_action(:populate) }
  end

  context "when a user is an admin" do
    let(:user) { create(:user, admin: true) }

    it { is_expected.to permit_action(:index) }
    it { is_expected.to permit_action(:show) }
    it { is_expected.to permit_action(:destroy) }
    it { is_expected.to permit_action(:populate) }
  end
end
