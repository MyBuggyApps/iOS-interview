//
//  PropertyCardView.swift
//  Tahudu
//
//  Created by Keyur Tailor on 11/03/26.
//

import SwiftUI

struct PropertyCardView: View {

    let property: Property
    let isFavorite: Bool
    let onFavoriteTap: () -> Void

    var body: some View {

        VStack(alignment: .leading, spacing: 0) {

            ZStack(alignment: .topLeading) {

                PropertyImageCarousel(images: property.images)
                    .frame(height: 210)

                VStack(alignment: .leading, spacing: 0) {
                    ForEach(property.tags, id: \.self) { tag in
                        Text(tag.title)
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 6)
                            .background(tag.color)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .padding(2)
                            .padding(.leading, 6)
                    }
                }
                .padding(.top)
                
                HStack {
                    Spacer()

                    Button {
                        favouriteButtonTapped()
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Color.black.opacity(0.35))
                            .clipShape(Circle())
                    }
                    .padding(12)
                }
            }

            VStack(alignment: .leading, spacing: 12) {

                HStack(spacing: 8) {

                    Text(property.title)
                        .foregroundColor(.gray)

                    Text(property.deliveryText)
                        .font(.caption)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 6)
                        .background(Color.purple.opacity(0.1))
                        .cornerRadius(12)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)

                Text(property.priceText)
                    .font(.system(size: 24, weight: .bold))
                    .padding(.bottom, 8)
                    .padding(.horizontal, 16)
                    .padding(.top, -16)

                HStack(spacing: 8) {
                    Image(systemName: "bed.double")
                    Text(property.subtitle)
                }
                .padding(8)
                .padding(.horizontal, 16)
                
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.gray)

                HStack {

                    Text("Published \(property.publishedText)")
                        .font(.caption)
                        .foregroundColor(.gray)

                    Spacer()

                    HStack(spacing: 12) {
                        ContactButton(.phone) {
                            callButtonTapped()
                        }
                        ContactButton(.email) {
                            emailButtonTapped()
                        }
                        ContactButton(.whatsApp) {
                            whatsappButtonTapped()
                        }
                    }
                }
                .padding(.bottom, 16)
                .padding(.horizontal, 16)
            }

            if let lastContactedText = property.lastContactedText {
                HStack(spacing: 8) {

                    Image(systemName: "phone")

                    Text(lastContactedText)
                        .font(.caption)
                        .padding(4)

                    Spacer()
                }
                .font(.caption)
                .padding(.leading, 6)
                .background(Color(red: 0.93, green: 0.87, blue: 0.63))
            }
        }
        .background(Color.white)
        .cornerRadius(18)
        .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
    }
}

extension PropertyCardView {
    private func callButtonTapped() {
        print(#function)
    }
    
    private func emailButtonTapped() {
        print(#function)
    }
    
    private func whatsappButtonTapped() {
        print(#function)
    }
    
    private func favouriteButtonTapped() {
        print(#function)
        onFavoriteTap()
    }
}

#Preview {
    PropertyCardView(property: Property(dto: PropertyDTO(id: "prop_001", type: "Apartment", deliveryYear: 2022, price: 2575000, currency: "AED", priceInclusive: true, location: "Laguna Tower, Lake Almas West, Jumeirah Lake Tower", bedrooms: nil, bathrooms: 1, areaSqft: 1356, publishedAt: "2024-11-28T00:00:00Z", lastContactedAt: "2021-07-28T00:00:00Z", tags: ["verified", "new_construction", "live_viewing"], images: ["FirstImage", "SecondImage"], contactOptions: ["phone", "email", "whatsapp"])), isFavorite: false) {
        
    }
}
