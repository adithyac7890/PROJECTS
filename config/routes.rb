Rails.application.routes.draw do
  root "sos_reports#index"

  get "/dashboard", to: "dashboard#index"
  get "/weather", to: "weather#index"  # ✅ KEEP ONLY THIS

  resources :sos_reports
end
