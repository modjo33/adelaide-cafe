class Admin::MenuCategoriesController < Admin::BaseController
  before_action :set_menu_category, only: [ :show, :edit, :update, :destroy, :move_up, :move_down ]

  def index
    set_active_nav(:menu)
    @menu_categories = MenuCategory.ordered.includes(:menu_items)
  end

  def show
    set_active_nav(:menu)
  end

  def new
    set_active_nav(:menu)
    @menu_category = MenuCategory.new
    @menu_category.position = MenuCategory.maximum(:position).to_i + 1
  end

  def edit
    set_active_nav(:menu)
  end

  def create
    set_active_nav(:menu)
    @menu_category = MenuCategory.new(menu_category_params)

    if @menu_category.save
      redirect_to admin_menu_categories_path, notice: "Categorie creee avec succes."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @menu_category.update(menu_category_params)
      redirect_to admin_menu_categories_path, notice: "Categorie mise a jour avec succes."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @menu_category.destroy
    redirect_to admin_menu_categories_path, notice: "Categorie supprimee."
  end

  def move_up
    swap_position(:up)
    redirect_to admin_menu_categories_path
  end

  def move_down
    swap_position(:down)
    redirect_to admin_menu_categories_path
  end

  private

  def set_menu_category
    @menu_category = MenuCategory.find(params[:id])
  end

  def menu_category_params
    params.require(:menu_category).permit(:name, :description, :position, :visible, :page_type)
  end

  def swap_position(direction)
    current_position = @menu_category.position
    if direction == :up
      other = MenuCategory.where("position < ?", current_position).order(position: :desc).first
    else
      other = MenuCategory.where("position > ?", current_position).order(position: :asc).first
    end

    return unless other

    MenuCategory.transaction do
      @menu_category.update!(position: other.position)
      other.update!(position: current_position)
    end
  end
end
