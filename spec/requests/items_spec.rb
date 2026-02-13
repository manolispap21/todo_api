require 'rails_helper'

RSpec.describe "Items API", type: :request do
  let!(:user) do
    User.create!(name: "Manolis", email: "manolis@test.com", password: "123456")
  end

  let!(:other_user) do
    User.create!(name: "Other", email: "other@test.com", password: "123456")
  end

  let!(:todo) { user.todos.create!(title: "User Todo") }
  let!(:other_todo) { other_user.todos.create!(title: "Other Todo") }

  let!(:items) do
    3.times.map { |i| todo.items.create!(name: "Item #{i}") }
  end

  let!(:other_items) do
    2.times.map { |i| other_todo.items.create!(name: "Other Item #{i}") }
  end

  let(:token) { JsonWebToken.encode(user_id: user.id) }

  describe "GET /todos/:todo_id/items" do
    context "when request is valid" do
      before do
        get "/todos/#{todo.id}/items",
            headers: { "Authorization": "Bearer #{token}" }
      end

      it "returns status 200" do
        expect(response).to have_http_status(:ok)
      end

      it "returns only items of that todo" do
        json = JSON.parse(response.body)
        expect(json.size).to eq(3)
      end
    end

    context "when todo belongs to another user" do
      before do
        get "/todos/#{other_todo.id}/items",
            headers: { "Authorization": "Bearer #{token}" }
      end

      it "returns 404" do
        expect(response).to have_http_status(:not_found)
      end
    end

    context "when no token is provided" do
      before { get "/todos/#{todo.id}/items" }

      it "returns 401" do
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
