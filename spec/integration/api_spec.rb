require 'swagger_helper'

RSpec.describe 'Todo API V1', type: :request do

  let!(:user) do
    User.create!(
      name: 'Swagger',
      email: 'swagger@test.com',
      password: '123456'
    )
  end

  let(:token) do
    post '/auth/login', params: {
      email: 'swagger@test.com',
      password: '123456'
    }

    JSON.parse(response.body)['token']
  end

  let(:Authorization) { "Bearer #{token}" }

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
        let(:user) { { name: 'New User', email: 'new@test.com', password: '123456' } }
        run_test!
      end
    end
  end

  path '/todos' do
    get 'List all todos' do
      tags 'Todos'
      produces 'application/json'
      security [ bearerAuth: [] ]

      response '200', 'Todos retrieved' do
        run_test!
      end
    end

    post 'Create a todo' do
      tags 'Todos'
      consumes 'application/json'
      produces 'application/json'
      security [ bearerAuth: [] ]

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

    let!(:todo_record) { user.todos.create!(title: 'Test Todo') }
    let(:id) { todo_record.id }

    get 'Get a todo' do
      tags 'Todos'
      produces 'application/json'
      security [ bearerAuth: [] ]

      response '200', 'Todo found' do
        run_test!
      end
    end

    put 'Update a todo' do
      tags 'Todos'
      consumes 'application/json'
      produces 'application/json'
      security [ bearerAuth: [] ]

      parameter name: :todo, in: :body, schema: {
        type: :object,
        properties: {
          title: { type: :string }
        }
      }

      response '200', 'Todo updated' do
        let(:todo) { { title: 'Updated Todo' } }
        run_test!
      end
    end

    delete 'Delete a todo' do
      tags 'Todos'
      produces 'application/json'
      security [ bearerAuth: [] ]

      response '204', 'Todo deleted' do
        run_test!
      end
    end
  end

  path '/todos/{id}/items' do
    parameter name: :id, in: :path, type: :integer

    let!(:todo_record) { user.todos.create!(title: 'Todo with Items') }
    let(:id) { todo_record.id }

    post 'Create a todo item' do
      tags 'Items'
      consumes 'application/json'
      produces 'application/json'
      security [ bearerAuth: [] ]

      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          done: { type: :boolean }
        },
        required: ['name']
      }

      response '201', 'Item created' do
        let(:item) { { name: 'Swagger Item', done: false } }
        run_test!
      end
    end
  end

  path '/todos/{id}/items/{item_id}' do
    parameter name: :id, in: :path, type: :integer
    parameter name: :item_id, in: :path, type: :integer

    let!(:todo_record) { user.todos.create!(title: 'Todo with Item') }
    let!(:item_record) { todo_record.items.create!(name: 'Test Item', done: false) }

    let(:id) { todo_record.id }
    let(:item_id) { item_record.id }

    get 'Get a todo item' do
      tags 'Items'
      produces 'application/json'
      security [ bearerAuth: [] ]

      response '200', 'Item found' do
        run_test!
      end
    end

    put 'Update a todo item' do
      tags 'Items'
      consumes 'application/json'
      produces 'application/json'
      security [ bearerAuth: [] ]

      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          done: { type: :boolean }
        }
      }

      response '200', 'Item updated' do
        let(:item) { { done: true } }
        run_test!
      end
    end

    delete 'Delete a todo item' do
      tags 'Items'
      produces 'application/json'
      security [ bearerAuth: [] ]

      response '204', 'Item deleted' do
        run_test!
      end
    end
  end

end
