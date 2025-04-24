require 'rails_helper'

RSpec.describe VotePolicy, type: :policy do
  subject { described_class.new(user, vote) }

  let(:user) { create(:user) }
  let(:vote) { create(:vote, user: user) }

  context "when a vote belongs to a user" do
    it { is_expected.to permit_action(:new) }
    it { is_expected.to permit_action(:create) }
    it { is_expected.to permit_action(:edit) }
    it { is_expected.to permit_action(:update) }
    it { is_expected.to permit_action(:destroy) }
  end

  context "when a vote doesn't belong to a user" do
    let(:new_user) { create(:user) }
    let(:vote) { create(:vote, user: new_user) }
  
    it { is_expected.to permit_action(:new) }
    it { is_expected.to permit_action(:create) }
    it { is_expected.to forbid_action(:edit) }
    it { is_expected.to forbid_action(:update) }
    it { is_expected.to forbid_action(:destroy) }
  end
end
