//
//  PropertyImageCarousel.swift
//  Tahudu
//
//  Created by Keyur Tailor on 23/03/26.
//

import SwiftUI

struct PropertyImageCarousel: View {

    let images: [String]
    @State private var index = 0

    var body: some View {

        ZStack {
            TabView(selection: $index) {
                ForEach(images.indices, id: \.self) { i in
                    Image(images[i])
                        .resizable()
                        .scaledToFill()
                        .tag(i)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            VStack {
                Spacer()

                HStack {
                    ForEach(images.indices, id: \.self) { i in
                        Circle()
                            .fill(i == index ? .white : .white.opacity(0.4))
                            .frame(width: 6, height: 6)
                    }
                }
                .padding(.bottom, 10)
            }
        }
    }
}
