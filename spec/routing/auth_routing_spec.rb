require "rails_helper"

RSpec.describe "Auth routes", type: :routing do
  it "routes the sign up" do
    expect(post: "/signup").to be_routable
  end

  it "routes the login" do
    expect(post: "/login").to be_routable
  end

  it "routes the logout" do
    expect(delete: "/logout").to be_routable
  end
end
