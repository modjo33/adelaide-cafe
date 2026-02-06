class AddDrinkToMenuCategories < ActiveRecord::Migration[8.1]
  def change
    add_column :menu_categories, :drink, :boolean, default: false, null: false
  end
end
