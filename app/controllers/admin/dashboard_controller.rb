class Admin::DashboardController < Admin::BaseController
  def index
    set_active_nav(:dashboard)
    @menu_categories_count = MenuCategory.count
    @menu_items_count = MenuItem.count
    @gallery_images_count = GalleryImage.count
    @daily_special = DailySpecial.current
    @site_settings = SiteSetting.instance
  end
end
