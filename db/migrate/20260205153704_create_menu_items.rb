class CreateMenuItems < ActiveRecord::Migration[8.1]
  def change
    create_table :menu_items do |t|
      t.references :menu_category, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.decimal :price, precision: 8, scale: 2
      t.boolean :vegetarian, default: false, null: false
      t.boolean :available, default: true, null: false
      t.integer :position, default: 0, null: false

      t.timestamps
    end

    add_index :menu_items, :position
    add_index :menu_items, :available
  end
end
