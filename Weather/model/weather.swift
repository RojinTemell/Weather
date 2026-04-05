//
//  weather.swift
//  Weather
//
//  Created by rojin on 5.04.2026.
//

import Foundation

struct WeatherResponse : Codable{
    let name    : String
    let main    : Main
    let weather :[Weather]

}
struct Weather :Codable{
    let main        :String
    let description :String
    let icon        :String

}
struct Main :Codable {
    let temp :Double
}

extension Weather {
    var iconURL: URL? {
        URL(string: "https://openweathermap.org/img/wn/\(icon)@2x.png")
    }
}
