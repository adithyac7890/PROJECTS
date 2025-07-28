Rails.application.routes.draw do
  root "sos_reports#index"

  # Clean paths
  get "/dashboard", to: "dashboard#index"
  get "/weather", to: "weather#index"
  get "/weather/map", to: "weather#map"
  get "/home/index", to: "home#index"

  resources :sos_reports
end
