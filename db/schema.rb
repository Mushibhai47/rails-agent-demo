ActiveRecord::Schema[7.2].define(version: 2026_01_01_000001) do
  create_table "coupons", force: :cascade do |t|
    t.string "code", null: false
    t.integer "discount_percent", null: false
    t.boolean "active", default: true, null: false
    t.datetime "expires_at"
    t.integer "max_uses"
    t.integer "uses_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_coupons_on_code", unique: true
  end

  create_table "orders", force: :cascade do |t|
    t.integer "subtotal_cents", null: false
    t.integer "discount_cents", default: 0, null: false
    t.integer "total_cents", null: false
    t.string "coupon_code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end
end
