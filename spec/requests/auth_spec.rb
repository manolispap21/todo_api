require 'rails_helper'

RSpec.describe "Authentication", type: :request do

  # =========================
  # SIGNUP
  # =========================
  describe "POST /signup" do
    let(:valid_params) do
      {
        name: "Manolis",
        email: "manolis@test.com",
        password: "123456"
      }
    end

    context "when request is valid" do
      before { post "/signup", params: valid_params }

      it "creates a user" do
        expect(User.count).to eq(1)
      end

      it "returns status 201" do
        expect(response).to have_http_status(:created)
      end

      it "returns the created user" do
        json = JSON.parse(response.body)
        expect(json["email"]).to eq("manolis@test.com")
      end
    end

    context "when email already exists" do
      before do
        User.create!(valid_params)
        post "/signup", params: valid_params
      end

      it "returns status 422" do
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end


  # =========================
  # LOGIN
  # =========================
  describe "POST /auth/login" do
    let!(:user) do
      User.create!(
        name: "Manolis",
        email: "manolis@test.com",
        password: "123456"
      )
    end

    context "when credentials are valid" do
      before do
        post "/auth/login", params: {
          email: "manolis@test.com",
          password: "123456"
        }
      end

      it "returns status 200" do
        expect(response).to have_http_status(:ok)
      end

      it "returns a token" do
        json = JSON.parse(response.body)
        expect(json["token"]).to_not be_nil
      end
    end

    context "when credentials are invalid" do
      before do
        post "/auth/login", params: {
          email: "manolis@test.com",
          password: "wrongpass"
        }
      end

      it "returns status 401" do
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
