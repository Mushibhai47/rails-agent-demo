class Order < ApplicationRecord
  validates :subtotal_cents, numericality: { greater_than_or_equal_to: 0 }
  validates :discount_cents, numericality: { greater_than_or_equal_to: 0 }
  validates :total_cents, numericality: { greater_than_or_equal_to: 0 }
end
