# config/routes.rb

Rails.application.routes.draw do
  devise_for :users, controllers: { omniauth_callbacks: 'users/omniauth_callbacks' }

  namespace :api do
    namespace :v1 do
      resources :messages, only: [:create]
    end
  end

  # Your root path
  root to: 'web/sessions#login'

  # OmniAuth Callbacks (GET and POST are both common for callbacks)
  # Ensure your callback action is correctly named 'google_auth' in Web::SessionsController
  
  # If omniauth-rails_csrf_protection is properly set up, it will handle
  # the GET '/auth/:provider' request automatically.

  get '/logout', to: 'web/sessions#destroy'
end