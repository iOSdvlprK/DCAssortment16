//
//  CardReflectionView.swift
//  DCAssortment16
//
//  Created by joe on 12/29/26.
//

import SwiftUI

struct CardReflectionView: View {
    var body: some View {
        ZStack {
            Color(.background).ignoresSafeArea()
            
            Image(.background1)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 600)
                .overlay(
                    ZStack {
                        Image(.logo1)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 180)
                        Image(.logo2)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 400)
                        Image(.logo3)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 392, height: 600)
                            .blendMode(.overlay)
                    }
                )
                .clipShape(RoundedRectangle(cornerRadius: 50))
                .scaleEffect(0.9)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    CardReflectionView()
}
