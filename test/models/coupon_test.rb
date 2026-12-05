require "test_helper"

class CouponTest < ActiveSupport::TestCase
  test "active coupon within usage limit is redeemable" do
    coupon = Coupon.create!(
      code: "save10",
      discount_percent: 10,
      active: true,
      max_uses: 5,
      uses_count: 2
    )

    assert_equal "SAVE10", coupon.code
    assert coupon.redeemable?
  end

  test "inactive coupon is not redeemable" do
    coupon = Coupon.create!(
      code: "OFFLINE",
      discount_percent: 15,
      active: false
    )

    assert_not coupon.redeemable?
  end

  test "coupon at max usage limit is not redeemable" do
    coupon = Coupon.create!(
      code: "MAXED",
      discount_percent: 20,
      active: true,
      max_uses: 3,
      uses_count: 3
    )

    assert_not coupon.redeemable?
  end

  test "expired coupon is not redeemable" do
    coupon = Coupon.create!(
      code: "EXPIRED",
      discount_percent: 10,
      active: true,
      expires_at: 1.minute.ago
    )

    assert coupon.expired?
    assert_not coupon.redeemable?
  end

  test "coupon expiring in the future is redeemable" do
    coupon = Coupon.create!(
      code: "FUTURE",
      discount_percent: 10,
      active: true,
      expires_at: 1.day.from_now
    )

    assert coupon.redeemable?
  end
end
