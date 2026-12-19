//
//  MenuView.swift
//  DCAssortment16
//
//  Created by joe on 12/18/26.
//

import SwiftUI

struct MenuView: View {
    @AppStorage("selectedMenu") var selectedMenu: Menu = .compass
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        List(navigationItems) { item in
            Button {
                selectedMenu = item.menu
                dismiss()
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
    MenuView()
}
