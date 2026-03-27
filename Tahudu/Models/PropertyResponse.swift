//
//  PropertyResponse.swift
//  Tahudu
//
//  Created by Keyur Tailor on 23/03/26.
//

import Foundation

struct PropertyResponse: Codable {
    let listings: [PropertyDTO]
}

struct PropertyDTO: Codable {
    let id: String
    let type: String
    let deliveryYear: Int
    let price: Int
    let currency: String
    let priceInclusive: Bool
    let location: String
    let bedrooms: Int?
    let bathrooms: Int
    let areaSqft: Int
    let publishedAt: String
    let lastContactedAt: String?
    let tags: [String]
    let images: [String]
    let contactOptions: [String]
}
