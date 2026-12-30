require "rails_helper"

RSpec.describe "DELETE /account", type: :request do
  let!(:user) { create(:user) }

  def log_in
    post "/login", params: { user: { email: user.email, password: "password123" } }, as: :json
    response.headers["Authorization"]
  end

  it "deletes the connected user and answers 204" do
    token = log_in

    expect { delete "/account", headers: { "Authorization" => token } }
      .to change(User, :count).by(-1)
    expect(response).to have_http_status(:no_content)
  end

  it "answers 401 without a badge and keeps the user" do
    expect { delete "/account" }.not_to change(User, :count)
    expect(response).to have_http_status(:unauthorized)
  end

  it "answers 401 with a badge revoked by a logout" do
    token = log_in
    delete "/logout", headers: { "Authorization" => token }

    expect { delete "/account", headers: { "Authorization" => token } }
      .not_to change(User, :count)
    expect(response).to have_http_status(:unauthorized)
  end
end
