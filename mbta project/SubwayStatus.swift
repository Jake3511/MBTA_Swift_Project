//
//  SubwayStatus.swift
//  mbta project
//
//  Created by Jake Shick on 6/17/26.
//

import SwiftUI

struct SubwayStatus: View {
    var body: some View {
        List(["RL", "BL", "GL", "OL"], id: \.self) { row in // creates a list of subway lines and iterates through each until end, think ForEach in js
            HStack { // layouts elements in horizontal pattern from left to right
                Button(action: {
                    print("\(row) Line")
                }) {
                    Text("\(row) Line")
                }
                .buttonStyle(.plain)
            }
        }
        .scrollContentBackground(.hidden)
        .background(.purple)
    }
}

#Preview {
    ContentView()
}
