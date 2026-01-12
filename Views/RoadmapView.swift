//
//  RoadmapView.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

struct RoadmapView: View {
    @EnvironmentObject var dataManager: DataManager
    
    var roadmapFragrances: [RankedFragrance] {
        Array(dataManager.rankedFragrances.prefix(5))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                if roadmapFragrances.isEmpty {
                    EmptyRoadmapView()
                } else {
                    VStack(spacing: 24) {
                        // Header
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Your Collection Roadmap")
                                .font(.system(size: 28, weight: .bold))
                            
                            Text("A curated path to building your perfect fragrance collection")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        
                        // Roadmap Items
                        VStack(spacing: 16) {
                            ForEach(Array(roadmapFragrances.enumerated()), id: \.element.id) { index, ranked in
                                NavigationLink(destination: FragranceDetailView(rankedFragrance: ranked)) {
                                    RoadmapItemView(
                                        rankedFragrance: ranked,
                                        position: index + 1,
                                        isFirst: index == 0
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
            .navigationTitle("Roadmap")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct EmptyRoadmapView: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "map")
                .font(.system(size: 64))
                .foregroundColor(.secondary)
            
            VStack(spacing: 12) {
                Text("No Roadmap Yet")
                    .font(.system(size: 24, weight: .bold))
                
                Text("Complete the quiz to see your personalized collection roadmap")
                    .font(.system(size: 17, weight: .regular))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct RoadmapItemView: View {
    let rankedFragrance: RankedFragrance
    let position: Int
    let isFirst: Bool
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            // Position Badge
            VStack(spacing: 0) {
                ZStack {
                    Circle()
                        .fill(isFirst ? Color.primary : Color.gray.opacity(0.2))
                        .frame(width: 40, height: 40)
                    
                    Text("\(position)")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(isFirst ? .white : .primary)
                }
                
                if position < 5 {
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 2, height: 60)
                        .padding(.top, 8)
                }
            }
            
            // Content
            VStack(alignment: .leading, spacing: 12) {
                // Label
                if isFirst {
                    Text("Get This First")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.primary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color.primary.opacity(0.1))
                        .cornerRadius(8)
                } else if position == 2 {
                    Text("Next Upgrade")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                }
                
                // Fragrance Info
                VStack(alignment: .leading, spacing: 6) {
                    Text(rankedFragrance.fragrance.name)
                        .font(.system(size: 20, weight: .bold))
                    
                    Text(rankedFragrance.fragrance.brand)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.secondary)
                    
                    // Quick notes preview
                    if !rankedFragrance.fragrance.topNotes.isEmpty {
                        Text(rankedFragrance.fragrance.topNotes.prefix(3).joined(separator: ", "))
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                }
                
                // Safety Score
                HStack(spacing: 8) {
                    Text("Safety Score:")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                    
                    Text("\(rankedFragrance.safetyScore)")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(safetyScoreColor)
                    
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Rectangle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 4)
                                .cornerRadius(2)
                            
                            Rectangle()
                                .fill(safetyScoreColor)
                                .frame(width: geometry.size.width * CGFloat(rankedFragrance.safetyScore) / 100, height: 4)
                                .cornerRadius(2)
                        }
                    }
                    .frame(height: 4)
                    .frame(maxWidth: 80)
                }
            }
            
            Spacer()
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
    
    private var safetyScoreColor: Color {
        if rankedFragrance.safetyScore >= 80 {
            return .green
        } else if rankedFragrance.safetyScore >= 60 {
            return .orange
        } else {
            return .red
        }
    }
}
