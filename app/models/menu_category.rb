class MenuCategory < ApplicationRecord
  # Associations
  has_many :menu_items, -> { order(position: :asc) }, dependent: :destroy

  # Validations
  validates :name, presence: true, uniqueness: true

  # Page types
  PAGE_TYPES = %w[carte boissons traiteur].freeze

  # Validations
  validates :page_type, inclusion: { in: PAGE_TYPES }

  # Scopes
  scope :visible, -> { where(visible: true) }
  scope :ordered, -> { order(position: :asc) }
  scope :for_carte, -> { where(page_type: "carte") }
  scope :for_boissons, -> { where(page_type: "boissons") }
  scope :for_traiteur, -> { where(page_type: "traiteur") }

  # Get all visible categories with their available items
  def self.with_available_items
    visible.ordered.includes(:menu_items).where(menu_items: { available: true })
  end

  # Count of available items
  def available_items_count
    menu_items.where(available: true).count
  end
end
