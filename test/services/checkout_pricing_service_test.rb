require "test_helper"

class CheckoutPricingServiceTest < ActiveSupport::TestCase
  test "returns full subtotal when no coupon code is given" do
    result = CheckoutPricingService.new(subtotal_cents: 5000).call

    assert_equal 5000, result.subtotal_cents
    assert_equal 0, result.discount_cents
    assert_equal 5000, result.total_cents
    assert_nil result.coupon_code
  end

  test "applies percentage discount for a valid coupon" do
    Coupon.create!(
      code: "WELCOME10",
      discount_percent: 10,
      active: true,
      expires_at: 2.days.from_now
    )

    result = CheckoutPricingService.new(subtotal_cents: 10_000, coupon_code: " welcome10 ").call

    assert_equal 10_000, result.subtotal_cents
    assert_equal 1000, result.discount_cents
    assert_equal 9000, result.total_cents
    assert_equal "WELCOME10", result.coupon_code
  end

  test "raises InvalidCouponError for expired coupon" do
    Coupon.create!(code: "OLD10", discount_percent: 10, active: true, expires_at: 1.hour.ago)

    assert_raises(CheckoutPricingService::InvalidCouponError) do
      CheckoutPricingService.new(subtotal_cents: 5000, coupon_code: "OLD10").call
    end
  end

  test "raises InvalidCouponError for unknown coupon" do
    assert_raises(CheckoutPricingService::InvalidCouponError) do
      CheckoutPricingService.new(subtotal_cents: 5000, coupon_code: "NOPE").call
    end
  end

  test "raises InvalidSubtotalError for negative subtotal" do
    error = assert_raises(CheckoutPricingService::InvalidSubtotalError) do
      CheckoutPricingService.new(subtotal_cents: -500).call
    end
    assert_match(/must not be negative/, error.message)
  end
end
