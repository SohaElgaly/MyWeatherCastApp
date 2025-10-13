//
//  WeatherModel.swift
//  MyWeatherCastApp
//
//  Created by Soha Elgaly on 14/10/2025.
//

import Foundation
struct WeatherResponse: Codable {
    let location: Location
    let current: Current
    let forecast: Forecast
}

struct Location: Codable {
    let name: String
}

struct Current: Codable {
    let temp_c: Double
    let condition: Condition
    let humidity: Int
    let feelslike_c: Double
    let vis_km: Double
    let pressure_mb: Double
}

struct Forecast: Codable {
    let forecastday: [ForecastDay]
}

struct ForecastDay: Codable, Identifiable {
    let date: String
    let day: Day
    let hour: [Hour]
    var id: String { date }
}

struct Day: Codable {
    let maxtemp_c: Double
    let mintemp_c: Double
    let condition: Condition
}

struct Hour: Codable, Identifiable {
    let time: String
    let temp_c: Double
    let condition: Condition
    var id: String { time }
}

struct Condition: Codable {
    let text: String
    let icon: String
}
