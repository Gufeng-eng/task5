Rails.application.routes.draw do
  root "tickets#index"

  resources :rooms
  resources :tickets

  get "up" => "rails/health#show", as: :rails_health_check
end
