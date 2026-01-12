//
//  WelcomeView.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

struct WelcomeView: View {
    @Binding var showQuiz: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            VStack(spacing: 24) {
                Image(systemName: "sparkles")
                    .font(.system(size: 64))
                    .foregroundColor(.primary)
                    .symbolEffect(.bounce, value: showQuiz)
                
                VStack(spacing: 12) {
                    Text("Find Your Signature Scent")
                        .font(.system(size: 32, weight: .bold, design: .default))
                        .multilineTextAlignment(.center)
                    
                    Text("Discover fragrances tailored to your preferences through a quick quiz")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
            }
            
            Spacer()
            
            Button(action: {
                showQuiz = true
            }) {
                Text("Start Quiz")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(Color.primary)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 48)
        }
        .navigationDestination(isPresented: $showQuiz) {
            QuizView()
        }
    }
}
