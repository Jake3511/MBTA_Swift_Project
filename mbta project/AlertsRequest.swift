//
//  AlertsRequest.swift
//  mbta project
//
//  Created by Jake Shick on 6/17/26.
//
import SwiftUI
import Foundation

let apiKey: String = "8137a0c7ff8a48a9ad80e2a603bd2e25" // In actual deployment or development, we never want to include the api key in a public facing way like this, but for the purpose of this exercise, I included it here.

func fetchAlerts(route: String) async throws -> [Alert] { // function we use to fetch alerts from MBTA endpoint
let encodedRoute = route.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? route // had to add this because of the Green, when calling the api, we have to include the Green-B, and because of the hyphian, it causes the url to not represent the exact route
    var url = URLRequest(url: URL(string: "https://api-v3.mbta.com/alerts?filter[route]=\(encodedRoute)")!) // are api url
    
    url.setValue(apiKey, forHTTPHeaderField: "x-api-key") // set the api key
    
    let (data, _) = try await URLSession.shared.data(for: url) // make the actual api call
    
    let decoded = try JSONDecoder().decode(AlertsResponse.self, from: data) // get the response back and decode it into readable JSON format
    
    return decoded.data 
}

#Preview {
    ContentView()
}
