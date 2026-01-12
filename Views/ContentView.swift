//
//  ContentView.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var dataManager: DataManager
    @State private var showQuiz = false
    
    var body: some View {
        NavigationStack {
            if dataManager.userProfile == nil {
                WelcomeView(showQuiz: $showQuiz)
            } else {
                MainTabView()
            }
        }
    }
}
