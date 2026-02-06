class Admin::GalleryImagesController < Admin::BaseController
  before_action :set_gallery_image, only: [ :show, :edit, :update, :destroy, :toggle_visible, :move_up, :move_down ]

  def index
    set_active_nav(:gallery)
    @gallery_images = GalleryImage.ordered
  end

  def show
    set_active_nav(:gallery)
  end

  def new
    set_active_nav(:gallery)
    @gallery_image = GalleryImage.new
    @gallery_image.position = GalleryImage.maximum(:position).to_i + 1
  end

  def edit
    set_active_nav(:gallery)
  end

  def create
    set_active_nav(:gallery)
    @gallery_image = GalleryImage.new(gallery_image_params)

    if @gallery_image.save
      redirect_to admin_gallery_images_path, notice: "Image ajoutee avec succes."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @gallery_image.update(gallery_image_params)
      redirect_to admin_gallery_images_path, notice: "Image mise a jour avec succes."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @gallery_image.destroy
    redirect_to admin_gallery_images_path, notice: "Image supprimee."
  end

  def toggle_visible
    @gallery_image.update(visible: !@gallery_image.visible)
    redirect_to admin_gallery_images_path
  end

  def move_up
    swap_position(:up)
    redirect_to admin_gallery_images_path
  end

  def move_down
    swap_position(:down)
    redirect_to admin_gallery_images_path
  end

  private

  def set_gallery_image
    @gallery_image = GalleryImage.find(params[:id])
  end

  def gallery_image_params
    params.require(:gallery_image).permit(:image, :caption, :position, :visible)
  end

  def swap_position(direction)
    current_position = @gallery_image.position
    if direction == :up
      other = GalleryImage.where("position < ?", current_position).order(position: :desc).first
    else
      other = GalleryImage.where("position > ?", current_position).order(position: :asc).first
    end

    return unless other

    GalleryImage.transaction do
      @gallery_image.update!(position: other.position)
      other.update!(position: current_position)
    end
  end
end
