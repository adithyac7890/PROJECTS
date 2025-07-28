# app/controllers/weather_controller.rb

require "httparty"

class WeatherController < ApplicationController
  def index
    lat = params[:lat]
    lon = params[:lon]

    unless lat.present? && lon.present?
      return render json: { error: "Missing lat/lon" }, status: :bad_request
    end

    api_key = ENV["OPENWEATHER_API_KEY"]
    unless api_key.present?
      Rails.logger.error("OPENWEATHER_API_KEY missing in ENV")
      return render json: { error: "API key missing" }, status: :internal_server_error
    end

    url = "https://api.openweathermap.org/data/2.5/weather?lat=#{lat}&lon=#{lon}&units=metric&appid=#{api_key}"

    begin
      response = HTTParty.get(url)
      if response.success?
        weather = response.parsed_response
        render json: {
          temp: weather.dig("main", "temp"),
          description: weather.dig("weather", 0, "description"),
          humidity: weather.dig("main", "humidity")
        }
      else
        Rails.logger.error("Weather API error: #{response.code} #{response.body}")
        render json: { error: "Weather API error" }, status: :bad_gateway
      end
    rescue => e
      Rails.logger.error("Weather fetch failed: #{e.message}")
      render json: { error: "Failed to get weather" }, status: :internal_server_error
    end
  end
end
