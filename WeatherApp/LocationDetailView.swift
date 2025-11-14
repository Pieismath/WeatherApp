//
//  LocationDetailView.swift
//  WeatherApp
//
//  Created by Jason Fang on 11/12/25.
//

import SwiftUI
import MapKit

struct LocationDetailView: View {
    @Environment(WeatherViewModel.self) private var vm

    let location: Location

    @State private var weather: WeatherInfo?
    @State private var error: String?

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {

                Text(location.displayName)
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .padding()

                Map(initialPosition: .region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(
                            latitude: location.latitude,
                            longitude: location.longitude
                        ),
                        span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
                    )
                ))
                .frame(height: 240)
                .cornerRadius(12)
                .padding(.horizontal)


                if let w = weather {
                    let i = indexForCurrentHour(times: w.data.time)

                    if w.data.temperature.indices.contains(i) {
                        Text("Temperature: \(w.data.temperature[i], specifier: "%.1f") \(w.hourlyUnits.temperature)")
                        Text("Precipitation chance: \(w.data.precipitationProbability[i])\(w.hourlyUnits.precipitationProbability)")
                        Text("Precipitation: \(w.data.precipitation[i], specifier: "%.1f") \(w.hourlyUnits.precipitation)")
                    } else {
                        Text("Weather data is incomplete for the current hour.")
                            .foregroundColor(.orange)
                    }

                } else if let error {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    ProgressView("Loading...")
                }

                Button(vm.isFavorite(location) ? "Unfavorite" : "Favorite") {
                    vm.toggleFavorite(location)
                }
                .padding(.top)

                Spacer()
            }
            .padding(.bottom, 40)
        }
        .navigationTitle(location.address.city ?? location.displayName)
        .navigationBarTitleDisplayMode(.inline)
        .task { await loadWeather() }
    }

    private func loadWeather() async {
        do {
            weather = try await WeatherAPI.getWeather(for: location)
        } catch {
            self.error = "Could not load weather: \(error.localizedDescription)"
        }
    }

    private func indexForCurrentHour(times: [Date]) -> Int {
        let now = Date()
        let match = times.enumerated().min { a, b in
            abs(a.element.timeIntervalSince(now)) < abs(b.element.timeIntervalSince(now))
        }
        return match?.offset ?? 0
    }
}
