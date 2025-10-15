//
//  MoreDegrees.swift
//  MyWeatherCastApp
//
//  Created by Soha Elgaly on 14/10/2025.
//

import SwiftUI

struct MoreDegrees: View {
    let forecastDay : ForecastDay
    @StateObject private var vm = WeatherViewModel()
    
    var body: some View {
        ZStack {
            Image( vm.isMorning ? "morning" : "night")
                .resizable()
                .ignoresSafeArea()
            if vm.isLoading {
                ProgressView("Loading Weather...")
            } else if let weather = vm.weather {
                VStack(spacing: 12) {
                    Text("🌓")
                    .font(.largeTitle)
                    .bold()
               .padding(.top,10)
                    ScrollView {
                        Text(weather.location.name)
                            .font(.system(size: 40, weight: .semibold, design: .default))
                        
                        Text("\(Int(weather.current.temp_c))°C")
                            .font(.system(size: 60, weight: .bold, design: .default))
                        
                        Text(weather.current.condition.text)
                            .font(.system(size: 20, weight: .medium, design: .default))
                        
                        VStack {
                            ForEach(forecastDay.hour) { hour in
                                HStack {
                                    Text(hour.time.components(separatedBy: " " ).last ?? " " )
                                    Spacer()
                                    AsyncImage(url: URL(string: "https:\(hour.condition.icon)"))
                                        .frame(width: 40, height: 40)
                                    
                                    Text("\(Int(hour.temp_c))°C").bold()
                                    
                                }.padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.black.opacity(vm.isMorning ? 0.1 : 0.4)
                                        .blur(radius: 10))
                                    .cornerRadius(15)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 15)
                                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                    )
                                    .foregroundStyle(vm.isMorning ? .black : .white)
                                
                            }
                        }
                    }.foregroundStyle(vm.isMorning ? .black.opacity(0.9) : .white.opacity(0.9))
                }.padding()
                
            }
            
        }.task {
            await vm.fetchData()
        }
    }
    
}
#Preview {
    let sampleCondition = Condition(text: "Sunny", icon: "//cdn.weatherapi.com/weather/64x64/day/113.png")
    let sampleHours = [
        Hour(time: "2025-10-13 09:00", temp_c: 25.0, condition: sampleCondition),
        Hour(time: "2025-10-13 12:00", temp_c: 30.0, condition: sampleCondition),
        Hour(time: "2025-10-13 15:00", temp_c: 32.0, condition: sampleCondition)
    ]
    let sampleDay = Day(maxtemp_c: 33.0, mintemp_c: 21.0, condition: sampleCondition)
    let sampleForecastDay = ForecastDay(date: "2025-10-13", day: sampleDay, hour: sampleHours)
    
    return MoreDegrees(forecastDay: sampleForecastDay)
}

