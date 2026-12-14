//
//  ContentView.swift
//  DCAssortment16
//
//  Created by joe on 12/11/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .center, spacing: 20.0) {
            Image(systemName: "timelapse", variableValue: 0.2)
                .imageScale(.large)
                .foregroundStyle(Color.accentColor)
                .font(.system(size: 50))
                .fontWeight(.thin)
            Text("Switching Apps")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Tap and hold any part of the screen for 1 second to show the menu for switching between apps.")
                .multilineTextAlignment(.center)
            Button {
                
            } label: {
                Text("Got it")
                    .padding(.all)
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke()
                    )
            }
            .tint(.primary)
        }
        .padding(30)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke())
        .padding(10)
    }
}

#Preview {
    ContentView()
        .background(Image(.wallpaper2))
}
