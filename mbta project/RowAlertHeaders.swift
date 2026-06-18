//
//  RowAlertHeaders.swift
//  mbta project
//
//  Created by Jake Shick on 6/17/26.
//
import SwiftUI

struct RowAlertHeaders: View {
    let line: String // used for getting name of line from SubwayStatus
    @State private var routes: [Alert] = [] // used for storing route information inside state variable
    
    var body: some View {
        ScrollView { // enables screen scrolling for values that require additional room/go past the screen boundries
            VStack(alignment: .leading, spacing: 16) {
                ForEach(Array(routes.enumerated()), id: \.offset) { _, alert in // for each loop
                    
                    VStack(alignment: .leading, spacing: 8) { // gets the headline and sets it
                        if let header = alert.attributes.header { // saying if the alert.attributes.header is not nil, asign it to header
                            
                            Text(header) // displays Text to screen with headline font
                                .font(.headline)
                        }
                        if let description = alert.attributes.description { // same as above buts sets color and font to lighter tone
                            Text(description)
                                .font(.body)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                }
            }
            .navigationTitle("\(line) Line Alerts") 
            .padding()
            
        }
        .navigationTitle("\(line) Line Alerts")
        .onAppear {
            Task { // fetches from
                do {
                    let route = line == "Green" ? "Green-B,Green-C,Green-D,Green-E" : line
                    let fetchedResults = try await fetchAlerts(route: route) // fetches results and preforms below tasks until promise returned
                    routes = fetchedResults
                } catch {
                    print("Error:", error)
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(Color.purple)
    }
}

#Preview {
    ContentView()
}
