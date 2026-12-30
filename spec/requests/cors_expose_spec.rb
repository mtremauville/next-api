require "rails_helper"

RSpec.describe "CORS exposed headers", type: :request do
  it "lets the front read the Authorization header" do
    create(:user, email: "me@example.com", password: "password123")

    post "/login",
      params: { user: { email: "me@example.com", password: "password123" } },
      headers: { "Origin" => "https://next.tremic.fr" },
      as: :json

    expect(response.headers["Access-Control-Expose-Headers"]).to include("Authorization")
  end
end
