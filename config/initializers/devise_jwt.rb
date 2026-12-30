Devise.setup do |config|
  config.navigational_formats = []
  config.skip_session_storage = [ :http_auth, :params_auth ]

  config.jwt do |jwt|
    jwt.secret = Rails.application.secret_key_base
    jwt.dispatch_requests = [ [ "POST", %r{^/login$} ], [ "POST", %r{^/signup$} ] ]
    jwt.revocation_requests = [ [ "DELETE", %r{^/logout$} ] ]
    jwt.expiration_time = 1.day.to_i
  end
end
