//
//  Header.swift
//  mbta project
//
//  Created by Jake Shick on 6/16/26.
//
import SwiftUI

struct Header: View {
    var body : some View {
        VStack(spacing: 12) {
            
            Image("MBTA") // Asset I included to match the T symbol for Amtrack.  Tried to represent this as a webp(like we talked about) but swift wouldn't support it
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                
            
            Text("MBTA Subway Alerts") 
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.yellow)
                )
                .padding(.horizontal)
                
        }
        
        .frame(maxWidth: .infinity, alignment: .center)
        .padding()
    }
}

#Preview {
    ContentView()
}
