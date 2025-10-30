require 'rails_helper'

RSpec.describe "Shortapis Controller", type: :request do

  describe "GET index" do
    let!(:shortapi) { create(:shortapi, original_url: "http://shortend-url.com") }

    it "responds successfully and lists short urls" do
      get shortapi_path
      expect(response).to have_http_status(:ok)

      expect(response.body).to include("http://shortend-url.com")
    end
  end

  describe "GET new" do
    it "renders new form" do
      get new_shortapi_path
      expect(response).to have_http_status(:ok)

    end
  end

  describe "POST create" do
    context "with valid params" do
      let(:valid_params) { { shortapi: { original_url: "http://shortend-url.com" } } }

      it "creates a ShortUrl" do
        expect {
          post shortapi_path, params: valid_params
        }.to change(Shortapi, :count).by(1)

        expect(response).to have_http_status(:found)
        expect(response).to redirect_to(shortapi_url(Shortapi.last))
      end
    end

    context "with invalid params" do
      it "short url unprocessable_entity" do
        expect {
          post shortapi_path, params: { shortapi: { original_url: "" } }
        }.not_to change(ShortUrl, :count)

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "GET show" do
    let!(:shortapi) { create(:shortapi, original_url: "http://shortend-url.com", short_url: "wjkls") }

    it "show short path in view" do
      get shortapi_path(shortapi)
      expect(response).to have_http_status(:ok)

      expect(response.body).to include("/short/#{short_url.short_url}")
    end
  end
end
