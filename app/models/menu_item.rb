class MenuItem < ApplicationRecord
  # Associations
  belongs_to :menu_category

  # Active Storage
  has_one_attached :photo do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 150, 150 ]
    attachable.variant :card, resize_to_limit: [ 400, 300 ]
    attachable.variant :large, resize_to_limit: [ 800, 600 ]
  end

  # Validations
  validates :name, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :price_alt, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  # Scopes
  scope :available, -> { where(available: true) }
  scope :vegetarian, -> { where(vegetarian: true) }
  scope :ordered, -> { order(position: :asc) }

  # Formatted price
  def formatted_price
    return "Prix sur demande" if price.nil?
    format("%.2f EUR", price).gsub(".", ",")
  end

  # Formatted alternative price
  def formatted_price_alt
    return nil if price_alt.nil?
    format("%.2f EUR", price_alt).gsub(".", ",")
  end

  # Check if has alternative price
  def has_alt_price?
    price_alt.present?
  end

  # Check if has photo
  def has_photo?
    photo.attached?
  end
end
