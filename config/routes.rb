Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check

  resources :movies, only: %i[index]
  root "movies#index"
end
