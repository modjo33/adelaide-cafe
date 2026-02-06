# frozen_string_literal: true

puts "Seeding database..."

# Create Admin account
admin = Admin.find_or_create_by!(email: "admin@adelaide-cafe.fr") do |a|
  a.password = "changeme2024"
  a.password_confirmation = "changeme2024"
end
puts "Admin created: #{admin.email}"

# Create Site Settings
site_settings = SiteSetting.first_or_create!(
  restaurant_name: "L'Adelaide Cafe",
  address: "2 rue de la Gare, 33640 Beautiran",
  phone: "09 83 99 57 70",
  email: "contact@adelaide-cafe.fr",
  instagram_url: "https://instagram.com/adelaide_cafe",
  hero_title: "L'Adelaide Cafe",
  hero_subtitle: "Bar & Food",
  meta_description: "L'Adelaide Cafe a Beautiran : cuisine fait maison, produits frais et de saison. Brunch le samedi, dejeuners, aperitifs, service traiteur. Terrasse face a la gare.",
  meta_keywords: "restaurant, cafe, Beautiran, brunch, traiteur, fait maison, produits frais, terrasse, burger, cocktails",
  google_maps_embed_url: "https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2836.3724557584754!2d-0.45175492359619!3d44.69917498394755!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0xd54d8e76d5c4d71%3A0x8c8b1c8b8b8b8b8b!2s2%20Rue%20de%20la%20Gare%2C%2033640%20Beautiran!5e0!3m2!1sfr!2sfr",
  opening_hours: {
    "monday" => { "closed" => true },
    "tuesday" => { "morning" => "8h-14h", "evening" => "17h-22h" },
    "wednesday" => { "morning" => "8h-14h", "evening" => "17h-22h" },
    "thursday" => { "morning" => "8h-14h", "evening" => "17h-22h" },
    "friday" => { "morning" => "8h-14h", "evening" => "17h-22h" },
    "saturday" => { "morning" => "10h-15h", "evening" => "18h-22h" },
    "sunday" => { "closed" => true }
  }
)
puts "Site settings created"

# Clear existing menu data for clean re-seed
MenuItem.destroy_all
MenuCategory.destroy_all
puts "Cleared existing menu data"

# =============================================================================
# PAGE "CARTE" - PLATS RESTAURANT
# =============================================================================

category_position = 0

# -----------------------------------------------------------------------------
# SALAD BOWL
# -----------------------------------------------------------------------------
category_position += 1
cat_salad_bowl = MenuCategory.create!(
  name: "Salad Bowl",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "carte"
)

[
  {
    name: "Darwin Bowl",
    description: "Riz vinaigre, poulet crispy, avocat, edamame, concombre, sauce cream cheese",
    price: 15.00,
    vegetarian: false
  },
  {
    name: "Waroona Bowl",
    description: "Riz vinaigre, Houmous, falafel, tomate cerise, edamame, epinard",
    price: 14.00,
    vegetarian: true
  },
  {
    name: "Canberra Bowl",
    description: "Riz vinaigre, boeuf marine, chou, carotte, tomate cerise, edamame",
    price: 15.50,
    vegetarian: false
  }
].each_with_index do |item, index|
  cat_salad_bowl.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_salad_bowl.name} with #{cat_salad_bowl.menu_items.count} items"

# -----------------------------------------------------------------------------
# BURGERS
# -----------------------------------------------------------------------------
category_position += 1
cat_burgers = MenuCategory.create!(
  name: "Burgers",
  description: "Sur place ou a emporter. Tous nos plats sont disponibles en version vegetarienne et sont servis avec de la salade et des frites maison",
  position: category_position,
  visible: true,
  page_type: "carte"
)

