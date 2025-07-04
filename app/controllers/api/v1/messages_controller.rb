response = Faraday.post("http://waha:3001/send-message") do |req|
  req.headers['Content-Type'] = 'application/json'
  req.body = {
    phone: params[:phone],
    message: params[:message]
  }.to_json
end
