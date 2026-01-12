//
//  DataManager.swift
//  FragranceFinder
//
//  Created on 2026.
//

import Foundation

class DataManager: ObservableObject {
    static let shared = DataManager()
    
    @Published var fragrances: [Fragrance] = []
    @Published var userProfile: ScentProfile?
    @Published var rankedFragrances: [RankedFragrance] = []
    @Published var showDupes: Bool = true
    
    private let fragrancesFileName = "fragrances.json"
    private let profileFileName = "user_profile.json"
    
    init() {
        loadFragrances()
        loadProfile()
    }
    
    // MARK: - Fragrance Data
    
    func loadFragrances() {
        if let url = Bundle.main.url(forResource: "fragrances", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                fragrances = try decoder.decode([Fragrance].self, from: data)
            } catch {
                print("Error loading fragrances: \(error)")
                // Load default sample data if file doesn't exist
                fragrances = createSampleFragrances()
            }
        } else {
            // Load default sample data
            fragrances = createSampleFragrances()
        }
    }
    
    // MARK: - Profile Management
    
    func saveProfile(_ profile: ScentProfile) {
        userProfile = profile
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(profile) {
            UserDefaults.standard.set(encoded, forKey: profileFileName)
        }
        generateRankings()
    }
    
    func loadProfile() {
        if let data = UserDefaults.standard.data(forKey: profileFileName),
           let profile = try? JSONDecoder().decode(ScentProfile.self, from: data) {
            userProfile = profile
            generateRankings()
        }
    }
    
    func clearProfile() {
        userProfile = nil
        rankedFragrances = []
        UserDefaults.standard.removeObject(forKey: profileFileName)
    }
    
    // MARK: - Ranking
    
    func generateRankings() {
        guard let profile = userProfile else {
            rankedFragrances = []
            return
        }
        
        var ranked: [RankedFragrance] = []
        
        for fragrance in fragrances {
            let matchScore = calculateMatchScore(fragrance: fragrance, profile: profile)
            let reasoning = generateReasoning(fragrance: fragrance, profile: profile)
            let safetyScore = calculateSafetyScore(fragrance: fragrance, profile: profile)
            
            ranked.append(RankedFragrance(
                fragrance: fragrance,
                matchScore: matchScore,
                reasoning: reasoning,
                safetyScore: safetyScore
            ))
        }
        
        // Sort by match score descending, then by safety score
        ranked.sort { first, second in
            if first.matchScore != second.matchScore {
                return first.matchScore > second.matchScore
            }
            return first.safetyScore > second.safetyScore
        }
        
        rankedFragrances = ranked
    }
    
    private func calculateMatchScore(fragrance: Fragrance, profile: ScentProfile) -> Int {
        var score = 0
        
        // Category matching (60 points max)
        let categoryMatch = profile.categories.filter { fragrance.categories.contains($0) }.count
        score += min(60, categoryMatch * 30)
        
        // Projection matching (15 points)
        if fragrance.projection == profile.quizAnswers.projection {
            score += 15
        }
        
        // Occasion matching (15 points)
        if fragrance.occasion == profile.quizAnswers.occasion || fragrance.occasion == .both {
            score += 15
        }
        
        // Season matching (10 points)
        let seasonMatch = profile.quizAnswers.seasons.filter { fragrance.seasons.contains($0) || fragrance.seasons.contains(.all) }.count
        if seasonMatch > 0 {
            score += 10
        }
        
        return min(100, score)
    }
    
    private func calculateSafetyScore(fragrance: Fragrance, profile: ScentProfile) -> Int {
        var score = 0
        
        // Base score from crowd appeal (50 points)
        score += fragrance.crowdAppeal / 2
        
        // Boost from match score (50 points)
        let matchScore = calculateMatchScore(fragrance: fragrance, profile: profile)
        score += matchScore / 2
        
        return min(100, score)
    }
    
    private func generateReasoning(fragrance: Fragrance, profile: ScentProfile) -> String {
        var reasons: [String] = []
        
        // Category match
        let matchingCategories = profile.categories.filter { fragrance.categories.contains($0) }
        if !matchingCategories.isEmpty {
            reasons.append("Features your preferred \(matchingCategories.map { $0.rawValue }.joined(separator: " and ")) notes")
        }
        
        // Projection
        if fragrance.projection == profile.quizAnswers.projection {
            reasons.append("Matches your \(fragrance.projection.rawValue.lowercased()) projection preference")
        }
        
        // Occasion
        if fragrance.occasion == profile.quizAnswers.occasion {
            reasons.append("Perfect for \(fragrance.occasion.rawValue.lowercased()) wear")
        }
        
        return reasons.isEmpty ? "A well-rounded option that could work for you" : reasons.joined(separator: ". ")
    }
    
    // MARK: - Sample Data
    
    private func createSampleFragrances() -> [Fragrance] {
        // This will be replaced by JSON file, but serves as fallback
        return []
    }
}
