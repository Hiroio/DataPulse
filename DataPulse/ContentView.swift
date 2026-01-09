//
//  ContentView.swift
//  DataPulse
//
//  Created by user on 08.01.2026.
//

import SwiftUI
internal import _LocationEssentials
import MapKit


struct ContentView: View {
    @StateObject private var vm = MainViewModel()
    var body: some View {
        VStack {
            if let town = vm.currentTown{
                Text(town)
                    .font(.title2.bold())
            }
            if let weather = vm.weather  {
                WeatherWidget(weather: weather)
            }else{
                ProgressView()
            }
            
            if let location = vm.userLocation {
                Map(coordinateRegion: .constant(MKCoordinateRegion(center: location.coordinate, span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5))), interactionModes: [], showsUserLocation: true)
                    .frame(width: 400, height: 300)
                Text("Latitude: \(location.coordinate.latitude)")
                Text("Longitude: \(location.coordinate.longitude)")
                Text("Time: \(location.timestamp)")
            } else {
                Text("No location data available.")
                ProgressView()
            }
            
        }
        .task {
            vm.onAppear()
        }
        .padding()
    }
    
    func dateToString(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        return formatter.string(from: date)
    }

}

#Preview {
    ContentView()
}
