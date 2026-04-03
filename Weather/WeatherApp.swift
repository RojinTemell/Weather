//
//  WeatherApp.swift
//  Weather
//
//  Created by rojin on 3.04.2026.
//

import SwiftUI

@main
struct WeatherApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(weatherList: WeatherModelList.weatherList)
        }
    }
}
