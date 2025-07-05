class Api::V1::MessagesController < ApplicationController
  def create
    response = Faraday.post("http://waha:3001/send-message") do |req|
      req.headers['Content-Type'] = 'application/json'
      req.body = {
        phone: params[:phone],
        message: params[:message]
      }.to_json
    end

    render json: { status: 'sent', result: response.body }, status: :ok
  end
end
