//
//  SubwayStatus.swift
//  mbta project
//
//  Created by Jake Shick on 6/17/26.
//

import SwiftUI

struct SubwayStatus: View {
    // state variables used for 
    @State private var selectedLine: String?
    @State private var routeInfo: [Alert] = []
    
    
    var body: some View {
        NavigationStack {
            List(["Red", "Blue", "Green", "Orange"], id: \.self) { row in // creates a list of subway lines and iterates through each until end, think ForEach in js
                    NavigationLink { // navigates to the page based off which row we press
                        RowAlertHeaders(line: row) // one thing I would like to fix about this is that when we click any of the lines, it loads the page without having the content displayed for maybe a few milliseconds.  I would implement a loading feature until all the content on the page is rendered
                    } label: {
                        Text("\(row) Line")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                    }
            }
            .scrollContentBackground(.hidden)
            .background(.purple)

        }
    }
}

#Preview {
    ContentView()
}
