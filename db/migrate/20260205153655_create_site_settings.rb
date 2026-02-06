class CreateSiteSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :site_settings do |t|
      t.string :restaurant_name
      t.string :address
      t.string :phone
      t.string :email
      t.string :instagram_url
      t.text :opening_hours
      t.string :hero_title
      t.string :hero_subtitle
      t.text :google_maps_embed_url
      t.text :meta_description
      t.string :meta_keywords

      t.timestamps
    end
  end
end
