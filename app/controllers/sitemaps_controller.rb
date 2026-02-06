class SitemapsController < ApplicationController
  layout false

  def index
    @pages = [
      { url: root_url, priority: 1.0, changefreq: "daily" },
      { url: carte_url, priority: 0.9, changefreq: "weekly" },
      { url: boissons_url, priority: 0.8, changefreq: "weekly" },
      { url: traiteur_url, priority: 0.8, changefreq: "weekly" },
      { url: histoire_url, priority: 0.6, changefreq: "monthly" },
      { url: contact_url, priority: 0.7, changefreq: "monthly" }
    ]

    respond_to do |format|
      format.xml
    end
  end
end
