//
//  PropertyService.swift
//  Tahudu
//
//  Created by Keyur Tailor on 23/03/26.
//

import Foundation

final class PropertyService {
    func fetchProperties() async throws -> [Property] {
        let url = URL(string: "https://simplejsoncms.com/api/m6nfoc4jlw")!
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoded = try JSONDecoder().decode(PropertyResponse.self, from: data)
        return decoded.listings.map { Property(dto: $0) }
    }
}
