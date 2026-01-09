//
//  WeatherWidget.swift
//  DataPulse
//
//  Created by user on 08.01.2026.
//

import SwiftUI

struct WeatherWidget: View {
    let weather: WeatherForecast
    let today = Date()
    var body: some View {

        HStack{
            HStack{
                Text("\(Float(weather.hourlyData[today.roundedToHour()] ?? 0).formatted(.number))°")
                    .font(.system(size: 30, weight: .bold, design: .default))
                
                VStack{
                    Image(systemName: weather.DailyCodes[today.startOfDay()]?.systemImageName ?? "")
                        .font(.system(size: 40, weight: .bold, design: .default))
                    
                    Text(weather.DailyCodes[today.startOfDay()]?.description ?? "")
                }
            }
            .frame(maxWidth: .infinity)
                VStack{
                    ForEach(0..<4, id: \.self){
                        let hour = Calendar.current.date(byAdding: .hour, value: (-1 + $0), to: today)!
                        HStack{
                            Text(hour.roundedToHour().formatted(.dateTime.hour().minute()))
                                .font(.caption2)
                            Text("\(Float(weather.hourlyData[hour.roundedToHour()] ?? 0).formatted(.number))°")
                                .font(.headline)
                        }
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.leading)
                        
                    }
                }
            
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
                weather.DailyCodes[today.startOfDay()]?.color ?? Color.cyan
        )
        .clipShape(.rect(cornerRadius: 30))
        .shadow(radius: 5)
    }
}

#Preview {
    WeatherWidget(weather: WeatherForecast.preview)
}
