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
get "buildings/:building_id/gates/mail", to: "gates#mail", as: "building_gates_mail"

get "buildings/:building_id/cars", to: "cars#building_cars", as: "building_cars"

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
    resources :visitors, shallow: true 

    get 'mailbox', to: 'buildings#mailbox', as: 'mailbox'

    # Rotas para o sistema de visitas
    resources :appointments do
      member do
        patch :encerrar
        patch :cancelar
      end
    end

  end

  # New route for mail gates
  get 'gates/mail', to: 'gates#mail_gates', as: 'mail_gates'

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
