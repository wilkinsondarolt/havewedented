# frozen_string_literal: true

Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :players, only: [ :index ]
  resource :rivalry, only: [ :show ]

  get "search", to: redirect { |_params, request|
    sides = request.query_parameters["search"]
    query = sides.is_a?(Hash) ? sides.slice("player", "opponent").to_query : ""
    [ "/rivalry", query.presence ].compact.join("?")
  }

  root "rivalries#show"
end
