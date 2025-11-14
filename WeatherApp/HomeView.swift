//
//  HomeView.swift
//  WeatherApp
//
//  Created by Jason Fang on 11/12/25.
//

import SwiftUI

struct HomeView: View {
    @Environment(WeatherViewModel.self) private var vm
    @State private var query = ""
    @State private var found: Location?
    @State private var error: String?

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                TextField("City or address", text: $query)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)

                Button("Search") {
                    Task { await search() }
                }

                if let error { Text(error).foregroundColor(.red) }

                List {
                    Section("Favorites") {
                        ForEach(vm.favorites) { loc in
                            // FIX: Handle optional display_name
                            NavigationLink(loc.display_name ?? loc.name ?? "Unknown Location") {
                                LocationDetailView(location: loc)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Weather")
            .navigationDestination(isPresented: Binding(
                get: { found != nil },
                set: { if !$0 { found = nil } }
            )) {
                if let f = found {
                    LocationDetailView(location: f)
                }
            }
        }
    }

    private func search() async {
        guard !query.isEmpty else {
            error = "Please enter a location."
            return
        }
        do {
            error = nil
            found = nil
            found = try await WeatherAPI.getLocation(query: query)
            if found == nil {
                error = "No results found for \"\(query)\"."
            }
        } catch {
            self.error = "Search failed: The data couldn't be read because it isn't in the correct format. Check console for details."
            print("--- API Search Error ---")
            print("Full Decoding Error:", error)
            print("------------------------")
        }
    }
}
