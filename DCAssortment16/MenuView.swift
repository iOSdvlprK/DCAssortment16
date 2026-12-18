//
//  MenuView.swift
//  DCAssortment16
//
//  Created by joe on 12/18/26.
//

import SwiftUI

struct MenuView: View {
    @Binding var selectedMenu: Menu
    
    var body: some View {
        List(navigationItems) { item in
            Button {
                selectedMenu = item.menu
            } label: {
                Label(item.title, systemImage: item.icon)
                    .foregroundStyle(.primary)
                    .padding(8)
            }
        }
        .listStyle(.plain)
    }
}

#Preview {
    MenuView(selectedMenu: .constant(.compass))
}
