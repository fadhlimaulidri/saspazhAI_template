module Web
  class SessionsController < ApplicationController
    layout false

    def login
      # akan render login.html.erb
    end

    def google_auth
      auth = request.env['omniauth.auth']

      user = User.find_or_create_by(email: auth.info.email) do |u|
        u.name = auth.info.name
        u.provider = auth.provider
        u.uid = auth.uid
        u.image_url = auth.info.image
      end

      session[:user_id] = user.id
      redirect_to root_path, notice: "Login berhasil sebagai #{user.name}"
    end

    def destroy
      session[:user_id] = nil
      redirect_to root_path, notice: "Berhasil logout"
    end
  end
end
