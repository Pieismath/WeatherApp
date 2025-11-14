//
//  WeatherAPI.swift
//  WeatherApp
//
//  Created by Jason Fang on 11/12/25.
//

import Foundation

enum WeatherAPI {
    static let geocodeBase = "https://nominatim.openstreetmap.org/search"
    static let weatherBase = "https://api.open-meteo.com/v1/forecast"

    static var decoder: JSONDecoder {
        let d = JSONDecoder()
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd'T'HH:mm"
        f.timeZone = TimeZone(secondsFromGMT: 0)
        d.dateDecodingStrategy = .formatted(f)

        return d
    }
}

extension WeatherAPI {

    static func getLocation(query: String) async throws -> Location? {
        var comp = URLComponents(string: geocodeBase)!
        comp.queryItems = [
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "addressdetails", value: "1"),
            URLQueryItem(name: "format", value: "json")
        ]

        guard let url = comp.url else { throw URLError(.badURL) }

        var req = URLRequest(url: url)
        req.setValue("WeatherApp/1.0 (jaydfds@gmail.com)", forHTTPHeaderField: "User-Agent")

        let (data, _) = try await URLSession.shared.data(for: req)
        return try decoder.decode([Location].self, from: data).first
    }

    static func getWeather(for loc: Location) async throws -> WeatherInfo {
        var comp = URLComponents(string: weatherBase)!
        comp.queryItems = [
            URLQueryItem(name: "latitude", value: String(loc.latitude)),
            URLQueryItem(name: "longitude", value: String(loc.longitude)),
            URLQueryItem(name: "hourly", value: "temperature_2m,precipitation_probability,precipitation"),
            URLQueryItem(name: "temperature_unit", value: "fahrenheit"),
            URLQueryItem(name: "forecast_days", value: "1")
        ]

        guard let url = comp.url else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try decoder.decode(WeatherInfo.self, from: data)
    }
}
