require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  test "POST /orders/quote returns discounted total for valid coupon" do
    Coupon.create!(code: "SPRING20", discount_percent: 20, active: true, expires_at: 1.week.from_now)

    post "/orders/quote", params: { subtotal_cents: 5000, coupon_code: "SPRING20" }, as: :json

    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 5000, body["subtotal_cents"]
    assert_equal 1000, body["discount_cents"]
    assert_equal 4000, body["total_cents"]
    assert_equal "SPRING20", body["coupon_code"]
  end

  test "POST /orders/quote returns 422 for inactive coupon" do
    Coupon.create!(code: "DISABLED", discount_percent: 25, active: false)

    post "/orders/quote", params: { subtotal_cents: 5000, coupon_code: "DISABLED" }, as: :json

    assert_response :unprocessable_entity
    body = JSON.parse(response.body)
    assert_match(/invalid or not redeemable/i, body["error"])
  end

  test "POST /orders/quote returns 422 for negative subtotal" do
    post "/orders/quote", params: { subtotal_cents: -500 }, as: :json

    assert_response :unprocessable_entity
    body = JSON.parse(response.body)
    assert_match(/must be non-negative/i, body["error"])
  end
end
