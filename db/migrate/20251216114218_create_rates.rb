class CreateRates < ActiveRecord::Migration[8.1]
  def change
    create_table :rates do |t|
      t.string :from_currency, null: false
      t.string :to_currency, null: false
      t.decimal :amount, precision: 15, scale: 2, null: false
      t.decimal :exchange_rate, precision: 15, scale: 6, null: false
      t.date :rate_date, null: false
      t.timestamps

      t.references :provider, null: false, foreign_key: true
    end
  end
end
