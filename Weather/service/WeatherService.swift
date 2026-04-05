//
//  WeatherService.swift
//  Weather
//
//  Created by rojin on 5.04.2026.
//

import Foundation

struct WeatherService {
    let key = "b79de1a9921c0b9567a53eee463f67e5"
    
    func getWeather(city :String) async throws -> WeatherResponse{
        let endpoint = "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=\(key)&units=metric"

        guard let url = URL(string: endpoint) else {
            throw WeatherError.invalidError
        }
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw WeatherError.invalidResponse
        }
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(WeatherResponse.self,from:data)
        }catch {
            throw WeatherError.invalidData
        }
    }
}
