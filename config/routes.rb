Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  post "/signup",     to: "auth#signup"
  post "/auth/login", to: "auth#login"
  get  "/auth/logout", to: "auth#logout"

  resources :todos, only: [:index, :create, :show, :update, :destroy] do
    resources :items, only: [:index, :create, :show, :update, :destroy]
  end
end
