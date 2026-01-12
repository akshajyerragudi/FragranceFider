//
//  FragranceFinderApp.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

@main
struct FragranceFinderApp: App {
    @StateObject private var dataManager = DataManager.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(dataManager)
        }
    }
}
