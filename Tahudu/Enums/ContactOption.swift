//
//  ContactOption.swift
//  Tahudu
//
//  Created by Keyur Tailor on 23/03/26.
//

import SwiftUI

enum ContactOption: String, Hashable {
    case phone
    case email
    case whatsapp

    var icon: String {
        switch self {
        case .phone: return "phone.fill"
        case .email: return "envelope.fill"
        case .whatsapp: return "message.fill"
        }
    }

    var color: Color {
        switch self {
        case .phone, .email: return .red
        case .whatsapp: return .green
        }
    }
}
