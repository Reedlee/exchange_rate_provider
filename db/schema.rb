# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_12_16_114218) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "providers", force: :cascade do |t|
    t.string "api_url", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.string "code", null: false
    t.string "time_zone", null: false
    t.datetime "updated_at", null: false
  end

  create_table "rates", force: :cascade do |t|
    t.decimal "amount", precision: 15, scale: 2, null: false
    t.datetime "created_at", null: false
    t.decimal "exchange_rate", precision: 15, scale: 6, null: false
    t.string "from_currency", null: false
    t.bigint "provider_id", null: false
    t.date "rate_date", null: false
    t.string "to_currency", null: false
    t.datetime "updated_at", null: false
    t.index ["provider_id"], name: "index_rates_on_provider_id"
  end

  add_foreign_key "rates", "providers"
end
