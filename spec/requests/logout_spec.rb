require "rails_helper"

RSpec.describe "DELETE /logout", type: :request do
  it "logs the user out and revokes the token" do
    user = create(:user, email: "me@example.com", password: "password123")
    old_jti = user.jti
    post "/login", params: { user: { email: "me@example.com", password: "password123" } }, as: :json
    token = response.headers["Authorization"]

    delete "/logout", headers: { "Authorization" => token }, as: :json

    expect(response).to have_http_status(:no_content)
    expect(user.reload.jti).not_to eq(old_jti)
  end
end
