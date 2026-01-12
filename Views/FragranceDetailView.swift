//
//  FragranceDetailView.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

struct FragranceDetailView: View {
    let rankedFragrance: RankedFragrance
    @EnvironmentObject var dataManager: DataManager
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 12) {
                    Text(rankedFragrance.fragrance.name)
                        .font(.system(size: 32, weight: .bold))
                    
                    Text(rankedFragrance.fragrance.brand)
                        .font(.system(size: 20, weight: .regular))
                        .foregroundColor(.secondary)
                }
                
                // Safety Score
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Blind-Buy Safety Score")
                            .font(.system(size: 20, weight: .semibold))
                        
                        Spacer()
                        
                        Text("\(rankedFragrance.safetyScore)/100")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(safetyScoreColor)
                    }
                    
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Rectangle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 8)
                                .cornerRadius(4)
                            
                            Rectangle()
                                .fill(safetyScoreColor)
                                .frame(width: geometry.size.width * CGFloat(rankedFragrance.safetyScore) / 100, height: 8)
                                .cornerRadius(4)
                        }
                    }
                    .frame(height: 8)
                }
                .padding(20)
                .background(Color.gray.opacity(0.05))
                .cornerRadius(12)
                
                // Why This Fragrance
                VStack(alignment: .leading, spacing: 12) {
                    Text("Why This Fragrance")
                        .font(.system(size: 20, weight: .semibold))
                    
                    Text(rankedFragrance.reasoning)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(20)
                .background(Color.gray.opacity(0.05))
                .cornerRadius(12)
                
                // Notes
                VStack(alignment: .leading, spacing: 16) {
                    Text("Notes")
                        .font(.system(size: 20, weight: .semibold))
                    
                    if !rankedFragrance.fragrance.topNotes.isEmpty {
                        NoteSection(title: "Top Notes", notes: rankedFragrance.fragrance.topNotes)
                    }
                    
                    if !rankedFragrance.fragrance.middleNotes.isEmpty {
                        NoteSection(title: "Middle Notes", notes: rankedFragrance.fragrance.middleNotes)
                    }
                    
                    if !rankedFragrance.fragrance.baseNotes.isEmpty {
                        NoteSection(title: "Base Notes", notes: rankedFragrance.fragrance.baseNotes)
                    }
                }
                .padding(20)
                .background(Color.gray.opacity(0.05))
                .cornerRadius(12)
                
                // Details
                VStack(alignment: .leading, spacing: 16) {
                    Text("Details")
                        .font(.system(size: 20, weight: .semibold))
                    
                    DetailRow(label: "Projection", value: rankedFragrance.fragrance.projection.rawValue)
                    DetailRow(label: "Occasion", value: rankedFragrance.fragrance.occasion.rawValue)
                    DetailRow(label: "Seasons", value: rankedFragrance.fragrance.seasons.map { $0.rawValue }.joined(separator: ", "))
                    DetailRow(label: "Categories", value: rankedFragrance.fragrance.categories.map { $0.rawValue }.joined(separator: ", "))
                }
                .padding(20)
                .background(Color.gray.opacity(0.05))
                .cornerRadius(12)
                
                // Dupe Alternative
                if dataManager.showDupes, let dupe = rankedFragrance.fragrance.dupe {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Budget Alternative")
                                .font(.system(size: 20, weight: .semibold))
                            
                            Spacer()
                            
                            Text(dupe.similarity.rawValue)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(8)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text(dupe.name)
                                .font(.system(size: 22, weight: .bold))
                            
                            Text(dupe.brand)
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(.secondary)
                            
                            Text(dupe.priceRange)
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(.primary)
                        }
                        
                        if let link = dupe.affiliateLink, let url = URL(string: link) {
                            Link(destination: url) {
                                HStack {
                                    Text("View Option")
                                        .font(.system(size: 17, weight: .semibold))
                                    Spacer()
                                    Image(systemName: "arrow.up.right.square")
                                }
                                .foregroundColor(.white)
                                .padding(16)
                                .background(Color.primary)
                                .cornerRadius(12)
                            }
                        }
                    }
                    .padding(20)
                    .background(Color.gray.opacity(0.05))
                    .cornerRadius(12)
                }
                
                // Description
                if !rankedFragrance.fragrance.description.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Description")
                            .font(.system(size: 20, weight: .semibold))
                        
                        Text(rankedFragrance.fragrance.description)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(20)
                    .background(Color.gray.opacity(0.05))
                    .cornerRadius(12)
                }
            }
            .padding(20)
            .padding(.bottom, 40)
        }
        .navigationBarTitleDisplayMode(.inline)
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

struct NoteSection: View {
    let title: String
    let notes: [String]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.secondary)
            
            Text(notes.joined(separator: ", "))
                .font(.system(size: 17, weight: .regular))
        }
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack(alignment: .top) {
            Text(label)
                .font(.system(size: 17, weight: .medium))
                .foregroundColor(.secondary)
                .frame(width: 100, alignment: .leading)
            
            Text(value)
                .font(.system(size: 17, weight: .regular))
                .multilineTextAlignment(.trailing)
            
            Spacer()
        }
    }
}
