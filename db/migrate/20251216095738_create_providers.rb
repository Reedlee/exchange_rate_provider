class CreateProviders < ActiveRecord::Migration[8.1]
  def change
    create_table :providers do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.string :api_url, null: false
      t.string :time_zone, null: false
      t.timestamps
    end
  end
end
