//
//  TahuduSearchBar.swift
//  Tahudu
//
//  Created by Keyur Tailor on 11/03/26.
//

import SwiftUI

struct TahuduSearchBar: View {
    @State private var searchText: String = ""
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)

            TextField("City, area or building", text: $searchText)
                .font(.system(size: 16))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.white)
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
        )
    }
}

#Preview {
    TahuduSearchBar()
}
