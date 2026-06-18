//
//  AlertsFormat.swift
//  mbta project
//
//  Created by Jake Shick on 6/17/26.
//

// our structure for the Alerts response.  Since most of our attributes are represented as nested values, we need our data model to match what the API response looks like

struct AlertsResponse: Codable {
    let data: [Alert]
}

struct Alert: Codable {
    let attributes: AlertAttributes
}

struct AlertAttributes: Codable {
    let header: String?
    let description: String?
}

