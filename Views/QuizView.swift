//
//  QuizView.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

struct QuizView: View {
    @EnvironmentObject var dataManager: DataManager
    @Environment(\.dismiss) var dismiss
    
    @State private var currentQuestion = 0
    @State private var answers = QuizAnswer()
    @State private var selectedCategories: Set<ScentCategory> = []
    @State private var selectedSeasons: Set<Season> = []
    
    private let questions: [QuizQuestion] = [
        QuizQuestion(
            id: 0,
            title: "What scent families appeal to you?",
            subtitle: "Select one or more",
            type: .multipleChoiceCategories(ScentCategory.allCases)
        ),
        QuizQuestion(
            id: 1,
            title: "How strong do you like your fragrance?",
            subtitle: "Choose your preferred projection",
            type: .singleChoiceProjections(Projection.allCases)
        ),
        QuizQuestion(
            id: 2,
            title: "When will you wear this?",
            subtitle: "Daily wear or special occasions?",
            type: .singleChoiceOccasions(Occasion.allCases)
        ),
        QuizQuestion(
            id: 3,
            title: "Which seasons?",
            subtitle: "Select all that apply",
            type: .multipleChoiceSeasons(Season.allCases)
        )
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // Progress bar
            ProgressView(value: Double(currentQuestion), total: Double(questions.count - 1))
                .progressViewStyle(LinearProgressViewStyle(tint: .primary))
                .padding(.horizontal, 32)
                .padding(.top, 20)
            
            // Question
            VStack(spacing: 24) {
                Spacer()
                
                VStack(spacing: 12) {
                    Text(questions[currentQuestion].title)
                        .font(.system(size: 28, weight: .bold))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                    
                    Text(questions[currentQuestion].subtitle)
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                
                // Options
                VStack(spacing: 12) {
                    switch questions[currentQuestion].type {
                    case .multipleChoiceCategories(let categories):
                        ForEach(categories, id: \.self) { category in
                            OptionButton(
                                title: category.rawValue,
                                isSelected: selectedCategories.contains(category)
                            ) {
                                if selectedCategories.contains(category) {
                                    selectedCategories.remove(category)
                                } else {
                                    selectedCategories.insert(category)
                                }
                            }
                        }
                        
                    case .singleChoiceProjections(let projections):
                        ForEach(projections, id: \.self) { projection in
                            OptionButton(
                                title: projection.rawValue,
                                isSelected: answers.projection == projection
                            ) {
                                answers.projection = projection
                            }
                        }
                        
                    case .singleChoiceOccasions(let occasions):
                        ForEach(occasions, id: \.self) { occasion in
                            OptionButton(
                                title: occasion.rawValue,
                                isSelected: answers.occasion == occasion
                            ) {
                                answers.occasion = occasion
                            }
                        }
                        
                    case .multipleChoiceSeasons(let seasons):
                        ForEach(seasons, id: \.self) { season in
                            OptionButton(
                                title: season.rawValue,
                                isSelected: selectedSeasons.contains(season)
                            ) {
                                if selectedSeasons.contains(season) {
                                    selectedSeasons.remove(season)
                                } else {
                                    selectedSeasons.insert(season)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 32)
                .padding(.top, 32)
                
                Spacer()
                
                // Navigation buttons
                HStack(spacing: 16) {
                    if currentQuestion > 0 {
                        Button(action: {
                            withAnimation {
                                currentQuestion -= 1
                            }
                        }) {
                            Text("Back")
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(.primary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(12)
                        }
                    }
                    
                    Button(action: {
                        handleNext()
                    }) {
                        Text(currentQuestion < questions.count - 1 ? "Next" : "Complete")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(canProceed ? Color.primary : Color.gray)
                            .cornerRadius(12)
                    }
                    .disabled(!canProceed)
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 32)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Skip") {
                    dismiss()
                }
            }
        }
        .onChange(of: currentQuestion) { _, _ in
            updateAnswers()
        }
    }
    
    private var canProceed: Bool {
        switch questions[currentQuestion].type {
        case .multipleChoiceCategories:
            return !selectedCategories.isEmpty
        case .singleChoiceProjections:
            return answers.projection != nil
        case .singleChoiceOccasions:
            return answers.occasion != nil
        case .multipleChoiceSeasons:
            return !selectedSeasons.isEmpty
        }
    }
    
    private func updateAnswers() {
        answers.preferredCategories = Array(selectedCategories)
        answers.seasons = Array(selectedSeasons)
    }
    
    private func handleNext() {
        updateAnswers()
        
        if currentQuestion < questions.count - 1 {
            withAnimation {
                currentQuestion += 1
            }
        } else {
            completeQuiz()
        }
    }
    
    private func completeQuiz() {
        updateAnswers()
        
        // Generate profile
        let profile = generateProfile(from: answers)
        dataManager.saveProfile(profile)
        
        dismiss()
    }
    
    private func generateProfile(from answers: QuizAnswer) -> ScentProfile {
        let categories = answers.preferredCategories
        let primary = categories.first ?? .fresh
        let secondary = categories.count > 1 ? categories[1] : nil
        
        let explanation: String
        if let secondary = secondary {
            explanation = "Your preferences lean towards \(primary.rawValue) and \(secondary.rawValue) scents. These fragrances offer a balance that matches your style and occasion preferences."
        } else {
            explanation = "Your preferences center around \(primary.rawValue) fragrances. We've selected scents that align with your projection and occasion needs."
        }
        
        return ScentProfile(
            primaryCategory: primary,
            secondaryCategory: secondary,
            explanation: explanation,
            quizAnswers: answers
        )
    }
}

struct QuizQuestion {
    let id: Int
    let title: String
    let subtitle: String
    let type: QuestionType
    
    enum QuestionType {
        case multipleChoiceCategories([ScentCategory])
        case singleChoiceProjections([Projection])
        case singleChoiceOccasions([Occasion])
        case multipleChoiceSeasons([Season])
    }
}

struct OptionButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.primary)
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.primary)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(isSelected ? Color.primary.opacity(0.1) : Color.gray.opacity(0.05))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.primary : Color.clear, lineWidth: 1.5)
            )
        }
    }
}

extension Projection: CaseIterable {
    public static var allCases: [Projection] {
        [.light, .moderate, .strong]
    }
}
