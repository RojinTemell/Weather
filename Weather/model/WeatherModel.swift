//
//  WeatherModel.swift
//  Weather
//
//  Created by rojin on 3.04.2026.
//

import Foundation

struct WeatherModel :Identifiable {
    var id = UUID()
    let day: String
    let image :String
    let temp : Int
}
struct WeatherModelList {
    static let weatherList :[WeatherModel] = [
        WeatherModel(day: "MON", image: "cloud.sun.fill", temp: 24),
        WeatherModel(day: "TUE", image: "moon.fill", temp: 27),
        WeatherModel(day: "WED", image: "sun.max.fill", temp: 25),
        WeatherModel(day: "THU", image: "sun.horizon.fill", temp: 20),
        WeatherModel(day: "FRI", image: "moon.stars.fill", temp: 32),
        WeatherModel(day: "SAT", image: "cloud.fill", temp: 27),
        WeatherModel(day: "SUN", image: "cloud.drizzle.fill", temp: 18),
    ]
}
