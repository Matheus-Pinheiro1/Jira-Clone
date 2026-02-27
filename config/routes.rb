Rails.application.routes.draw do
  root "pages#home"

  get  "/signup", to: "users#new"
  post "/signup", to: "users#create"

  get  "/login",  to: "sessions#new"
  post "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  get "/account", to: "account#show"

  get  "/password", to: "passwords#edit"
  patch "/password", to: "passwords#update"

  resources :reminders, only: [:index, :create, :edit, :update, :destroy] do
    member do
      patch :complete
    end
  end
end
