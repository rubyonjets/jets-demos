Jets.application.routes.draw do
  get "orders", to: "orders#index"
  post "orders/preview", to: "orders#preview"
  get "orders/:id", to: "orders#show"
end
