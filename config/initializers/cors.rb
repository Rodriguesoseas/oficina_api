allowed_origins = ENV.fetch("CORS_ORIGINS", nil)

if Rails.env.production? && allowed_origins.blank?
  raise "CORS_ORIGINS environment variable must be set in production"
end

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins allowed_origins || "*"

    resource "*",
      headers: :any,
      methods: [ :get, :post, :put, :patch, :delete, :options, :head ]
  end
end
