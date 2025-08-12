Rails.application.routes.draw do
  get "tests/index"
  root "tests#index"
  get "up" => "rails/health#show", as: :rails_health_check
end
