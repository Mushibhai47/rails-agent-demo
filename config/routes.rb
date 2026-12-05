Rails.application.routes.draw do
  post "/orders/quote", to: "orders#quote"
end
