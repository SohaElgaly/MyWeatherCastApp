//
//  WeatherViewModel.swift
//  MyWeatherCastApp
//
//  Created by Soha Elgaly on 14/10/2025.
//

import Foundation

@MainActor
class WeatherViewModel: ObservableObject{
    @Published var weather : WeatherResponse?
    @Published var isLoading: Bool = false
    @Published var isMorning = true
    @Published var cityName: String = ""
    private let networkService = NetworkService()
   
    
    
    init() {
        updateTime()
        Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in
            Task { @MainActor in
                self.updateTime()
            }
        }
    }

    private func updateTime() {
        let hour = Calendar.current.component(.hour, from: Date())
        isMorning = hour >= 5 && hour < 18
    }

    
    func fetchData() async {
        let query = cityName.isEmpty ? "auto:ip" : cityName.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "auto:ip"
               
               let url = "https://api.weatherapi.com/v1/forecast.json?key=ac625a5f41b5402e9b1131010251310&q=\(query)&days=3&aqi=yes&alerts=no"
               
               guard let downloadedWeather: WeatherResponse = await networkService.downloadData(fromURL: url)
               else { return }
               
               weather = downloadedWeather
               cityName = downloadedWeather.location.name
               cityName = ""
       }
}
