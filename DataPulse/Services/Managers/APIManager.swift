//
//  APIManager.swift
//  DataPulse
//
//  Created by user on 08.01.2026.
//

import Foundation
import CoreLocation

class APIManager {
    
    // MARK: - Fetch Weather
    func fetchWeather(coordinate: CLLocation) async throws -> WeatherForecast {
        let startOfWeek = Calendar.current.startOfWeek(for: Date())
        let endOfWeek = Calendar.current.endOfWeek(for: Date())
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.open-meteo.com"
        components.path = "/v1/forecast"
        components.queryItems = [
            URLQueryItem(name: "latitude", value: "\(coordinate.coordinate.latitude)"),
            URLQueryItem(name: "longitude", value: "\(coordinate.coordinate.longitude)"),
            URLQueryItem(name: "daily", value: "weather_code"),
            URLQueryItem(name: "hourly", value: "temperature_2m"),
            URLQueryItem(name: "start_date", value: formatter.string(from: startOfWeek)),
            URLQueryItem(name: "end_date", value: formatter.string(from: endOfWeek))
        ]
        
        guard let url = components.url else {
            throw NSError(domain: "APIManagerError", code: 2, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            print("bad response")
            throw URLError(.badServerResponse)
        }
        
        print(String(data: data, encoding: .utf8))
        guard let result = JSONManager.getJSONData(data) as WeatherForecast? else {
            print("bad deocde")
            throw URLError(.cannotDecodeRawData)
        }

        return result
    }
}
