class GalleryImage < ApplicationRecord
  # Active Storage
  has_one_attached :image do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 200, 200 ]
    attachable.variant :medium, resize_to_limit: [ 600, 600 ]
    attachable.variant :large, resize_to_limit: [ 1200, 1200 ]
  end

  # Validations
  validates :image, presence: true, on: :create

  # Scopes
  scope :visible, -> { where(visible: true) }
  scope :ordered, -> { order(position: :asc) }

  # Get all visible images ordered
  def self.for_display
    visible.ordered
  end
end
