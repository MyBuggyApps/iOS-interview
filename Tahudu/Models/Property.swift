//
//  Property.swift
//  Tahudu
//
//  Created by Keyur Tailor on 11/03/26.
//

import Foundation

struct Property: Identifiable {
    let id: String
    let title: String
    let priceText: String
    let subtitle: String
    let deliveryText: String
    let images: [String]
    let tags: [PropertyTag]
    let publishedText: String
    let lastContactedText: String?
    let contactOptions: [ContactOption]
}

extension Property {

    init(dto: PropertyDTO) {
        id = dto.id
        title = dto.type

        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        let price = formatter.string(from: NSNumber(value: dto.price)) ?? "\(dto.price)"
        priceText = "\(price) \(dto.currency)"
        subtitle = dto.bedrooms.map { "\($0) Beds" } ?? "Studio"
        deliveryText = "Delivery: \(dto.deliveryYear)"
        images = dto.images
        tags = dto.tags.compactMap { PropertyTag(rawValue: $0) }
        publishedText = "Published \(Self.relativeDate(dto.publishedAt))"
        lastContactedText = dto.lastContactedAt.map {
            "Last contacted \(Self.relativeDate($0))"
        }
        contactOptions = dto.contactOptions.compactMap {
            ContactOption(rawValue: $0)
        }
    }

    static func relativeDate(_ iso: String) -> String {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: iso) else { return "" }

        let relative = RelativeDateTimeFormatter()
        return relative.localizedString(for: date, relativeTo: Date())
    }
}
