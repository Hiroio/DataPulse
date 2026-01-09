//
//  MainViewModel.swift
//  DataPulse
//
//  Created by user on 08.01.2026.
//

import Foundation
import Combine
import CoreLocation

@MainActor
final class MainViewModel: ObservableObject {

    @Published var userLocation: CLLocation?
    @Published var currentTown: String?
    @Published var weather: WeatherForecast?

    private let locationService = LocationManager()
    private let weatherService = APIManager()


    func onAppear() {
        locationService.requestPermission()
        
        Task {
            guard let location = await locationService.getCurrentLocation() else { return }
            self.userLocation = location
            self.currentTown = await locationService.getCityName(from: location)
            self.weather = try? await weatherService.fetchWeather(coordinate: location)
        }
    }
}
