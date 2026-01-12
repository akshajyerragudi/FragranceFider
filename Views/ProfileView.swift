//
//  ProfileView.swift
//  FragranceFinder
//
//  Created on 2026.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var dataManager: DataManager
    @State private var showQuiz = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 32) {
                    if let profile = dataManager.userProfile {
                        // Profile Summary
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Your Scent Profile")
                                .font(.system(size: 28, weight: .bold))
                            
                            VStack(alignment: .leading, spacing: 16) {
                                HStack(spacing: 12) {
                                    Text("Primary:")
                                        .font(.system(size: 17, weight: .medium))
                                        .foregroundColor(.secondary)
                                    Text(profile.primaryCategory.rawValue)
                                        .font(.system(size: 17, weight: .semibold))
                                }
                                
                                if let secondary = profile.secondaryCategory {
                                    HStack(spacing: 12) {
                                        Text("Secondary:")
                                            .font(.system(size: 17, weight: .medium))
                                            .foregroundColor(.secondary)
                                        Text(secondary.rawValue)
                                            .font(.system(size: 17, weight: .semibold))
                                    }
                                }
                                
                                Divider()
                                
                                Text(profile.explanation)
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundColor(.secondary)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding(20)
                            .background(Color.gray.opacity(0.05))
                            .cornerRadius(12)
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        
                        // Settings
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Settings")
                                .font(.system(size: 24, weight: .bold))
                            
                            VStack(spacing: 0) {
                                Toggle(isOn: $dataManager.showDupes) {
                                    Text("Show Budget Alternatives")
                                        .font(.system(size: 17, weight: .regular))
                                }
                                .padding(20)
                                
                                Divider()
                                
                                Button(action: {
                                    showQuiz = true
                                }) {
                                    HStack {
                                        Text("Retake Quiz")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(.primary)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(.secondary)
                                    }
                                    .padding(20)
                                }
                                
                                Divider()
                                
                                Button(action: {
                                    dataManager.clearProfile()
                                }) {
                                    HStack {
                                        Text("Clear Profile")
                                            .font(.system(size: 17, weight: .regular))
                                            .foregroundColor(.red)
                                        Spacer()
                                    }
                                    .padding(20)
                                }
                            }
                            .background(Color.gray.opacity(0.05))
                            .cornerRadius(12)
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    // Disclaimer
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Transparency")
                            .font(.system(size: 20, weight: .semibold))
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("• Designer picks are never sponsored")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(.secondary)
                            Text("• Budget alternatives may use affiliate links")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(.secondary)
                            Text("• Recommendations are based on your quiz responses")
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(.secondary)
                        }
                        .padding(20)
                        .background(Color.gray.opacity(0.05))
                        .cornerRadius(12)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(isPresented: $showQuiz) {
            NavigationStack {
                QuizView()
            }
        }
    }
}
