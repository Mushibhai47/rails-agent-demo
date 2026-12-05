class Coupon < ApplicationRecord
  validates :code, presence: true, uniqueness: true
  validates :discount_percent, numericality: { in: 1..100 }

  before_validation :normalize_code

  def expired?
    expires_at.present? && expires_at <= Time.current
  end

  def redeemable?
    active? && !expired? && within_usage_limit?
  end

  private

  def within_usage_limit?
    max_uses.nil? || uses_count < max_uses
  end

  def normalize_code
    self.code = code.to_s.strip.upcase if code.present?
  end
end
