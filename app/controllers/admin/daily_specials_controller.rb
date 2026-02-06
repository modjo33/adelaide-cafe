class Admin::DailySpecialsController < Admin::BaseController
  before_action :set_daily_special, only: [ :show, :edit, :update, :destroy ]

  def index
    set_active_nav(:daily_specials)
    @daily_specials = DailySpecial.upcoming.limit(30)
    @today_special = DailySpecial.current
  end

  def show
    set_active_nav(:daily_specials)
  end

  def new
    set_active_nav(:daily_specials)
    @daily_special = DailySpecial.new(available_on: Date.current)
  end

  def edit
    set_active_nav(:daily_specials)
  end

  def create
    set_active_nav(:daily_specials)
    @daily_special = DailySpecial.new(daily_special_params)

    if @daily_special.save
      redirect_to admin_daily_specials_path, notice: "Plat du jour cree avec succes."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @daily_special.update(daily_special_params)
      redirect_to admin_daily_specials_path, notice: "Plat du jour mis a jour avec succes."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @daily_special.destroy
    redirect_to admin_daily_specials_path, notice: "Plat du jour supprime."
  end

  private

  def set_daily_special
    @daily_special = DailySpecial.find(params[:id])
  end

  def daily_special_params
    params.require(:daily_special).permit(:title, :description, :price, :available_on, :photo)
  end
end
