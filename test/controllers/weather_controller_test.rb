# test/controllers/weather_controller_test.rb
require "test_helper"
require "webmock/minitest"

class WeatherControllerTest < ActionDispatch::IntegrationTest
  test "should get index with lat/lon" do
    stub_request(:get, /api.openweathermap.org/)
      .to_return(
        status: 200,
        body: {
          weather: [ { main: "Clear", description: "clear sky" } ],
          main: { temp: 30.5, humidity: 60 }
        }.to_json,
        headers: { "Content-Type" => "application/json" }
      )

    ENV["OPENWEATHER_API_KEY"] = "dummykey"

    get "/weather", params: { lat: "35", lon: "139" }

    assert_response :success

    json = JSON.parse(response.body)
    assert_equal 30.5, json["temp"]
    assert_equal "clear sky", json["description"]
    assert_equal 60, json["humidity"]
  end
end
