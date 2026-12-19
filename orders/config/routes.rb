Jets.application.routes.draw do
  get "up" => "jets/health#show", as: :jets_health_check
  get "orders/:id/pickup", to: "orders#pickup"
  get "orders", to: "orders#index"
  post "orders/preview", to: "orders#preview"
  get "orders/:id", to: "orders#show"
end
