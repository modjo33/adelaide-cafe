class Admin::BaseController < ApplicationController
  before_action :authenticate_admin!
  layout "admin"

  private

  def set_active_nav(section)
    @active_nav = section
  end
end