[
  {
    name: "Le Perth",
    description: "Steak de boeuf, cheddar, poitrine grillee, oignons frits, tomate, salade, sauce barbecue",
    price: 15.00,
    vegetarian: false
  },
  {
    name: "L'Uluru",
    description: "Steak de boeuf, fromage a raclette, galette de pomme de terre, oignons caramelises, mayonnaise",
    price: 15.50,
    vegetarian: false
  },
  {
    name: "Le Broome",
    description: "Poulet crispy, salade, bacon, cheddar, tomate, sauce barbecue",
    price: 14.00,
    vegetarian: false
  },
  {
    name: "Le Cairns",
    description: "Poulet crispy, cheddar, oignons caramelises, salade, mayonnaise au piment",
    price: 13.50,
    vegetarian: false
  }
].each_with_index do |item, index|
  cat_burgers.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_burgers.name} with #{cat_burgers.menu_items.count} items"

# -----------------------------------------------------------------------------
# NOS PLATS
# -----------------------------------------------------------------------------
category_position += 1
cat_plats = MenuCategory.create!(
  name: "Nos Plats",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "carte"
)

[
  {
    name: "Cuisse de canard, pommes de terre salardaises",
    description: nil,
    price: 15.00,
    vegetarian: false
  },
  {
    name: "La Bavette, frites maisons",
    description: nil,
    price: 18.00,
    vegetarian: false
  },
  {
    name: "Salade Cesar",
    description: nil,
    price: 16.00,
    vegetarian: false
  },
  {
    name: "Fish and Chips, frites maison",
    description: nil,
    price: 17.00,
    vegetarian: false
  }
].each_with_index do |item, index|
  cat_plats.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_plats.name} with #{cat_plats.menu_items.count} items"

# -----------------------------------------------------------------------------
# MENU ENFANT
# -----------------------------------------------------------------------------
category_position += 1
cat_enfant = MenuCategory.create!(
  name: "Menu Enfant",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "carte"
)

[
  {
    name: "Cheeseburger, frites, Mini brioche perdue",
    description: nil,
    price: 9.00,
    vegetarian: false
  },
  {
    name: "Poulet pane, frites, Mini brioche perdue",
    description: nil,
    price: 8.00,
    vegetarian: false
  }
].each_with_index do |item, index|
  cat_enfant.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_enfant.name} with #{cat_enfant.menu_items.count} items"

# -----------------------------------------------------------------------------
# A PARTAGER... OU PAS
# -----------------------------------------------------------------------------
category_position += 1
cat_a_partager = MenuCategory.create!(
  name: "A partager... ou pas",
  description: "Uniquement le soir",
  position: category_position,
  visible: true,
  page_type: "carte"
)

[
  { name: "Planche mixte", description: "Charcuterie et fromage", price: 16.00, vegetarian: false },
  { name: "La gourmande", description: "Charcuterie, fromage, Jalapenos frits, onion rings, mozza stick", price: 18.00, vegetarian: false },
  { name: "Camembert roti nature (250g)", description: nil, price: 8.00, vegetarian: true },
  { name: "Camembert roti thym miel (250g)", description: nil, price: 8.50, vegetarian: true },
  { name: "Trio de fritures", description: "Mozza stick, jalapenos cheddar, bouchee de camembert", price: 13.00, vegetarian: true },
  { name: "Poulet crispy", description: nil, price: 12.00, vegetarian: false }
].each_with_index do |item, index|
  cat_a_partager.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_a_partager.name} with #{cat_a_partager.menu_items.count} items"

# =============================================================================
# PAGE "BOISSONS"
# =============================================================================

# -----------------------------------------------------------------------------
# BOISSONS CHAUDES
# -----------------------------------------------------------------------------
category_position += 1
cat_boissons_chaudes = MenuCategory.create!(
  name: "Boissons Chaudes",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  { name: "Cafe", description: nil, price: 1.60, vegetarian: false },
  { name: "Latte", description: nil, price: 2.50, vegetarian: false },
  { name: "Deca", description: nil, price: 1.60, vegetarian: false },
  { name: "Cappuccino", description: nil, price: 3.00, vegetarian: false },
  { name: "The / Infusion", description: nil, price: 2.50, vegetarian: false },
  { name: "Chocolat Chaud", description: nil, price: 3.00, vegetarian: false },
  { name: "Chocolat viennois", description: nil, price: 3.50, vegetarian: false },
  { name: "Supplement sirop", description: nil, price: 0.50, vegetarian: false },
  { name: "Matcha / Chai Latte", description: "Lait vegetal disponible", price: 4.50, vegetarian: true }
].each_with_index do |item, index|
  cat_boissons_chaudes.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_boissons_chaudes.name} with #{cat_boissons_chaudes.menu_items.count} items"

