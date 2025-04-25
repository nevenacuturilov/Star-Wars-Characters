require 'rails_helper'

RSpec.describe User, type: :model do
  describe "validations" do
    it "is valid with a valid email and password" do
      user = User.new(email: "user@test.com", password: "password")
      expect(user).to be_valid
    end

    it "is invalid without an email" do
      user = User.new(password: "password")
      expect(user).to_not be_valid
    end

    it "is invalid without a password" do
      user = User.new(email: "user@test.com")
      expect(user).to_not be_valid
    end
  end

  describe "callbacks" do
    context "after_initialize" do
      it "sets the username based on the email" do
        user = User.new(email: "user@test.com", password: "password")
        expect(user.username).to eq("user")
      end
    end
  end
end
