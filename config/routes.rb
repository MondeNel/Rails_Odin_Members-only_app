# config/routes.rb
Rails.application.routes.draw do
  devise_for :users

  # Only the three actions we need (see the Routing guide)
  resources :posts, only: [ :new, :create, :index ]

  root "posts#index"
end
