//
//  MainTabView.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var dataManager: DataManager
    
    var body: some View {
        TabView {
            RecommendationsView()
                .tabItem {
                    Label("Recommendations", systemImage: "sparkles")
                }
            
            RoadmapView()
                .tabItem {
                    Label("Roadmap", systemImage: "map")
                }
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
    }
}
