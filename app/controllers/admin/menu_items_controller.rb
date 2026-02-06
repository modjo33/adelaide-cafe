class Admin::MenuItemsController < Admin::BaseController
  before_action :set_menu_item, only: [ :show, :edit, :update, :destroy, :toggle_available, :move_up, :move_down, :purge_photo ]
  before_action :set_menu_categories, only: [ :new, :edit, :create, :update ]

  def index
    set_active_nav(:menu)
    @menu_items = MenuItem.includes(:menu_category).ordered
    @menu_items = @menu_items.where(menu_category_id: params[:category_id]) if params[:category_id].present?
  end

  def show
    set_active_nav(:menu)
  end

  def new
    set_active_nav(:menu)
    @menu_item = MenuItem.new
    @menu_item.menu_category_id = params[:category_id] if params[:category_id].present?
    @menu_item.position = MenuItem.where(menu_category_id: @menu_item.menu_category_id).maximum(:position).to_i + 1
  end

  def edit
    set_active_nav(:menu)
  end

  def create
    set_active_nav(:menu)
    @menu_item = MenuItem.new(menu_item_params)

    if @menu_item.save
      redirect_to admin_menu_items_path(category_id: @menu_item.menu_category_id), notice: "Plat cree avec succes."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @menu_item.update(menu_item_params)
      redirect_to admin_menu_items_path(category_id: @menu_item.menu_category_id), notice: "Plat mis a jour avec succes."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    category_id = @menu_item.menu_category_id
    @menu_item.destroy
    redirect_to admin_menu_items_path(category_id: category_id), notice: "Plat supprime."
  end

  def toggle_available
    @menu_item.update(available: !@menu_item.available)
    redirect_to admin_menu_items_path(category_id: @menu_item.menu_category_id)
  end

  def move_up
    swap_position(:up)
    redirect_to admin_menu_items_path(category_id: @menu_item.menu_category_id)
  end

  def move_down
    swap_position(:down)
    redirect_to admin_menu_items_path(category_id: @menu_item.menu_category_id)
  end

  def purge_photo
    @menu_item.photo.purge
    redirect_to edit_admin_menu_item_path(@menu_item), notice: "Photo supprimee."
  end

  private

  def set_menu_item
    @menu_item = MenuItem.find(params[:id])
  end

  def set_menu_categories
    @menu_categories = MenuCategory.ordered
  end

  def menu_item_params
    params.require(:menu_item).permit(:menu_category_id, :name, :description, :price, :price_alt, :price_alt_label, :vegetarian, :available, :position, :photo)
  end

  def swap_position(direction)
    scope = MenuItem.where(menu_category_id: @menu_item.menu_category_id)
    current_position = @menu_item.position

    if direction == :up
      other = scope.where("position < ?", current_position).order(position: :desc).first
    else
      other = scope.where("position > ?", current_position).order(position: :asc).first
    end

    return unless other

    MenuItem.transaction do
      @menu_item.update!(position: other.position)
      other.update!(position: current_position)
    end
  end
end
