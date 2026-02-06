class CreateDailySpecials < ActiveRecord::Migration[8.1]
  def change
    create_table :daily_specials do |t|
      t.string :title, null: false
      t.text :description
      t.decimal :price, precision: 8, scale: 2
      t.date :available_on, null: false

      t.timestamps
    end

    add_index :daily_specials, :available_on
  end
end
