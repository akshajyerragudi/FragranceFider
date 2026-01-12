//
//  Fragrance.swift
//  FragranceFinder
//
//  Created on 2026.
//

import Foundation

struct Fragrance: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let brand: String
    let topNotes: [String]
    let middleNotes: [String]
    let baseNotes: [String]
    let categories: [ScentCategory]
    let projection: Projection
    let occasion: Occasion
    let seasons: [Season]
    let crowdAppeal: Int // 0-100
    let description: String
    let dupe: Dupe?
    
    enum CodingKeys: String, CodingKey {
        case id, name, brand, description, dupe
        case topNotes = "top_notes"
        case middleNotes = "middle_notes"
        case baseNotes = "base_notes"
        case projection, occasion, seasons
        case crowdAppeal = "crowd_appeal"
        case categories
    }
}

struct Dupe: Codable, Hashable {
    let name: String
    let brand: String
    let priceRange: String
    let similarity: Similarity
    let affiliateLink: String?
    
    enum CodingKeys: String, CodingKey {
        case name, brand, similarity
        case priceRange = "price_range"
        case affiliateLink = "affiliate_link"
    }
}

enum ScentCategory: String, Codable, CaseIterable {
    case fresh = "Fresh"
    case sweet = "Sweet"
    case woody = "Woody"
    case spicy = "Spicy"
    case floral = "Floral"
    case oriental = "Oriental"
}

enum Projection: String, Codable {
    case light = "Light"
    case moderate = "Moderate"
    case strong = "Strong"
}

enum Occasion: String, Codable, CaseIterable {
    case daily = "Daily"
    case special = "Special Occasion"
    case both = "Both"
}

enum Season: String, Codable, CaseIterable {
    case spring = "Spring"
    case summer = "Summer"
    case fall = "Fall"
    case winter = "Winter"
    case all = "All Seasons"
}

enum Similarity: String, Codable {
    case veryClose = "Very Close"
    case close = "Close"
    case similar = "Similar"
}
