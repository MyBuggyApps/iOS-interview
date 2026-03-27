//
//  TahuduIconButton.swift
//  Tahudu
//
//  Created by Keyur Tailor on 11/03/26.
//

import SwiftUI

struct TahuduIconButton: View, Identifiable {
    internal var id = UUID().uuidString
    var type: TahuduButtonType
    var action: () -> ()
    
    var body: some View {
        Button {
            action()
        } label: {
            Image(systemName: type.systemImageName)
                .font(.title3)
                .foregroundColor(.teal)
        }
    }
}

enum TahuduButtonType {
    case filter
    case sort
    case favourite(Bool)
    
    var systemImageName: String {
        switch self {
        case .filter:
            return "slider.horizontal.3"
        case .sort:
            return "arrow.up.arrow.down"
        case .favourite(let isFavouriteSelected):
            return isFavouriteSelected ? "star.fill" : "star"
        }
    }
}

#Preview {
    TahuduIconButton(type: .filter, action: {
        print("Tapped")
    })
}
