require "net/http"
require "uri"
require "json"

class WeatherController < ApplicationController
  def index
    lat = params[:lat]
    lon = params[:lon]

    unless lat.present? && lon.present?
      return render json: { error: "Missing lat/lon" }, status: :bad_request
    end

    api_key = ENV["OPENWEATHER_API_KEY"]
    unless api_key.present?
      return render json: { error: "Missing API key" }, status: :bad_request
    end

    # Encode params to prevent injection
    lat_encoded = URI.encode_www_form_component(lat)
    lon_encoded = URI.encode_www_form_component(lon)
    api_key_encoded = URI.encode_www_form_component(api_key)

    url = URI("https://api.openweathermap.org/data/2.5/weather?lat=#{lat_encoded}&lon=#{lon_encoded}&appid=#{api_key_encoded}&units=metric")

    begin
      res = Net::HTTP.get_response(url)

      if res.is_a?(Net::HTTPSuccess)
        weather = JSON.parse(res.body)
        render json: {
          temp: weather.dig("main", "temp"),
          description: weather.dig("weather", 0, "description"),
          humidity: weather.dig("main", "humidity")
        }
      else
        render json: { error: "Weather API error" }, status: :bad_gateway
      end
    rescue => e
      Rails.logger.error("Weather fetch failed: #{e.message}")
      render json: { error: "An unexpected error occurred. Please try again later." }, status: :internal_server_error
    end
  end
end
