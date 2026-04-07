Rails.application.routes.draw do
  devise_for :users, controllers: {
    sessions: "users/sessions",
    registrations: "users/registrations"
  }

  resources :friends

  get "home/about"
  # root "home#index"
  root "friends#index"
end
