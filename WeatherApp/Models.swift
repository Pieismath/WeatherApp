//
//  Models.swift
//  WeatherApp
//
//  Created by Jason Fang on 11/12/25.
//

import Foundation

struct Location: Identifiable, Codable {
    let lat: String
    let lon: String
    
    let display_name: String?
    let address: Address
    let name: String?

    var id: String { "\(lat)_\(lon)" }
    var latitude: Double { Double(lat) ?? 0 }
    var longitude: Double { Double(lon) ?? 0 }
    var displayName: String {
        display_name ?? name ?? address.city ?? "Unknown Location"
    }

    enum CodingKeys: String, CodingKey {
        case lat, lon, display_name, address, name
    }
}

struct Address: Codable {
    let city: String?
    let county: String?
    let state: String?
    let country: String?
    let country_code: String?
}

struct WeatherInfo: Decodable {
    let hourlyUnits: HourlyUnits
    let data: WeatherData

    enum CodingKeys: String, CodingKey {
        case hourlyUnits = "hourly_units"
        case data = "hourly"
    }
}

struct HourlyUnits: Decodable {
    let time: String
    let temperature: String
    let precipitationProbability: String
    let precipitation: String

    enum CodingKeys: String, CodingKey {
        case time
        case temperature = "temperature_2m"
        case precipitationProbability = "precipitation_probability"
        case precipitation
    }
}

struct WeatherData: Decodable {
    let time: [Date]
    let temperature: [Double]
    let precipitationProbability: [Int]
    let precipitation: [Double]

    enum CodingKeys: String, CodingKey {
        case time
        case temperature = "temperature_2m"
        case precipitationProbability = "precipitation_probability"
        case precipitation
    }
}
