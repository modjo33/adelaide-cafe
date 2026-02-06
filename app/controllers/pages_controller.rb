class PagesController < ApplicationController
  before_action :set_site_settings

  def home
    @daily_special = DailySpecial.current
    @gallery_images = GalleryImage.for_display.limit(6)
  end

  def carte
    @menu_categories = MenuCategory.visible.for_carte.ordered.includes(:menu_items)
    @daily_special = DailySpecial.current
  end

  def boissons
    @menu_categories = MenuCategory.visible.for_boissons.ordered.includes(:menu_items)
  end

  def traiteur
    @menu_categories = MenuCategory.visible.for_traiteur.ordered.includes(:menu_items)
  end

  def histoire
  end

  def contact
  end

  private

  def set_site_settings
    @site_settings = SiteSetting.instance
  end
end
