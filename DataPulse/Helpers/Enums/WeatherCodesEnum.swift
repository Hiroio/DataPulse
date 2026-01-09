//
//  Enums.swift
//  DataPulse
//
//  Created by user on 09.01.2026.
//

import Foundation
import SwiftUI

enum WeatherCode: Int, Codable {
    
    case clearSky = 0

    case mainlyClear = 1
    case partlyCloudy = 2
    case overcast = 3

    case fog = 45
    case depositingRimeFog = 48

    case drizzleLight = 51
    case drizzleModerate = 53
    case drizzleDense = 55

    case freezingDrizzleLight = 56
    case freezingDrizzleDense = 57

    case rainSlight = 61
    case rainModerate = 63
    case rainHeavy = 65

    case freezingRainLight = 66
    case freezingRainHeavy = 67

    case snowSlight = 71
    case snowModerate = 73
    case snowHeavy = 75

    case snowGrains = 77

    case rainShowersSlight = 80
    case rainShowersModerate = 81
    case rainShowersViolent = 82

    case snowShowersSlight = 85
    case snowShowersHeavy = 86

    case thunderstormSlightOrModerate = 95
    case thunderstormWithHailSlight = 96
    case thunderstormWithHailHeavy = 99
}

extension WeatherCode {
    var systemImageName: String {
        switch self {
        case .clearSky:
            return "sun.max"

        case .mainlyClear, .partlyCloudy:
            return "cloud.sun"

        case .overcast:
            return "cloud"

        case .fog, .depositingRimeFog:
            return "cloud.fog"

        case .drizzleLight, .drizzleModerate, .drizzleDense:
            return "cloud.drizzle"

        case .freezingDrizzleLight, .freezingDrizzleDense:
            return "cloud.sleet"

        case .rainSlight, .rainModerate, .rainHeavy:
            return "cloud.rain"

        case .freezingRainLight, .freezingRainHeavy:
            return "cloud.sleet"

        case .snowSlight, .snowModerate, .snowHeavy, .snowGrains:
            return "cloud.snow"

        case .rainShowersSlight, .rainShowersModerate, .rainShowersViolent:
            return "cloud.heavyrain"

        case .snowShowersSlight, .snowShowersHeavy:
            return "cloud.snow"

        case .thunderstormSlightOrModerate,
             .thunderstormWithHailSlight,
             .thunderstormWithHailHeavy:
            return "cloud.bolt.rain"
        }
    }
}

extension WeatherCode {
    var description: String {
        switch self {
        case .clearSky:
            return "Clear sky"

        case .mainlyClear:
            return "Mainly clear"
        case .partlyCloudy:
            return "Partly cloudy"
        case .overcast:
            return "Overcast"

        case .fog, .depositingRimeFog:
            return "Fog"

        case .drizzleLight:
            return "Light drizzle"
        case .drizzleModerate:
            return "Moderate drizzle"
        case .drizzleDense:
            return "Dense drizzle"

        case .freezingDrizzleLight:
            return "Freezing drizzle (light)"
        case .freezingDrizzleDense:
            return "Freezing drizzle (dense)"

        case .rainSlight:
            return "Light rain"
        case .rainModerate:
            return "Moderate rain"
        case .rainHeavy:
            return "Heavy rain"

        case .freezingRainLight:
            return "Freezing rain (light)"
        case .freezingRainHeavy:
            return "Freezing rain (heavy)"

        case .snowSlight:
            return "Light snow"
        case .snowModerate:
            return "Moderate snow"
        case .snowHeavy:
            return "Heavy snow"

        case .snowGrains:
            return "Snow grains"

        case .rainShowersSlight:
            return "Light rain showers"
        case .rainShowersModerate:
            return "Moderate rain showers"
        case .rainShowersViolent:
            return "Violent rain showers"

        case .snowShowersSlight:
            return "Light snow showers"
        case .snowShowersHeavy:
            return "Heavy snow showers"

        case .thunderstormSlightOrModerate:
            return "Thunderstorm"

        case .thunderstormWithHailSlight:
            return "Thunderstorm with hail"
        case .thunderstormWithHailHeavy:
            return "Severe thunderstorm with hail"
        }
    }
}


extension WeatherCode {
    var color: Color {
        switch self {
        case .clearSky:
            return Color.cyan

        case .mainlyClear:
            return Color.cyan
        case .partlyCloudy:
            return Color.gray
        case .overcast:
            return Color.gray

        case .fog, .depositingRimeFog:
            return Color.gray

        case .drizzleLight:
            return Color.gray.mix(with: .blue, by: 0.2)
        case .drizzleModerate:
            return Color.gray.mix(with: .blue, by: 0.4)
        case .drizzleDense:
            return Color.white.mix(with: .blue, by: 0.3)

        case .freezingDrizzleLight:
            return Color.gray.mix(with: .blue, by: 0.1)
        case .freezingDrizzleDense:
            return Color.gray.mix(with: .blue, by: 0.1)

        case .rainSlight:
            return Color.blue.mix(with: .black, by: 0.3)
        case .rainModerate:
            return Color.blue.mix(with: .black, by: 0.3)
        case .rainHeavy:
            return Color.blue.mix(with: .black, by: 0.3)

        case .freezingRainLight:
            return Color.blue.mix(with: .white, by: 0.2)
        case .freezingRainHeavy:
            return Color.blue.mix(with: .white, by: 0.5)

        case .snowSlight:
            return Color.white.mix(with: .gray, by: 0.2)
        case .snowModerate:
            return Color.white.mix(with: .gray, by: 0.2)
        case .snowHeavy:
            return Color.white.mix(with: .gray, by: 0.2)

        case .snowGrains:
            return Color.white.mix(with: .gray, by: 0.2)

        case .rainShowersSlight:
            return Color.blue.mix(with: .gray, by: 0.2)
        case .rainShowersModerate:
            return Color.blue.mix(with: .gray, by: 0.2)
        case .rainShowersViolent:
            return Color.blue.mix(with: .gray, by: 0.2)

        case .snowShowersSlight:
            return Color.white.mix(with: .gray, by: 0.2)
        case .snowShowersHeavy:
            return Color.white.mix(with: .gray, by: 0.2)

        case .thunderstormSlightOrModerate:
            return Color.blue.mix(with: .gray, by: 0.5)

        case .thunderstormWithHailSlight:
            return Color.white.mix(with: .gray, by: 0.7)
        case .thunderstormWithHailHeavy:
            return Color.white.mix(with: .gray, by: 0.5)
        }
    }
}

