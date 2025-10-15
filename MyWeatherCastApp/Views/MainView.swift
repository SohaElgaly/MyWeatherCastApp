//
//  MainView.swift
//  MyWeatherCastApp
//
//  Created by Soha Elgaly on 14/10/2025.
//

import SwiftUI

struct MainView: View {
    @StateObject var vm =  WeatherViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Image( vm.isMorning ? "morning" : "night")
                    .resizable()
                    .ignoresSafeArea()
        
                    
                    if vm.isLoading {
                        ProgressView("Loading Weather...")
                    } else if let weather = vm.weather {
                        VStack(spacing: 16) {
                            VStack(spacing: 5) {
                                HStack {
                                   
                                    TextField("Enter city name...", text: $vm.cityName)
                                        .padding(12)
                                        .background(Color.white.opacity(0.1))
                                        .cornerRadius(10)
                                        .autocorrectionDisabled(true)
                                        .textInputAutocapitalization(.words)
                                    
                                    Button {
                                        Task { await vm.fetchData()
                                            vm.cityName = ""
                                        }
                                    } label: {
                                        Image(systemName: "magnifyingglass")
                                            .font(.title2)
                                            .padding(8)
                                            .background(.ultraThinMaterial.opacity(0.1))
                                            .clipShape(Circle())
                                    }
                                }
                                
                                Text(weather.location.name)
                                    .font(.system(size: 40, weight: .semibold, design: .default))
                                
                                Text("\(Int(weather.current.temp_c))°C")
                                    .font(.system(size: 60, weight: .bold, design: .default))
                                
                                Text(weather.current.condition.text)
                                    .font(.system(size: 20, weight: .medium, design: .default))
                                
                                Text("H:\(Int(weather.forecast.forecastday[0].day.maxtemp_c))°  L:\(Int(weather.forecast.forecastday[0].day.mintemp_c))°")
                                    .font(.system(size: 25, weight:.bold, design: .default))
                                
                            } .foregroundStyle(vm.isMorning ? .black.opacity(0.9) : .white.opacity(0.9))
                               .padding()
                            
                            VStack(alignment: .leading, spacing: 5){
                                
                                Text("3-DAY FORECAST")
                                    .font(.title2)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(vm.isMorning ? .black.opacity(0.9) : .white.opacity(0.9))
                                ForEach(weather.forecast.forecastday) { day in
                                    NavigationLink(destination: MoreDegrees(forecastDay: day)) {
                                        HStack {
                                            Text(formatDateToDay(day.date))
                                            Spacer()
                                            AsyncImage(url: URL(string: "https:\(day.day.condition.icon)"))
                                            Text("H:\(Int(day.day.maxtemp_c))° - L:\(Int(day.day.mintemp_c))°").bold()
                                        }.padding()
                                            .foregroundStyle(vm.isMorning ? .black.opacity(0.9) : .white.opacity(0.9))
                                            .frame(maxWidth: .infinity)
                                            .background(Color.black.opacity(vm.isMorning ? 0.1 : 0.4) .blur(radius: 10))
                                            .cornerRadius(15)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 15)
                                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                            )
                                    }
                                }
                            }
                            HStack {
                                VStack(spacing: 20) {
                                    WeatherStat(title:"VISIBILITY", value: "\(weather.current.vis_km) Km", isMorning: vm.isMorning)
                                    WeatherStat(title: "HUMIDITY", value: "\(weather.current.humidity)%",isMorning: vm.isMorning)
                                }
                                Spacer()
                                VStack(spacing: 20) {
                                    WeatherStat(title: "FEELS LIKE", value: "\(weather.current.feelslike_c)°",isMorning: vm.isMorning)
                                    WeatherStat(title: "PRESSURE", value: "\(Int(weather.current.pressure_mb)) mb", isMorning: vm.isMorning)
                                    
                                }
                                
                            }.padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.black.opacity(vm.isMorning ? 0.1 : 0.4)
                                    .blur(radius: 10))
                                .cornerRadius(15)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 15)
                                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                )
                        }.padding()
                    }
                }
                
            }.task {
                await vm.fetchData()
            }
        }
    }


#Preview {
    MainView()
}
func formatDateToDay(_ dateString: String) -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd"
    
    if let date = formatter.date(from: dateString) {
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "EEEE"
        return outputFormatter.string(from: date)
    }
    return dateString
}

struct WeatherStat: View {
    let title: String
    let value: String
    let isMorning: Bool
    var body: some View {
        VStack {
            Text(title)
                .font(.callout)
            Text(value)
                .font(.title2)
        }
        .foregroundStyle(isMorning ? .black.opacity(0.9) : .white.opacity(0.9))
        .font(.system(size: 20, weight:.semibold))
    }
}