# -----------------------------------------------------------------------------
# SOFTS
# -----------------------------------------------------------------------------
category_position += 1
cat_softs = MenuCategory.create!(
  name: "Softs",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  { name: "Coca (33cl)", description: nil, price: 3.00, vegetarian: false },
  { name: "Coca zero (33cl)", description: nil, price: 3.00, vegetarian: false },
  { name: "Perrier (33cl)", description: nil, price: 3.00, vegetarian: false },
  { name: "Fuzetea (33cl)", description: nil, price: 3.00, vegetarian: false },
  { name: "Oasis (33cl)", description: nil, price: 3.00, vegetarian: false },
  { name: "Orangina (33cl)", description: nil, price: 3.00, vegetarian: false },
  { name: "Jus de fruit (33cl)", description: "Orange/Pomme/Multifruits/Fraise", price: 3.50, vegetarian: false },
  { name: "Limonade, Diabolo (33cl)", description: nil, price: 3.00, vegetarian: false },
  { name: "Eau (33cl)", description: nil, price: 1.50, vegetarian: false }
].each_with_index do |item, index|
  cat_softs.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_softs.name} with #{cat_softs.menu_items.count} items"

# -----------------------------------------------------------------------------
# BIERES PRESSION
# -----------------------------------------------------------------------------
category_position += 1
cat_bieres_pression = MenuCategory.create!(
  name: "Bieres Pression",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  { name: "Pelforth blonde 25cl", description: nil, price: 3.50, vegetarian: false },
  { name: "Pelforth blonde 50cl", description: nil, price: 6.00, vegetarian: false },
  { name: "Affligem blanche 25cl", description: nil, price: 4.00, vegetarian: false },
  { name: "Affligem blanche 50cl", description: nil, price: 7.00, vegetarian: false }
].each_with_index do |item, index|
  cat_bieres_pression.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_bieres_pression.name} with #{cat_bieres_pression.menu_items.count} items"

# -----------------------------------------------------------------------------
# BIERES BOUTEILLES
# -----------------------------------------------------------------------------
category_position += 1
cat_bieres_bouteilles = MenuCategory.create!(
  name: "Bieres Bouteilles",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  { name: "Chouffe blonde", description: nil, price: 6.00, vegetarian: false },
  { name: "Gallia IPA", description: nil, price: 6.50, vegetarian: false },
  { name: "Gallia blanche", description: nil, price: 6.00, vegetarian: false },
  { name: "Kwak ambree", description: nil, price: 6.00, vegetarian: false },
  { name: "Desperados", description: nil, price: 5.00, vegetarian: false },
  { name: "Desperados sans alcool", description: nil, price: 4.00, vegetarian: true }
].each_with_index do |item, index|
  cat_bieres_bouteilles.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_bieres_bouteilles.name} with #{cat_bieres_bouteilles.menu_items.count} items"

# -----------------------------------------------------------------------------
# MOCKTAILS
# -----------------------------------------------------------------------------
category_position += 1
cat_mocktails = MenuCategory.create!(
  name: "Mocktails",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  { name: "Virgin pina colada", description: "Lait de coco, jus d'Ananas, citron", price: 5.50, vegetarian: true },
  { name: "Like a Virgin", description: "Limonade, jus de citron, feuille de menthe, sirop de fraise", price: 6.00, vegetarian: true },
  { name: "Virgin amor mio", description: "Jus de fraise, lait de coco, sirop de framboise, chantilly", price: 6.00, vegetarian: true }
].each_with_index do |item, index|
  cat_mocktails.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_mocktails.name} with #{cat_mocktails.menu_items.count} items"

# -----------------------------------------------------------------------------
# DIGESTIFS
# -----------------------------------------------------------------------------
category_position += 1
cat_digestifs = MenuCategory.create!(
  name: "Digestifs",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  { name: "Get 27", description: nil, price: 5.00, vegetarian: false },
  { name: "Baileys", description: nil, price: 5.00, vegetarian: false }
].each_with_index do |item, index|
  cat_digestifs.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_digestifs.name} with #{cat_digestifs.menu_items.count} items"

