Rails.application.routes.draw do

  get '/about', to: 'pages#about'
#  get '/contact', to: 'pages#contact'

  get 'static_pages/home'
  get 'static_pages/test'
  root 'buildings#index'
  get 'sessions/new'
  get 'users/new'

#get "buildings/:id/:user_id", to: "orders#delivered"

get "buildings/:building_id/orders/delivered", to: "orders#delivered", as: "building_orders_delivered"

#  get 'building/orders#delivered'
#  get 'buildings/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"

  resources :people
  resources :residents
  resources :cars
#  resources :orders
  resources :contacts
#  resources :gates

  resources :buildings do
    resources :contacts, shallow: true
    resources :orders, shallow: true
    resources :gates, shallow: true
  end

resources :gates do
  member do
    post :activate_relay
  end
end

  get '/login',   to: 'sessions#new'
  post '/login',   to: 'sessions#create'
  get "/logout",   to: "sessions#destroy"

#  patch '/contact', to: 'contacts#update'
 # delete '/contact', to: 'contacts#destroy'

end
