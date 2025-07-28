require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get "/dashboard"
    assert_response :success
  end
end
