require "rails_helper"

RSpec.describe "CORS", type: :request do
  def preflight(origin)
    options "/up", headers: { "Origin" => origin, "Access-Control-Request-Method" => "GET" }
    response.headers["Access-Control-Allow-Origin"]
  end

  it "allows the production front" do
    expect(preflight("https://next.tremic.fr")).to eq("https://next.tremic.fr")
  end

  it "allows the local dev front" do
    expect(preflight("http://localhost:5173")).to eq("http://localhost:5173")
  end

  it "rejects any other origin" do
    expect(preflight("https://evil.example")).to be_nil
  end
end
