//
//  ActionButtonView.swift
//  DCAssortment16
//
//  Created by joe on 1/2/27.
//

import SwiftUI

struct ActionButtonView: View {
    var body: some View {
        ZStack {
            Image(.UI_1)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .clipShape(RoundedRectangle(cornerRadius: 50))
            Rectangle()
                .fill(.ultraThinMaterial)
                .overlay(Rectangle().fill(.black.opacity(0.5)).blendMode(.overlay))
                .mask(canvas)
                .shadow(color: .white.opacity(0.2), radius: 0, x: -1, y: -1)
                .shadow(color: .black.opacity(0.2), radius: 0, x: 1, y: 1)
                .shadow(color: .black.opacity(0.5), radius: 10, x: 10, y: 10)
                .overlay(
                    Image(systemName: "plus")
                        .font(.system(size: 30))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                        .offset(x: -28, y: -28)
                )
                .offset(y: -29)
        }
        .backgroundStyle(.black)
        .ignoresSafeArea()
        .preferredColorScheme(.dark)
    }
    
    var canvas: some View {
        Canvas { context, size in
            context.fill(Path(ellipseIn: CGRect(x: size.width - 72, y: size.height - 70, width: 56, height: 56)), with: .color(.black))
        }
    }
}

#Preview {
    ActionButtonView()
}
