require 'swagger_helper'

RSpec.describe 'Todo API V1', type: :request do

  ############################
  # AUTHENTICATION
  ############################

  path '/signup' do
    post 'Signup user' do
      tags 'Authentication'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          email: { type: :string },
          password: { type: :string }
        },
        required: ['name', 'email', 'password']
      }

      response '201', 'User created' do
        let(:user) { { name: 'Swagger', email: 'swagger@test.com', password: '123456' } }
        run_test!
      end
    end
  end

  path '/auth/login' do
    post 'Login user' do
      tags 'Authentication'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :credentials, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          password: { type: :string }
        },
        required: ['email', 'password']
      }

      response '200', 'Login successful' do
        let(:credentials) { { email: 'swagger@test.com', password: '123456' } }
        run_test!
      end
    end
  end

  path '/auth/logout' do
    get 'Logout user' do
      tags 'Authentication'
      produces 'application/json'

      response '200', 'Logout successful' do
        run_test!
      end
    end
  end

  ############################
  # TODOS
  ############################

  path '/todos' do
    get 'List all todos and items' do
      tags 'Todos'
      produces 'application/json'

      response '200', 'Todos retrieved' do
        run_test!
      end
    end

    post 'Create a todo' do
      tags 'Todos'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :todo, in: :body, schema: {
        type: :object,
        properties: {
          title: { type: :string }
        },
        required: ['title']
      }

      response '201', 'Todo created' do
        let(:todo) { { title: 'Swagger Todo' } }
        run_test!
      end
    end
  end

  path '/todos/{id}' do
    parameter name: :id, in: :path, type: :integer

    get 'Get a todo' do
      tags 'Todos'
      produces 'application/json'

      response '200', 'Todo found' do
        let(:id) { 1 }
        run_test!
      end
    end

    put 'Update a todo' do
      tags 'Todos'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :todo, in: :body, schema: {
        type: :object,
        properties: {
          title: { type: :string }
        }
      }

      response '200', 'Todo updated' do
        let(:id) { 1 }
        let(:todo) { { title: 'Updated Swagger Todo' } }
        run_test!
      end
    end

    delete 'Delete a todo and its items' do
      tags 'Todos'
      produces 'application/json'

      response '204', 'Todo deleted' do
        let(:id) { 1 }
        run_test!
      end
    end
  end

  ############################
  # ITEMS
  ############################

  path '/todos/{id}/items' do
    parameter name: :id, in: :path, type: :integer

    post 'Create a todo item' do
      tags 'Items'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          done: { type: :boolean }
        },
        required: ['name']
      }

      response '201', 'Item created' do
        let(:id) { 1 }
        let(:item) { { name: 'Swagger Item', done: false } }
        run_test!
      end
    end
  end

  path '/todos/{id}/items/{iid}' do
    parameter name: :id, in: :path, type: :integer
    parameter name: :iid, in: :path, type: :integer

    get 'Get a todo item' do
      tags 'Items'
      produces 'application/json'

      response '200', 'Item found' do
        let(:id) { 1 }
        let(:iid) { 1 }
        run_test!
      end
    end

    put 'Update a todo item' do
      tags 'Items'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          done: { type: :boolean }
        }
      }

      response '200', 'Item updated' do
        let(:id) { 1 }
        let(:iid) { 1 }
        let(:item) { { done: true } }
        run_test!
      end
    end

    delete 'Delete a todo item' do
      tags 'Items'
      produces 'application/json'

      response '204', 'Item deleted' do
        let(:id) { 1 }
        let(:iid) { 1 }
        run_test!
      end
    end
  end

end