# -----------------------------------------------------------------------------
# VINS ROUGES
# -----------------------------------------------------------------------------
category_position += 1
cat_vins_rouges = MenuCategory.create!(
  name: "Vins Rouges",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  {
    name: "Chateau Clare - Graves",
    description: "Aromes fruites noirs mures, bouche structuree et equilibree",
    price: 4.00,
    price_alt: 18.00,
    price_alt_label: "Bouteille",
    vegetarian: true
  },
  {
    name: "La Canaille - Cotes du Roussillon",
    description: "Aromes de fruits rouges, bouche ample et puissante",
    price: 4.50,
    price_alt: 20.00,
    price_alt_label: "Bouteille",
    vegetarian: true
  },
  {
    name: "Domaine Fond Croze - Cotes du Rhone",
    description: "Aromes de fruits noirs, poivrees, epicees, bouche soyeuse. Bouteille uniquement",
    price: 25.00,
    price_alt: nil,
    price_alt_label: nil,
    vegetarian: true
  },
  {
    name: "Penfolds - Australie",
    description: "Aromes de fruits rouges, reglisse, bouche charnue et tanin fins. Bouteille uniquement",
    price: 35.00,
    price_alt: nil,
    price_alt_label: nil,
    vegetarian: true
  },
  {
    name: "Les Cabanes - Aude",
    description: "Aromes de fruits noirs murs et epices. Bouteille uniquement",
    price: 22.00,
    price_alt: nil,
    price_alt_label: nil,
    vegetarian: true
  }
].each_with_index do |item, index|
  cat_vins_rouges.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    price_alt: item[:price_alt],
    price_alt_label: item[:price_alt_label],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_vins_rouges.name} with #{cat_vins_rouges.menu_items.count} items"

# -----------------------------------------------------------------------------
# VINS BLANCS
# -----------------------------------------------------------------------------
category_position += 1
cat_vins_blancs = MenuCategory.create!(
  name: "Vins Blancs",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  {
    name: "Toquade Moelleux - Cotes de Gascogne",
    description: "Aromes d'abricot, peche et agrumes, note acidulee",
    price: 3.50,
    price_alt: 14.00,
    price_alt_label: "Bouteille",
    vegetarian: true
  },
  {
    name: "Chateau la grande Metairie - Entre-deux-mers",
    description: "Aromes d'agrumes et de fruits blancs, equilibre entre acidite et gras",
    price: 4.00,
    price_alt: 16.00,
    price_alt_label: "Bouteille",
    vegetarian: true
  },
  {
    name: "Chateau Gravieres - Graves",
    description: "Aromes floral, fruits exotiques, bouche vive",
    price: 4.50,
    price_alt: 20.00,
    price_alt_label: "Bouteille",
    vegetarian: true
  }
].each_with_index do |item, index|
  cat_vins_blancs.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    price_alt: item[:price_alt],
    price_alt_label: item[:price_alt_label],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_vins_blancs.name} with #{cat_vins_blancs.menu_items.count} items"

# -----------------------------------------------------------------------------
# VINS ROSES
# -----------------------------------------------------------------------------
category_position += 1
cat_vins_roses = MenuCategory.create!(
  name: "Vins Roses",
  description: nil,
  position: category_position,
  visible: true,
  page_type: "boissons"
)

[
  {
    name: "Eclat de gris - IGP Cevenne",
    description: "Aromes de fruits rouges, fraicheur agreable et belle vivacite. Verre uniquement",
    price: 3.50,
    price_alt: nil,
    price_alt_label: nil,
    vegetarian: true
  },
  {
    name: "Gris-Gris - Cotes du Roussillon",
    description: "Aromes de fruits rouges acidules, bouche ronde et ample. Bouteille uniquement",
    price: 16.00,
    price_alt: nil,
    price_alt_label: nil,
    vegetarian: true
  }
].each_with_index do |item, index|
  cat_vins_roses.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    price_alt: item[:price_alt],
    price_alt_label: item[:price_alt_label],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_vins_roses.name} with #{cat_vins_roses.menu_items.count} items"

