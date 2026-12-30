require "rails_helper"

RSpec.describe "Auth", type: :request do
  describe "POST /signup" do
    it "creates a user and returns a token" do
      post "/signup", params: { user: { email: "new@example.com", password: "password123" } }, as: :json

      expect(response).to have_http_status(:created)
      expect(response.headers["Authorization"]).to start_with("Bearer ")
      expect(response.parsed_body["user"]["email"]).to eq("new@example.com")
    end

    it "rejects an empty email" do
      post "/signup", params: { user: { email: "", password: "password123" } }, as: :json

      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe "POST /login" do
    before { create(:user, email: "me@example.com", password: "password123") }

    it "returns a token with good credentials" do
      post "/login", params: { user: { email: "me@example.com", password: "password123" } }, as: :json

      expect(response).to have_http_status(:ok)
      expect(response.headers["Authorization"]).to start_with("Bearer ")
    end

    it "rejects a wrong password" do
      post "/login", params: { user: { email: "me@example.com", password: "wrong" } }, as: :json

      expect(response).to have_http_status(:unauthorized)
    end
  end
end
