//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by Jason Fang on 11/12/25.
//

import Foundation
import Observation

@Observable
class WeatherViewModel {
    var favorites: [Location] = []
    var selectedLocation: Location?

    init() {
        loadFavorites()
    }

    func toggleFavorite(_ location: Location) {
        if let index = favorites.firstIndex(where: { $0.id == location.id }) {
            favorites.remove(at: index)
        } else {
            favorites.append(location)
        }
        saveFavorites()
    }

    func isFavorite(_ location: Location) -> Bool {
        favorites.contains(where: { $0.id == location.id })
    }

    private let fileName = "favorites.json"

    private func fileURL() -> URL? {
        try? FileManager.default.url(
            for: .documentDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        ).appendingPathComponent(fileName)
    }

    func saveFavorites() {
        guard let url = fileURL() else { return }
        do {
            let data = try JSONEncoder().encode(favorites)
            try data.write(to: url)
        } catch {
            print("save error:", error)
        }
    }

    func loadFavorites() {
        guard let url = fileURL(),
              FileManager.default.fileExists(atPath: url.path)
        else { return }

        do {
            let data = try Data(contentsOf: url)
            favorites = try JSONDecoder().decode([Location].self, from: data)
        } catch {
            print("load error:", error)
        }
    }
}
