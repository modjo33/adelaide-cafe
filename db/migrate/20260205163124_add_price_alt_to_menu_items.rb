class AddPriceAltToMenuItems < ActiveRecord::Migration[8.1]
  def change
    add_column :menu_items, :price_alt, :decimal, precision: 8, scale: 2
    add_column :menu_items, :price_alt_label, :string
  end
end
