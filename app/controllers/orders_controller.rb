class OrdersController < ApplicationController
  def quote
    result = CheckoutPricingService.new(
      subtotal_cents: params.require(:subtotal_cents),
      coupon_code: params[:coupon_code]
    ).call

    render json: {
      subtotal_cents: result.subtotal_cents,
      discount_cents: result.discount_cents,
      total_cents: result.total_cents,
      coupon_code: result.coupon_code
    }, status: :ok
  rescue CheckoutPricingService::InvalidCouponError, CheckoutPricingService::InvalidSubtotalError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end
end
