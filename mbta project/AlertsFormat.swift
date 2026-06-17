//
//  AlertsFormat.swift
//  mbta project
//
//  Created by Jake Shick on 6/17/26.
//

struct AlertsResponse { // struct that defines the return type of api response
    let results: [Alerts]
}

struct Alerts { // struct that defines the types of attriubutes returned to the user
    let line: String
    let date: String
    let header: String
}
