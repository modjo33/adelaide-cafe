class Admin::SiteSettingsController < Admin::BaseController
  before_action :set_site_setting

  def show
    set_active_nav(:settings)
  end

  def edit
    set_active_nav(:settings)
  end

  def update
    set_active_nav(:settings)
    if @site_setting.update(site_setting_params)
      redirect_to admin_site_settings_path, notice: "Parametres mis a jour avec succes."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_site_setting
    @site_setting = SiteSetting.instance
  end

  def site_setting_params
    params.require(:site_setting).permit(
      :restaurant_name,
      :address,
      :phone,
      :email,
      :instagram_url,
      :hero_title,
      :hero_subtitle,
      :hero_image,
      :google_maps_embed_url,
      :meta_description,
      :meta_keywords,
      :about_content,
      opening_hours: {}
    )
  end
end
