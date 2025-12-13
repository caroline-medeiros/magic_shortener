Rails.application.routes.draw do
  root "links#new"

  post "/links", to: "links#create"
  get "/links",  to: "links#index"


  get "/:code", to: "links#show"
end
