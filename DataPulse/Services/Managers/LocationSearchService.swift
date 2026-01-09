//
//  LocationSearchService.swift
//  DataPulse
//
//  Created by user on 08.01.2026.
//

import Foundation
import MapKit



import MapKit

final class LocationSearchManager {

    func search(query: String) async throws -> [MKMapItem] {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = query
        request.resultTypes = .address

        let search = MKLocalSearch(request: request)
        let response = try await search.start()

        return response.mapItems
    }
}
