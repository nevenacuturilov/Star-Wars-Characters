require 'rails_helper'

RSpec.describe User, type: :model do
  let(:user) { create(:user) }

  describe "validation" do
    context "when user is valid" do
      it { expect(user).to be_valid }
    end

    context "when user is not valid" do
      context "when email is not valid" do
        it { expect { User.create!(email: "email", password: "password") }.to raise_error(ActiveRecord::RecordInvalid, "Validation failed: Email is invalid") }
      end

      context "when password is nil" do
        it { expect { User.create!(email: "email@test.com") }.to raise_error(ActiveRecord::RecordInvalid, "Validation failed: Password can't be blank") }
      end
    end
  end
end
