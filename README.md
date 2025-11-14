# WeatherApp

A SwiftUI weather application that lets users search for locations, view current weather conditions, and save favorite places for quick access.  
The app uses the Nominatim Geocoding API to convert user-entered locations into latitude/longitude coordinates, and the Open-Meteo API to fetch hourly temperature, precipitation probability, and precipitation data.

## Features
- Search for any location using a text input field  
- View detailed weather information pulled dynamically from the Open-Meteo API  
- Favorite or unfavorite locations  
- Persistent storage for saved locations  
- Uses async/await networking and a clean MVVM structure  

## APIs Used
- **Nominatim Geocoding API** — converts addresses to coordinates  
- **Open-Meteo Weather API** — fetches temperature, precipitation probability, and precipitation  

## Tech Stack
- SwiftUI  
- MVVM  
- Codable models  
- Async/await networking  
- File-based persistent storage (not UserDefaults)

## Requirements
- Xcode 15 or later  
- iOS deployment target set appropriately for SwiftUI NavigationStack
