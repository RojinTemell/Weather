//
//  weather_viewmodel.swift
//  Weather
//
//  Created by rojin on 5.04.2026.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class WeatherViewModel :ObservableObject {
    let service = WeatherService()
    @Published var weather: WeatherResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func fetchWeather(city: String = "London") async {
        isLoading = true
        errorMessage = nil

        do {
            let result = try await service.getWeather(city: city)
            self.weather = result
        } catch {
            self.errorMessage = "Veri alınamadı"
        }
        isLoading = false
    }

    



}

