//
//  WeatherAppApp.swift
//  WeatherApp
//
//  Created by Jason Fang on 11/12/25.
//

import SwiftUI

@main
struct WeatherAppApp: App {
    @State private var vm = WeatherViewModel()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(vm)
        }
    }
}
