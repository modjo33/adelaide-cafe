class SiteSetting < ApplicationRecord
  # Singleton pattern - only one record should exist
  def self.instance
    first_or_create!(
      restaurant_name: "L'Adelaide Cafe",
      address: "2 rue de la Gare, 33640 Beautiran",
      phone: "09 83 99 57 70",
      email: "contact@adelaide-cafe.fr",
      instagram_url: "https://instagram.com/adelaide_cafe"
    )
  end

  # Active Storage - Site Images
  has_one_attached :hero_image do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 400, 300 ]
    attachable.variant :medium, resize_to_limit: [ 800, 600 ]
    attachable.variant :large, resize_to_limit: [ 1920, 1080 ]
  end

  has_one_attached :contact_photo do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 200, 200 ]
    attachable.variant :medium, resize_to_limit: [ 400, 400 ]
  end

  has_one_attached :about_image do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 400, 300 ]
    attachable.variant :medium, resize_to_limit: [ 800, 600 ]
    attachable.variant :large, resize_to_limit: [ 1200, 900 ]
  end

  has_one_attached :about_team_image do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 400, 400 ]
    attachable.variant :medium, resize_to_limit: [ 600, 600 ]
  end

  has_one_attached :founder_fanny_photo do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 200, 200 ]
    attachable.variant :medium, resize_to_limit: [ 400, 400 ]
  end

  has_one_attached :founder_alexandra_photo do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 200, 200 ]
    attachable.variant :medium, resize_to_limit: [ 400, 400 ]
  end

  has_one_attached :logo do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 100, 100 ]
    attachable.variant :medium, resize_to_limit: [ 200, 200 ]
  end

  has_one_attached :carte_header_image do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 400, 200 ]
    attachable.variant :medium, resize_to_limit: [ 800, 400 ]
    attachable.variant :large, resize_to_limit: [ 1920, 600 ]
  end

  has_one_attached :boissons_header_image do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 400, 200 ]
    attachable.variant :medium, resize_to_limit: [ 800, 400 ]
    attachable.variant :large, resize_to_limit: [ 1920, 600 ]
  end

  has_one_attached :traiteur_header_image do |attachable|
    attachable.variant :thumb, resize_to_limit: [ 400, 200 ]
    attachable.variant :medium, resize_to_limit: [ 800, 400 ]
    attachable.variant :large, resize_to_limit: [ 1920, 600 ]
  end

  # Image configuration for admin display
  SITE_IMAGES = {
    hero_image: {
      name: "Hero - Page d'accueil",
      description: "Grande image en haut de la page d'accueil",
      dimensions: "1920x800px recommande",
      section: :accueil
    },
    contact_photo: {
      name: "Photo de contact",
      description: "Photo affichee dans la modal de reservation",
      dimensions: "400x400px recommande",
      section: :modal_contact
    },
    about_image: {
      name: "Image principale Histoire",
      description: "Photo principale en haut de la page Notre Histoire",
      dimensions: "1200x900px recommande",
      section: :histoire
    },
    about_team_image: {
      name: "Photo d'equipe Histoire",
      description: "Photo de Fanny & Alexandra dans la section teaser de l'accueil",
      dimensions: "600x600px recommande",
      section: :histoire
    },
    founder_fanny_photo: {
      name: "Photo de Fanny",
      description: "Portrait de Fanny dans la section Fondatrices",
      dimensions: "400x400px recommande (carre)",
      section: :histoire
    },
    founder_alexandra_photo: {
      name: "Photo d'Alexandra",
      description: "Portrait d'Alexandra dans la section Fondatrices",
      dimensions: "400x400px recommande (carre)",
      section: :histoire
    },
    logo: {
      name: "Logo du restaurant",
      description: "Logo affiche dans le header (optionnel, texte par defaut)",
      dimensions: "200x200px recommande",
      section: :branding
    },
    carte_header_image: {
      name: "En-tete page Carte",
      description: "Image decorative en haut de la page La Carte",
      dimensions: "1920x400px recommande",
      section: :entetes
    },
    boissons_header_image: {
      name: "En-tete page Boissons",
      description: "Image decorative en haut de la page Boissons",
      dimensions: "1920x400px recommande",
      section: :entetes
    },
    traiteur_header_image: {
      name: "En-tete page Traiteur",
      description: "Image decorative en haut de la page Traiteur",
      dimensions: "1920x400px recommande",
      section: :entetes
    }
  }.freeze

  SITE_IMAGE_SECTIONS = {
    accueil: { name: "Page d'accueil", icon: "home" },
    modal_contact: { name: "Modal de contact", icon: "phone" },
    histoire: { name: "Page Notre Histoire", icon: "book-open" },
    entetes: { name: "En-tetes de pages", icon: "image" },
    branding: { name: "Logo & Branding", icon: "star" }
  }.freeze

  def site_images_status
    total = SITE_IMAGES.keys.count
    present = SITE_IMAGES.keys.count { |key| send(key).attached? }
    { total: total, present: present, missing: total - present }
  end

  def missing_images
    SITE_IMAGES.select { |key, _| !send(key).attached? }
  end

  # Action Text for rich content
  has_rich_text :about_content

  # Validations
  validates :restaurant_name, presence: true
  validates :address, presence: true
  validates :phone, presence: true

  # Serialize opening_hours as JSON
  serialize :opening_hours, coder: JSON

  # Default opening hours structure
  def opening_hours
    super || default_opening_hours
  end

  private

  def default_opening_hours
    {
      "monday" => { "closed" => true },
      "tuesday" => { "morning" => "8h-14h", "evening" => "17h-22h" },
      "wednesday" => { "morning" => "8h-14h", "evening" => "17h-22h" },
      "thursday" => { "morning" => "8h-14h", "evening" => "17h-22h" },
      "friday" => { "morning" => "8h-14h", "evening" => "17h-22h" },
      "saturday" => { "morning" => "10h-15h", "evening" => "18h-22h" },
      "sunday" => { "closed" => true }
    }
  end
end
