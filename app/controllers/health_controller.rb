class HealthController < ApplicationController
  def index
    ActiveRecord::Base.connection.execute("SELECT 1")

    render json: {
      status: "ok",
      database: "connected",
      service: "A2M Motos API",
      environment: Rails.env,
      version: "1.0",
      timestamp: Time.current.iso8601
    }, status: :ok
  rescue StandardError => e
    render json: {
      status: "error",
      database: "disconnected",
      message: e.message
    }, status: :service_unavailable
  end
end
