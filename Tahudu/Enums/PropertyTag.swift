//
//  PropertyTag.swift
//  Tahudu
//
//  Created by Keyur Tailor on 23/03/26.
//

import SwiftUI

enum PropertyTag: String, Hashable {
    case verified
    case newConstruction = "new_construction"
    case liveViewing = "live_viewing"

    var title: String {
        switch self {
        case .verified: return "VERIFIED"
        case .newConstruction: return "NEW CONSTRUCTION"
        case .liveViewing: return "LIVE VIEWING"
        }
    }

    var color: Color {
        switch self {
        case .verified: return .green
        case .newConstruction: return .blue
        case .liveViewing: return .orange
        }
    }
}
