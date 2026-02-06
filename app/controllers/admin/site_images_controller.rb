class Admin::SiteImagesController < Admin::BaseController
  before_action :set_site_setting

  def index
    set_active_nav(:site_images)
    @sections = SiteSetting::SITE_IMAGE_SECTIONS
    @images = SiteSetting::SITE_IMAGES

    # Get traiteur items for photo status
    @traiteur_items = MenuItem.joins(:menu_category)
                              .where(menu_categories: { page_type: 'traiteur' })
                              .where(available: true)
                              .includes(:menu_category, photo_attachment: :blob)
                              .order('menu_categories.position ASC, menu_items.position ASC')
  end

  def update
    image_key = params[:image_key]&.to_sym

    unless SiteSetting::SITE_IMAGES.key?(image_key)
      redirect_to admin_site_images_path, alert: "Image non reconnue."
      return
    end

    if params[:site_setting] && params[:site_setting][image_key]
      @site_setting.send(image_key).attach(params[:site_setting][image_key])
      redirect_to admin_site_images_path, notice: "Image mise a jour avec succes."
    else
      redirect_to admin_site_images_path, alert: "Veuillez selectionner une image."
    end
  end

  def destroy
    image_key = params[:image_key]&.to_sym

    unless SiteSetting::SITE_IMAGES.key?(image_key)
      redirect_to admin_site_images_path, alert: "Image non reconnue."
      return
    end

    if @site_setting.send(image_key).attached?
      @site_setting.send(image_key).purge
      redirect_to admin_site_images_path, notice: "Image supprimee avec succes."
    else
      redirect_to admin_site_images_path, alert: "Aucune image a supprimer."
    end
  end

  private

  def set_site_setting
    @site_setting = SiteSetting.instance
  end
end
