# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
room = Room.find_or_create_by!(name: "room 101")

Ticket.find_or_create_by!(room: room, title: "Projector does not turn on") do |ticket|
  ticket.description = "The projector in room 101 does not respond."
  ticket.status = "Open"
end
