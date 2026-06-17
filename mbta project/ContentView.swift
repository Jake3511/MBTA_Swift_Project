//
//  ContentView.swift
//  mbta project
//
//  Created by Jake Shick on 6/16/26.
//

import SwiftUI


struct ContentView: View {
    var body: some View {
        ZStack {
            Color.purple
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Header();
                SubwayStatus();
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}
