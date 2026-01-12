//
//  RecommendationsView.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

struct RecommendationsView: View {
    @EnvironmentObject var dataManager: DataManager
    
    var body: some View {
        NavigationStack {
            ScrollView {
                if dataManager.rankedFragrances.isEmpty {
                    EmptyRecommendationsView()
                } else {
                    LazyVStack(spacing: 20) {
                        ForEach(dataManager.rankedFragrances, id: \.id) { ranked in
                            NavigationLink(destination: FragranceDetailView(rankedFragrance: ranked)) {
                                FragranceCardView(rankedFragrance: ranked)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 20)
                }
            }
            .navigationTitle("Recommendations")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct EmptyRecommendationsView: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "sparkles")
                .font(.system(size: 64))
                .foregroundColor(.secondary)
            
            VStack(spacing: 12) {
                Text("No Recommendations Yet")
                    .font(.system(size: 24, weight: .bold))
                
                Text("Complete the quiz to discover fragrances tailored to your preferences")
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

struct FragranceCardView: View {
    let rankedFragrance: RankedFragrance
    @EnvironmentObject var dataManager: DataManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(rankedFragrance.fragrance.name)
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.primary)
                        
                        Text(rankedFragrance.fragrance.brand)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    // Safety Score Badge
                    SafetyScoreBadge(score: rankedFragrance.safetyScore)
                }
            }
            
            // Notes Preview
            if !rankedFragrance.fragrance.topNotes.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Notes")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.secondary)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        if !rankedFragrance.fragrance.topNotes.isEmpty {
                            Text("Top: \(rankedFragrance.fragrance.topNotes.prefix(3).joined(separator: ", "))")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(.secondary)
                        }
                        if !rankedFragrance.fragrance.middleNotes.isEmpty {
                            Text("Middle: \(rankedFragrance.fragrance.middleNotes.prefix(3).joined(separator: ", "))")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(.secondary)
                        }
                        if !rankedFragrance.fragrance.baseNotes.isEmpty {
                            Text("Base: \(rankedFragrance.fragrance.baseNotes.prefix(3).joined(separator: ", "))")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            
            // Reasoning
            Text(rankedFragrance.reasoning)
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.secondary)
                .lineLimit(2)
            
            // Dupe Alternative (if enabled)
            if dataManager.showDupes, let dupe = rankedFragrance.fragrance.dupe {
                Divider()
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 4) {
                        Text("Budget Alternative")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.secondary)
                        Text("•")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.secondary)
                        Text(dupe.similarity.rawValue)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(dupe.name)
                            .font(.system(size: 17, weight: .semibold))
                        Text("\(dupe.brand) • \(dupe.priceRange)")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundColor(.secondary)
                    }
                }
                .padding(12)
                .background(Color.gray.opacity(0.05))
                .cornerRadius(8)
            }
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

struct SafetyScoreBadge: View {
    let score: Int
    
    var body: some View {
        VStack(spacing: 4) {
            Text("\(score)")
                .font(.system(size: 20, weight: .bold))
            
            Text("Safety")
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.secondary)
        }
        .frame(width: 60, height: 60)
        .background(scoreColor.opacity(0.1))
        .foregroundColor(scoreColor)
        .cornerRadius(12)
    }
    
    private var scoreColor: Color {
        if score >= 80 {
            return .green
        } else if score >= 60 {
            return .orange
        } else {
            return .red
        }
    }
}
