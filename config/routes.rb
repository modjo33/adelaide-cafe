Rails.application.routes.draw do
  # Admin authentication
  devise_for :admins, path: "admin", path_names: {
    sign_in: "login",
    sign_out: "logout"
  }

  # Admin namespace
  namespace :admin do
    root "dashboard#index"
    resource :site_settings, only: [ :show, :edit, :update ]
    resources :site_images, only: [ :index ] do
      collection do
        patch :update
        delete :destroy, action: :destroy, as: :site_image
      end
    end
    resources :menu_categories do
      member do
        patch :move_up
        patch :move_down
      end
    end
    resources :menu_items do
      member do
        patch :toggle_available
        patch :move_up
        patch :move_down
        delete :purge_photo
      end
    end
    resources :gallery_images do
      member do
        patch :toggle_visible
        patch :move_up
        patch :move_down
      end
    end
    resources :daily_specials
  end

  # Public pages
  root "pages#home"
  get "carte", to: "pages#carte", as: :carte
  get "boissons", to: "pages#boissons", as: :boissons
  get "traiteur", to: "pages#traiteur", as: :traiteur
  get "notre-histoire", to: "pages#histoire", as: :histoire
  get "contact", to: "pages#contact", as: :contact

  # SEO
  get "sitemap", to: "sitemaps#index", as: :sitemap, defaults: { format: :xml }

  # Health check for load balancers
  get "up" => "rails/health#show", as: :rails_health_check
end
