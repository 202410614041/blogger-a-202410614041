# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
posts = YAML.load_file(Rails.root.join("db/data/posts.json"), symbolize_names: true)
posts.each do |post|
    Post.find_or_create_by(title: post[:title], article: post[:article], status: post[:status])
end