# =============================================================================
# PAGE "TRAITEUR"
# =============================================================================

# -----------------------------------------------------------------------------
# TRAITEUR - BOX GOURMANDES
# -----------------------------------------------------------------------------
category_position += 1
cat_box_gourmandes = MenuCategory.create!(
  name: "Traiteur - Box Gourmandes",
  description: "Commande 48h a l'avance",
  position: category_position,
  visible: true,
  page_type: "traiteur"
)

[
  {
    name: "Box salee",
    description: "Batons de carottes et concombre, tomate cerise, mousse de fromage frais aux herbes, trio de fromages, jambon cru, chorizo, saucisson. Tranches de pain. Sur devis - nous consulter.",
    price: nil,
    vegetarian: false
  },
  {
    name: "Box vegetarienne",
    description: "Batons de carottes et concombre, tomate cerise, Houmous, mousse de fromage frais aux herbes, trio de fromage. Tranches de pain. Sur devis - nous consulter.",
    price: nil,
    vegetarian: true
  },
  {
    name: "Box mignardises",
    description: "Macarons, canneles, fruits de saison, financiers chocolat praline. Trio de tartelettes : mousse chocolat/framboises, poire/speculoos, facon tarte au citron. 3-6 personnes 26.90EUR / 10-15 personnes 49.90EUR",
    price: 26.90,
    vegetarian: false
  }
].each_with_index do |item, index|
  cat_box_gourmandes.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_box_gourmandes.name} with #{cat_box_gourmandes.menu_items.count} items"

# -----------------------------------------------------------------------------
# TRAITEUR - BOX BRIOCHES
# -----------------------------------------------------------------------------
category_position += 1
cat_box_brioches = MenuCategory.create!(
  name: "Traiteur - Box Brioches",
  description: "Commande 48h a l'avance",
  position: category_position,
  visible: true,
  page_type: "traiteur"
)

[
  {
    name: "20 mini burgers classique",
    description: "Steak hache de boeuf ou vegetarien, cheddar, sauce ketchup moutarde, cornichons",
    price: 29.90,
    vegetarian: false
  },
  {
    name: "20 mini burgers Melbourne",
    description: "Steak hache de boeuf ou vegetarien, tomate, mozzarella, roquette, sauce pesto et balsamique",
    price: 29.90,
    vegetarian: false
  },
  {
    name: "20 mini burgers Cairns",
    description: "Poulet croustillant, oignons caramelises, cheddar, mayonnaise au piment",
    price: 24.90,
    vegetarian: false
  }
].each_with_index do |item, index|
  cat_box_brioches.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_box_brioches.name} with #{cat_box_brioches.menu_items.count} items"

# -----------------------------------------------------------------------------
# TRAITEUR - PAIN SURPRISE
# -----------------------------------------------------------------------------
category_position += 1
cat_pain_surprise = MenuCategory.create!(
  name: "Traiteur - Pain Surprise",
  description: "Commande 48h a l'avance",
  position: category_position,
  visible: true,
  page_type: "traiteur"
)

cat_pain_surprise.menu_items.create!(
  name: "Pain surprise",
  description: "40 sandwichs de pain aux noix composes de jambon cru et cuit, fromage, saumon fume",
  price: 39.90,
  vegetarian: false,
  position: 1,
  available: true
)
puts "Created category: #{cat_pain_surprise.name} with #{cat_pain_surprise.menu_items.count} items"

# -----------------------------------------------------------------------------
# TRAITEUR - BOUCHEES
# -----------------------------------------------------------------------------
category_position += 1
cat_bouchees = MenuCategory.create!(
  name: "Traiteur - Bouchees",
  description: "Commande 48h a l'avance",
  position: category_position,
  visible: true,
  page_type: "traiteur"
)

