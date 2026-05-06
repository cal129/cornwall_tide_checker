🌊 Cornwall Tide Checker
A lightweight Ruby command‑line tool that fetches the next two tide events for Newquay using the official UK Hydrographic Office (UKHO) Tidal API.
This project focuses on clean API handling, safe environment‑variable configuration, and simple, readable output.
---
🚀 Features
• Live tide data from the UKHO API
• Uses the official Newquay station (ID: 0546)
• Shows the next two upcoming tide events
• No external gems required
• API key kept safe using environment variables
• Easy to extend or embed into other tools
---
📦 Requirements
• Ruby 3.x
• A UKHO API key (free from the Admiralty Developer Portal)


🔧 Setup
1. Clone the project

git clone https://github.com/yourusername/cornwall_tide_checker.git
cd cornwall_tide_checker



2. Create a `.env` file
Inside the project folder:

UKHO_API_KEY=your_api_key_here



3. Add `.env` to `.gitignore`
This keeps your key out of GitHub:

.env

Run script
Bash : ruby tide.rb

🖥️ Example Output

🌊 Cornwall Tide Checker
Location: Newquay (Station ID 0546)
-------------------------------------------
HighWater at 14:32 (5.1m)
LowWater at 20:51 (1.2m)


🗂️ How It Works
The script:
1. Loads your API key from .env (no gems needed)
2. Calls the UKHO endpoint for tidal events
3. Filters out past events
4. Selects the next two upcoming tides
5. Prints them in a clean, readable format
The code is intentionally minimal so it’s easy to understand and extend.