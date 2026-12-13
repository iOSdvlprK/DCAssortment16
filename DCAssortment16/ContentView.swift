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
            Image(systemName: "timelapse")
                .imageScale(.large)
                .foregroundStyle(Color.accentColor)
                .font(.largeTitle)
            Text("Switching Apps")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Tap and hold any part of the screen for 1 second to show the menu for switching between apps.")
                .multilineTextAlignment(.center)
            Button("Got it") {
                
            }
            .padding(.all)
            .frame(width: 300.0)
            .border(Color.accent, width: 1)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
