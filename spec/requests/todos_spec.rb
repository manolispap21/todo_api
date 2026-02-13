require 'rails_helper'

RSpec.describe "Todos API", type: :request do

  let!(:user) do
    User.create!(
      name: "Manolis",
      email: "manolis@test.com",
      password: "123456"
    )
  end

  let!(:other_user) do
    User.create!(
      name: "Other",
      email: "other@test.com",
      password: "123456"
    )
  end

  let!(:user_todos) do
    3.times.map do |i|
      user.todos.create!(title: "User Todo #{i}")
    end
  end

  let!(:other_todos) do
    2.times.map do |i|
      other_user.todos.create!(title: "Other Todo #{i}")
    end
  end

  let(:token) { JsonWebToken.encode(user_id: user.id) }

  describe "GET /todos" do
    context "when request has valid token" do
      before do
        get "/todos", headers: { "Authorization": "Bearer #{token}" }
      end

      it "returns status 200" do
        expect(response).to have_http_status(:ok)
      end

      it "returns only current user's todos" do
        json = JSON.parse(response.body)
        expect(json.size).to eq(3)
      end
    end

    context "when request has no token" do
      before { get "/todos" }

      it "returns status 401" do
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
  describe "POST /todos" do
    let(:token) { JsonWebToken.encode(user_id: user.id) }

    context "when request is valid" do
      before do
        post "/todos",
             params: { title: "New Todo" },
             headers: { "Authorization": "Bearer #{token}" }
      end

      it "creates a todo" do
        expect(user.todos.count).to eq(4)
      end

      it "returns status 201" do
        expect(response).to have_http_status(:created)
      end
    end

    context "when request has no token" do
      before { post "/todos", params: { title: "New Todo" } }

      it "returns 401" do
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
  describe "GET /todos/:id" do
    let(:token) { JsonWebToken.encode(user_id: user.id) }
    let(:todo) { user.todos.first }

    context "when todo belongs to current user" do
      before do
        get "/todos/#{todo.id}",
            headers: { "Authorization": "Bearer #{token}" }
      end

      it "returns status 200" do
        expect(response).to have_http_status(:ok)
      end

      it "returns the correct todo" do
        json = JSON.parse(response.body)
        expect(json["id"]).to eq(todo.id)
      end
    end

    context "when todo belongs to another user" do
      before do
        get "/todos/#{other_todos.first.id}",
            headers: { "Authorization": "Bearer #{token}" }
      end

      it "returns 404" do
        expect(response).to have_http_status(:not_found)
      end
    end

    context "when no token is provided" do
      before { get "/todos/#{todo.id}" }

      it "returns 401" do
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
  describe "PUT /todos/:id" do
    let(:token) { JsonWebToken.encode(user_id: user.id) }
    let(:todo) { user.todos.first }

    context "when todo belongs to current user" do
      before do
        put "/todos/#{todo.id}",
            params: { title: "Updated Title" },
            headers: { "Authorization": "Bearer #{token}" }
      end

      it "updates the todo" do
        expect(todo.reload.title).to eq("Updated Title")
      end

      it "returns status 200" do
        expect(response).to have_http_status(:ok)
      end
    end

    context "when todo belongs to another user" do
      before do
        put "/todos/#{other_todos.first.id}",
            params: { title: "Hacked" },
            headers: { "Authorization": "Bearer #{token}" }
      end

      it "returns 404" do
        expect(response).to have_http_status(:not_found)
      end
    end

    context "when no token is provided" do
      before do
        put "/todos/#{todo.id}", params: { title: "No Token" }
      end

      it "returns 401" do
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
  describe "DELETE /todos/:id" do
    let(:token) { JsonWebToken.encode(user_id: user.id) }
    let(:todo) { user.todos.first }

    context "when todo belongs to current user" do
      before do
        delete "/todos/#{todo.id}",
               headers: { "Authorization": "Bearer #{token}" }
      end

      it "deletes the todo" do
        expect { todo.reload }.to raise_error(ActiveRecord::RecordNotFound)
      end

      it "returns status 204" do
        expect(response).to have_http_status(:no_content)
      end
    end

    context "when todo belongs to another user" do
      before do
        delete "/todos/#{other_todos.first.id}",
               headers: { "Authorization": "Bearer #{token}" }
      end

      it "returns 404" do
        expect(response).to have_http_status(:not_found)
      end
    end

    context "when no token is provided" do
      before { delete "/todos/#{todo.id}" }

      it "returns 401" do
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end