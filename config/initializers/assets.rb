# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = '1.0'

# Add additional assets to the asset load path.
# Rails.application.config.assets.paths << Emoji.images_path
Rails.application.config.assets.paths << Rails.root.join('node_modules/bootstrap/dist/css')
Rails.application.config.assets.paths << Rails.root.join('node_modules/bootstrap-icons/font')
Rails.application.config.assets.paths << Rails.root.join('node_modules/bootstrap-slider/dist/css')
Rails.application.config.assets.paths << Rails.root.join('node_modules/leaflet-sidebar/src')

Rails.application.config.assets.paths << Rails.root.join('node_modules/openseadragon/build/openseadragon/images')

# Leaflet's CSS references url(images/layers.png) etc. relative to its dist directory
Rails.application.config.assets.paths << Rails.root.join('node_modules/leaflet/dist')
