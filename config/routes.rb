Rails.application.routes.draw do
  resources :users, only: [:index, :new, :create, :destroy]
  resources :tweets, only: [:index, :create, :destroy]
  resources :likes, only: [:create, :destroy]

  root 'top#main'

  get 'top/login', to: 'top#login_form', as: 'login_form'
  post 'top/login', to: 'top#login'
  get 'top/logout', to: 'top#logout', as: 'logout'
end
