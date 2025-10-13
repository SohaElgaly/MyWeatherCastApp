//
//  MoreDegrees.swift
//  MyWeatherCastApp
//
//  Created by Soha Elgaly on 14/10/2025.
//

import SwiftUI

struct MoreDegrees: View {
    let forecastDay : ForecastDay
   
    @State var weatherCond: Bool = false
    var body: some View {
        ZStack {
            Image( weatherCond ? "morning" : "header")
                .resizable()
                .ignoresSafeArea()
           
            VStack(spacing: 1) {
                Text("Rest of the Day🌓")
                    .font(.largeTitle)
                    .bold()
                ForEach(forecastDay.hour) { hour in
                    HStack {
                        Text(hour.time.components(separatedBy: " " ).last ?? " " )
                        Spacer()
                        AsyncImage(url: URL(string: "https:\(hour.condition.icon)"))
                            .frame(width: 40, height: 40)
                        
                        Text("H:20° -  L: 10").bold()
                        
                    }.padding()
                        
                }
            }.bold()
            .foregroundStyle(weatherCond ? .black.opacity(0.9) : .white.opacity(0.9))
            
        }
    }
}

#Preview {
    MoreDegrees(forecastDay: <#ForecastDay#>)
}