[
  {
    name: "25 tartelettes",
    description: "Au choix : bacon cheddar, bleu figue, magret orange",
    price: 24.90,
    vegetarian: false
  },
  {
    name: "24 wraps roules",
    description: "Fromage de chevre/legume, saumon fume/ciboulette, poulet/poivrons/creme de curry, pastrami/creme moutarde",
    price: 24.90,
    vegetarian: false
  },
  {
    name: "9 verrines au choix",
    description: "Saumon, mousse ricotta aneth / Chorizo, creme de poivron / Magret, pomme, mousse au roquefort",
    price: 17.90,
    vegetarian: false
  }
].each_with_index do |item, index|
  cat_bouchees.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_bouchees.name} with #{cat_bouchees.menu_items.count} items"

# -----------------------------------------------------------------------------
# TRAITEUR - VIANDES
# -----------------------------------------------------------------------------
category_position += 1
cat_viandes = MenuCategory.create!(
  name: "Traiteur - Viandes",
  description: "Commande 48h a l'avance",
  position: category_position,
  visible: true,
  page_type: "traiteur"
)

[
  {
    name: "Noix de jambon",
    description: "Marinee au miel et a la moutarde, environ 2,5/3kg pour 12 a 15 personnes. Prix au kilo 24.90EUR",
    price: 24.90,
    vegetarian: false
  },
  {
    name: "Roti de boeuf",
    description: "Environ 2 kg, tranche et dispose pret a servir",
    price: 52.00,
    vegetarian: false
  }
].each_with_index do |item, index|
  cat_viandes.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_viandes.name} with #{cat_viandes.menu_items.count} items"

# -----------------------------------------------------------------------------
# TRAITEUR - PLATS
# -----------------------------------------------------------------------------
category_position += 1
cat_traiteur_plats = MenuCategory.create!(
  name: "Traiteur - Plats",
  description: "Commande 48h a l'avance",
  position: category_position,
  visible: true,
  page_type: "traiteur"
)

[
  {
    name: "Salade italienne",
    description: "Salade de pates, jambon cru, mozzarella, tomates sechees, roquette. 16.00EUR/kg",
    price: 16.00,
    vegetarian: false
  },
  {
    name: "Salade tuna",
    description: "Salade de riz, thon, tomate, oeuf dur, mais, olives noires. 14.00EUR/kg",
    price: 14.00,
    vegetarian: false
  },
  {
    name: "Gratin dauphinois",
    description: "Lait, creme, pomme de terre, fromage rape, ail",
    price: 18.00,
    vegetarian: true
  }
].each_with_index do |item, index|
  cat_traiteur_plats.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_traiteur_plats.name} with #{cat_traiteur_plats.menu_items.count} items"

# -----------------------------------------------------------------------------
# TRAITEUR - DESSERTS
# -----------------------------------------------------------------------------
category_position += 1
cat_traiteur_desserts = MenuCategory.create!(
  name: "Traiteur - Desserts",
  description: "Commande 48h a l'avance",
  position: category_position,
  visible: true,
  page_type: "traiteur"
)

[
  {
    name: "Tarte tatin",
    description: nil,
    price: 16.00,
    vegetarian: true
  },
  {
    name: "Moelleux au chocolat",
    description: nil,
    price: 18.00,
    vegetarian: true
  }
].each_with_index do |item, index|
  cat_traiteur_desserts.menu_items.create!(
    name: item[:name],
    description: item[:description],
    price: item[:price],
    vegetarian: item[:vegetarian],
    position: index + 1,
    available: true
  )
end
puts "Created category: #{cat_traiteur_desserts.name} with #{cat_traiteur_desserts.menu_items.count} items"

# =============================================================================
# SUMMARY
# =============================================================================

puts ""
puts "=" * 50
puts "Seeding complete!"
puts "=" * 50
puts ""
puts "Menu summary:"
puts "  #{MenuCategory.count} categories total"
puts "    - Carte: #{MenuCategory.for_carte.count} categories"
puts "    - Boissons: #{MenuCategory.for_boissons.count} categories"
puts "    - Traiteur: #{MenuCategory.for_traiteur.count} categories"
puts "  #{MenuItem.count} items total"
puts ""
puts "Admin credentials:"
puts "  Email: admin@adelaide-cafe.fr"
puts "  Password: changeme2024"
puts ""
puts "Access admin at: http://localhost:3000/admin/login"
puts ""
