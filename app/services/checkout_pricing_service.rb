class CheckoutPricingService
  class InvalidCouponError < StandardError; end
  class InvalidSubtotalError < ArgumentError; end

  Result = Struct.new(:subtotal_cents, :discount_cents, :total_cents, :coupon_code, keyword_init: true)

  def initialize(subtotal_cents:, coupon_code: nil)
    @subtotal_cents = subtotal_cents.to_i
    @coupon_code = coupon_code.to_s.strip.upcase.presence
  end

  def call
    raise InvalidSubtotalError, "subtotal_cents must not be negative" if @subtotal_cents.negative?

    return Result.new(
      subtotal_cents: @subtotal_cents,
      discount_cents: 0,
      total_cents: @subtotal_cents,
      coupon_code: nil
    ) if @coupon_code.nil?

    coupon = Coupon.find_by(code: @coupon_code)
    if coupon.nil? || !coupon.redeemable?
      raise InvalidCouponError, "Coupon #{@coupon_code} is invalid or not redeemable"
    end

    discount_cents = (@subtotal_cents * coupon.discount_percent) / 100
    total_cents = [ @subtotal_cents - discount_cents, 0 ].max

    Result.new(
      subtotal_cents: @subtotal_cents,
      discount_cents: discount_cents,
      total_cents: total_cents,
      coupon_code: coupon.code
    )
  end
end
