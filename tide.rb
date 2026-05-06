require "net/http"
require "json"
require "time"

# Load .env manually (no gems needed)
if File.exist?(".env")
  File.readlines(".env").each do |line|
    key, value = line.strip.split("=", 2)
    ENV[key] = value
  end
end

API_KEY = ENV["UKHO_API_KEY"]
BASE_URL = "https://admiraltyapi.azure-api.net/uktidalapi/api/V1"
STATION_ID = "0546"  # NEWQUAY

if API_KEY.nil? || API_KEY.strip.empty?
  puts "❌ Error: UKHO_API_KEY is not set."
  puts "Create a .env file with: UKHO_API_KEY=your_key_here"
  exit
end

def fetch_tidal_events(station_id)
  url = URI("#{BASE_URL}/Stations/#{station_id}/TidalEvents")
  req = Net::HTTP::Get.new(url)
  req["Ocp-Apim-Subscription-Key"] = API_KEY

  res = Net::HTTP.start(url.hostname, url.port, use_ssl: true) do |http|
    http.request(req)
  end

  JSON.parse(res.body)
end

def next_two_events(events)
  now = Time.now
  future = events.select { |e| Time.parse(e["DateTime"]) > now }
  future.first(2)
end

events = fetch_tidal_events(STATION_ID)

if events.is_a?(Hash) && events["error"]
  puts "API Error: #{events["error"]["message"]}"
  exit
end

next_events = next_two_events(events)

puts "🌊 Cornwall Tide Checker"
puts "Location: Newquay (Station ID #{STATION_ID})"
puts "-------------------------------------------"

next_events.each do |e|
  time = Time.parse(e["DateTime"]).strftime("%H:%M")
  type = e["EventType"]
  height = e["Height"] ? "#{e["Height"]}m" : "N/A"
  puts "#{type} at #{time} (#{height})"
end

