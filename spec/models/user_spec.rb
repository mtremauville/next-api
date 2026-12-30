require "rails_helper"

RSpec.describe User, type: :model do
  it "is valid with an email and a password" do
    expect(build(:user)).to be_valid
  end

  it "is invalid without an email" do
    expect(build(:user, email: nil)).not_to be_valid
  end

  it "is invalid with a short password" do
    expect(build(:user, password: "abc")).not_to be_valid
  end

  it "is invalid with a duplicate email" do
    create(:user, email: "same@example.com")
    expect(build(:user, email: "same@example.com")).not_to be_valid
  end

  it "gets a jti when created" do
    expect(create(:user).jti).to be_present
  end
end
