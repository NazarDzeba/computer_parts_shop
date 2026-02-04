Rails.application.routes.draw do
  get 'signup', to: 'users#new'
  post 'signup', to: 'users#create'
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  
  root 'home#index'
  
  resources :users, only: [:show, :edit, :update] do
    member do
      get :orders
    end
  end
  
  resources :products, only: [:index, :show] do
    collection do
      get :search
    end
    resources :reviews, only: [:create, :destroy]
  end
  
  resources :categories, only: [:index, :show]
  
  resource :cart, only: [:show] do
    member do
      post 'add_item/:product_id', to: 'carts#add_item', as: 'add_item_to'
      patch 'update_item/:product_id', to: 'carts#update_item', as: 'update_item_in'
      delete 'remove_item/:product_id', to: 'carts#remove_item', as: 'remove_item_from'
      delete 'clear', to: 'carts#clear'
    end
  end
  
  resources :orders, only: [:index, :show, :create, :new] do
    member do
      patch :cancel
    end
  end
  
  namespace :admin do
    root 'dashboard#index'
    resources :products
    resources :categories
    resources :orders, only: [:index, :show, :update]
    resources :users, only: [:index, :show, :update]
  end
  
  match '/404', to: 'errors#not_found', via: :all
  match '/500', to: 'errors#internal_server_error', via: :all
end