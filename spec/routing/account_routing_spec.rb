require "rails_helper"

RSpec.describe "account routing", type: :routing do
  it "routes DELETE /account to accounts#destroy" do
    expect(delete: "/account").to route_to("accounts#destroy")
  end
end
