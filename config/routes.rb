Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      resources :clientes, only: [ :index, :show, :create, :update, :destroy ]

      resources :motos, only: [ :show, :create ] do
        collection do
          get :busca
        end
      end

      resources :tipo_servicos, only: [ :index ]

      resources :item_estoques, only: [ :index, :show, :create, :update ]
      resources :ordem_servicos, only: [ :show, :create, :update, :destroy ] do
        collection do
          get :recentes
          get :prazos
          post :rapido
        end
        member do
          patch :status
        end
      end

      resource :dashboard, only: [:show]
    end
  end
end
