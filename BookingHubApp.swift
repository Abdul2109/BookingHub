//
//  BookingHubApp.swift
//  BookingHub
//
//  Created by Student on 19/12/25.
//

import SwiftUI
import FirebaseCore


@main
struct BookingHubApp: App {
    
    init(){
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
