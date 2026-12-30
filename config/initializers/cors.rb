Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins "https://next.tremic.fr", "http://localhost:5173"

    resource "*",
      headers: :any,
      expose: [ "Authorization" ],
      methods: %i[get post put patch delete options head],
      max_age: 600
  end
end
