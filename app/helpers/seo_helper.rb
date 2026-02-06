module SeoHelper
  # Generate breadcrumb structured data
  def breadcrumb_schema(items)
    schema = {
      "@context" => "https://schema.org",
      "@type" => "BreadcrumbList",
      "itemListElement" => items.each_with_index.map do |item, index|
        {
          "@type" => "ListItem",
          "position" => index + 1,
          "name" => item[:name],
          "item" => item[:url]
        }
      end
    }
    tag.script(schema.to_json.html_safe, type: "application/ld+json")
  end

  # Generate breadcrumb HTML with schema
  def breadcrumbs(*items)
    breadcrumb_items = [{ name: "Accueil", url: root_url }] + items

    content_tag(:nav, class: "text-sm mb-6", "aria-label" => "Fil d'Ariane") do
      content_tag(:ol, class: "flex flex-wrap items-center gap-2 text-brun-500") do
        safe_join(
          breadcrumb_items.each_with_index.map do |item, index|
            is_last = index == breadcrumb_items.length - 1

            content_tag(:li, class: "flex items-center") do
              if is_last
                content_tag(:span, item[:name], class: "text-brun-800 font-medium", "aria-current" => "page")
              else
                link = link_to(item[:name], item[:url], class: "hover:text-terracotta-600 transition-colors")
                separator = content_tag(:svg, class: "w-4 h-4 mx-2 text-brun-300", fill: "none", stroke: "currentColor", viewBox: "0 0 24 24") do
                  tag.path("stroke-linecap" => "round", "stroke-linejoin" => "round", "stroke-width" => "2", d: "M9 5l7 7-7 7")
                end
                link + separator
              end
            end
          end
        )
      end
    end + breadcrumb_schema(breadcrumb_items)
  end

  # Generate FAQ structured data
  def faq_schema(questions)
    schema = {
      "@context" => "https://schema.org",
      "@type" => "FAQPage",
      "mainEntity" => questions.map do |q|
        {
          "@type" => "Question",
          "name" => q[:question],
          "acceptedAnswer" => {
            "@type" => "Answer",
            "text" => q[:answer]
          }
        }
      end
    }
    tag.script(schema.to_json.html_safe, type: "application/ld+json")
  end

  # Generate LocalBusiness schema for contact page
  def local_business_schema
    schema = {
      "@context" => "https://schema.org",
      "@type" => "LocalBusiness",
      "@id" => root_url,
      "name" => "L'Adelaide Cafe",
      "image" => [
        "#{root_url}icon.png"
      ],
      "telephone" => "+33983995770",
      "email" => "contact@adelaide-cafe.fr",
      "address" => {
        "@type" => "PostalAddress",
        "streetAddress" => "2 rue de la Gare",
        "addressLocality" => "Beautiran",
        "postalCode" => "33640",
        "addressRegion" => "Nouvelle-Aquitaine",
        "addressCountry" => "FR"
      },
      "geo" => {
        "@type" => "GeoCoordinates",
        "latitude" => 44.6989,
        "longitude" => -0.4494
      },
      "url" => root_url,
      "openingHoursSpecification" => [
        {
          "@type" => "OpeningHoursSpecification",
          "dayOfWeek" => %w[Tuesday Wednesday Thursday Friday],
          "opens" => "08:00",
          "closes" => "14:00"
        },
        {
          "@type" => "OpeningHoursSpecification",
          "dayOfWeek" => %w[Tuesday Wednesday Thursday Friday],
          "opens" => "17:00",
          "closes" => "22:00"
        },
        {
          "@type" => "OpeningHoursSpecification",
          "dayOfWeek" => "Saturday",
          "opens" => "10:00",
          "closes" => "15:00"
        },
        {
          "@type" => "OpeningHoursSpecification",
          "dayOfWeek" => "Saturday",
          "opens" => "18:00",
          "closes" => "22:00"
        }
      ],
      "priceRange" => "$$",
      "paymentAccepted" => "Cash, Credit Card",
      "currenciesAccepted" => "EUR"
    }
    tag.script(schema.to_json.html_safe, type: "application/ld+json")
  end

  # Generate Menu schema for carte/boissons pages
  def menu_schema(categories, menu_name: "Menu")
    schema = {
      "@context" => "https://schema.org",
      "@type" => "Menu",
      "name" => menu_name,
      "hasMenuSection" => categories.map do |category|
        {
          "@type" => "MenuSection",
          "name" => category.name,
          "description" => category.description,
          "hasMenuItem" => category.menu_items.available.map do |item|
            menu_item = {
              "@type" => "MenuItem",
              "name" => item.name,
              "description" => item.description
            }
            menu_item["offers"] = {
              "@type" => "Offer",
              "price" => item.price.to_s,
              "priceCurrency" => "EUR"
            } if item.price.present?
            menu_item["suitableForDiet"] = "https://schema.org/VegetarianDiet" if item.vegetarian?
            menu_item
          end
        }
      end
    }
    tag.script(schema.to_json.html_safe, type: "application/ld+json")
  end

  # Generate Event schema for special events
  def event_schema(name:, description:, start_date:, end_date: nil, location: nil)
    schema = {
      "@context" => "https://schema.org",
      "@type" => "Event",
      "name" => name,
      "description" => description,
      "startDate" => start_date.iso8601,
      "endDate" => (end_date || start_date).iso8601,
      "eventStatus" => "https://schema.org/EventScheduled",
      "eventAttendanceMode" => "https://schema.org/OfflineEventAttendanceMode",
      "location" => {
        "@type" => "Place",
        "name" => "L'Adelaide Cafe",
        "address" => {
          "@type" => "PostalAddress",
          "streetAddress" => "2 rue de la Gare",
          "addressLocality" => "Beautiran",
          "postalCode" => "33640",
          "addressCountry" => "FR"
        }
      },
      "organizer" => {
        "@type" => "Organization",
        "name" => "L'Adelaide Cafe",
        "url" => root_url
      }
    }
    tag.script(schema.to_json.html_safe, type: "application/ld+json")
  end

  # Generate image alt text helper
  def smart_image_alt(context, item_name = nil)
    case context
    when :hero
      "L'Adelaide Cafe - Restaurant bar a Beautiran"
    when :menu_item
      "#{item_name} - L'Adelaide Cafe"
    when :gallery
      "Photo de L'Adelaide Cafe Beautiran"
    when :founders
      "Les fondatrices de L'Adelaide Cafe"
    else
      "L'Adelaide Cafe Beautiran"
    end
  end
end
