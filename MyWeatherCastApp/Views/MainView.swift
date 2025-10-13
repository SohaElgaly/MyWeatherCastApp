//
//  MainView.swift
//  MyWeatherCastApp
//
//  Created by Soha Elgaly on 14/10/2025.
//

import SwiftUI

struct MainView: View {
    @State private var weather: [String] = ["Monday","Friday","Tuesday"]
    @State var weatherCond: Bool = true
    var body: some View {
        NavigationStack {
            ZStack {
                
                Image( weatherCond ? "morning" : "header")
                    .resizable()
                    .ignoresSafeArea()
                
                VStack(spacing: 16) {
                    VStack(spacing: 5) {
                        Text("Cairo")
                            .font(.system(size: 40, weight: .semibold, design: .default))
                        
                        Text("33°")
                            .font(.system(size: 40, weight: .bold, design: .default))
           
                        Text("Partly Cloudy")
                            .font(.system(size: 25, weight: .medium, design: .default))
                 
                        Text("H:33° L:18°")
                            .font(.system(size: 25, weight:.bold, design: .default))
                      
                    } .foregroundStyle(weatherCond ? .black.opacity(0.9) : .white.opacity(0.9))
                        .padding()
                    
                    VStack(alignment: .leading, spacing: 5){
                        
                        Text("3-DAY FORECAST")
                            .font(.title2)
                            .foregroundStyle(weatherCond ? .black.opacity(0.9) : .white.opacity(0.9))
                        ForEach(weather, id:\.self) { day in
                            NavigationLink(destination: MoreDegrees()) {
                                HStack {
                                    Text(day)
                                    Spacer()
                                    Image(systemName: "sun.max")
                                        .frame(width: 40, height: 40)
                                    
                                    Text("H:20° -  L: 10").bold()
                                    
                                }.padding()
                                    .foregroundStyle(weatherCond ? .black.opacity(0.9) : .white.opacity(0.9))
                                    .frame(maxWidth: .infinity)
                                    .background(.ultraThinMaterial.opacity(0.85))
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
                            WeatherStat(title: "Visibility", value: "15 km")
                            WeatherStat(title: "Humidity", value: "17")
                        }
                        Spacer()
                        VStack(spacing: 20) {
                            WeatherStat(title: "Feels Like", value: "18")
                            WeatherStat(title: "Pressure", value: "1.012")
                        }
                        
                    }.padding()
                        .frame(maxWidth: .infinity)
                        .background(.ultraThinMaterial.opacity(0.85))
                        .cornerRadius(15)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                        )
                }.padding()
            }
        }
    }
}

#Preview {
    MainView()
}
struct WeatherStat: View {
    let title: String
    let value: String
    @State private var weatherCond: Bool = true
    var body: some View {
        VStack {
            Text(title)
                .font(.callout)
            Text(value)
                .font(.title2)
        }
        .foregroundStyle(weatherCond ? .black.opacity(0.9) : .white.opacity(0.9))
        .font(.system(size: 20, weight:.semibold))
    }
}
