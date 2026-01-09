//
//  LocationManager.swift
//  DataPulse
//
//  Created by user on 08.01.2026.
//

import Foundation
import CoreLocation
import Combine


final class LocationManager {
    
    private let manager = CLLocationManager()

    init() {
        manager.desiredAccuracy = kCLLocationAccuracyBest
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    func getCurrentLocation() async -> CLLocation? {
        do {
            for try await update in CLLocationUpdate.liveUpdates() {
                guard let location = update.location,
                      location.horizontalAccuracy > 0,
                      location.horizontalAccuracy <= 100 else { continue }
                return location
            }
        } catch {
            return nil
        }
        return nil
    }

    func getCityName(from location: CLLocation) async -> String? {
        let geocoder = CLGeocoder()
        let placemarks = try? await geocoder.reverseGeocodeLocation(location)
        return placemarks?.first?.locality
    }
}
