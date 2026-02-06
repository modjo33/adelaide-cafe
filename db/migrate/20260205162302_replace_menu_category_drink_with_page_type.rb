class ReplaceMenuCategoryDrinkWithPageType < ActiveRecord::Migration[8.1]
  def change
    add_column :menu_categories, :page_type, :string, default: "carte", null: false

    reversible do |dir|
      dir.up do
        # Migrate existing drink: true to page_type: "boissons"
        execute "UPDATE menu_categories SET page_type = 'boissons' WHERE drink = 1"
      end
    end

    remove_column :menu_categories, :drink, :boolean, default: false, null: false

    add_index :menu_categories, :page_type
  end
end
