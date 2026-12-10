Rails.application.routes.draw do
  root "dashboard#show"

  get    "signup", to: "users#new"
  post   "signup", to: "users#create"
  get    "login",  to: "sessions#new"
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resources :skills, except: [:show]
  resources :offers
  resources :help_requests

  resources :matches, only: [:index, :show, :new, :create, :update] do
    resources :tutoring_sessions, only: [:new, :create]
  end

  resources :tutoring_sessions, only: [:index, :show] do
    member do
      patch :complete
      patch :cancel
      patch :rate
    end
  end

  get "report", to: "reports#show"
  get "up" => "rails/health#show", as: :rails_health_check
end
