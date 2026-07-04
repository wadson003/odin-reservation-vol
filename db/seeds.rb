
Airport.delete_all
Flight.delete_all

cay = Airport.create!(code: "CAY")
chp= Airport.create!(code: "CHP")
pap= Airport.create!(code: "PaP")
mia = Airport.create!(code: "MIA")

airports = [ cay, chp, pap, mia ]

5.times do |day|
  date = Time.zone.now + day.days
  airports.each do |dep_airport|
    airports.each do |arr_airport|
      next if dep_airport == arr_airport

      Flight.create!(
        departure_airport: dep_airport,
        arrival_airport: arr_airport,
        start_datetime: date.change(hour: 8, min: 0),
        flight_duration: rand(120..480)
      )

      Flight.create!(
        departure_airport: dep_airport,
        arrival_airport: arr_airport,
        start_datetime: date.change(hour: 16, min: 30),
        flight_duration: rand(120..480)
      )
    end
  end
end

puts "Base de données peuplée avec #{Airport.count} aéroports et #{Flight.count} vols !"
