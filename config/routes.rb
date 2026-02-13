Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  post "/signup", to: "auth#signup"
  post "/auth/login", to: "auth#login"
  get  "/auth/logout", to: "auth#logout"

  resources :todos, only: [:index, :create, :show, :update, :destroy] do
    # index/create items
    get  "items", to: "items#index"
    post "items", to: "items#create"

    # show/update/destroy item with :iid
    get    "items/:iid", to: "items#show"
    put    "items/:iid", to: "items#update"
    delete "items/:iid", to: "items#destroy"
  end
end
