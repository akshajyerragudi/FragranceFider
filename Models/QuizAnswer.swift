//
//  QuizAnswer.swift
//  FragranceFinder
//
//  Created on 2026.
//

import Foundation

struct QuizAnswer: Codable {
    var preferredCategories: [ScentCategory] = []
    var projection: Projection?
    var occasion: Occasion?
    var seasons: [Season] = []
}

struct ScentProfile: Codable {
    let primaryCategory: ScentCategory
    let secondaryCategory: ScentCategory?
    let explanation: String
    let quizAnswers: QuizAnswer
    
    var categories: [ScentCategory] {
        if let secondary = secondaryCategory {
            return [primaryCategory, secondary]
        }
        return [primaryCategory]
    }
}
