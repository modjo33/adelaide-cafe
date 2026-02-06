class DailySpecial < ApplicationRecord
  # Active Storage
  has_one_attached :photo do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 150, 150 ]
    attachable.variant :card, resize_to_limit: [ 400, 300 ]
  end

  # Validations
  validates :title, presence: true
  validates :available_on, presence: true

  # Scopes
  scope :for_date, ->(date) { where(available_on: date) }
  scope :today, -> { for_date(Date.current) }
  scope :upcoming, -> { where("available_on >= ?", Date.current).order(available_on: :asc) }

  # Get today's special
  def self.current
    today.first
  end

  # Formatted price
  def formatted_price
    return nil if price.nil?
    format("%.2f EUR", price).gsub(".", ",")
  end

  # Check if this is today's special
  def today?
    available_on == Date.current
  end
end
