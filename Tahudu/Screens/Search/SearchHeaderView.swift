//
//  SearchHeaderView.swift
//  Tahudu
//
//  Created by Keyur Tailor on 11/03/26.
//

import SwiftUI

struct SearchHeaderView: View {
    var leftButtons: [TahuduIconButton]?
    var rightButtons: [TahuduIconButton]?
    var body: some View {
        VStack(spacing: 14) {

            HStack {
                HStack(spacing: 20) {
                    ForEach(leftButtons ?? []) { button in
                        button
                    }
                }

                Spacer()

                HStack(spacing: 20) {
                    ForEach(rightButtons ?? []) { button in
                        button
                    }
                }
            }
            
            TahuduSearchBar()
        }
        .padding(.horizontal, 16)
        .padding(.top, 10)
        .padding(.bottom, 12)
    }
}

#Preview {
    SearchHeaderView(leftButtons: [
        TahuduIconButton(type: .filter, action: {
            print("Tapped")
        }),
        TahuduIconButton(type: .sort, action: {
            print("Tapped")
        })
    ], rightButtons: [
        TahuduIconButton(type: .favourite(true), action: {
            print("Tapped")
        })
    ])
}
