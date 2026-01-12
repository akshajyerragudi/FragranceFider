//
//  RankedFragrance.swift
//  FragranceFinder
//
//  Created on 2026.
//

import Foundation

struct RankedFragrance: Identifiable, Hashable {
    let id: String
    let fragrance: Fragrance
    let matchScore: Int // 0-100
    let reasoning: String
    let safetyScore: Int // 0-100
    
    init(fragrance: Fragrance, matchScore: Int, reasoning: String, safetyScore: Int) {
        self.id = fragrance.id
        self.fragrance = fragrance
        self.matchScore = matchScore
        self.reasoning = reasoning
        self.safetyScore = safetyScore
    }
}
