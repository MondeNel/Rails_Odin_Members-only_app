# config/routes.rb
Rails.application.routes.draw do
  devise_for :users

  # Define routes for posts, limiting to only the actions we need
  resources :posts, only: [ :index, :new, :create, :edit, :update, :destroy ]

  root "posts#index"
end
