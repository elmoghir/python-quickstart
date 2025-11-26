//
//  MoreView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct MoreView: View {
    @EnvironmentObject var referenceService: ReferenceService
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Reference Section
                    VStack(alignment: .leading, spacing: 16) {
                        ModernSectionHeader("Reference", icon: "book.fill")
                        
                        NavigationLink(destination: GlossaryView()) {
                            MoreMenuItem(
                                icon: "book.closed.fill",
                                title: "Glossary",
                                color: AppTheme.accentColor
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        NavigationLink(destination: BadgesView()) {
                            MoreMenuItem(
                                icon: "star.fill",
                                title: "Badges & Streaks",
                                color: AppTheme.warningColor
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    
                    // Personal Section
                    VStack(alignment: .leading, spacing: 16) {
                        ModernSectionHeader("Personal", icon: "person.fill")
                        
                        NavigationLink(destination: FavoritesView()) {
                            MoreMenuItem(
                                icon: "heart.fill",
                                title: "Favorites",
                                color: AppTheme.errorColor
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
        }
        .navigationTitle("More")
        .navigationBarTitleDisplayMode(.large)
        .preferredColorScheme(.dark)
    }
}

struct MoreMenuItem: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.title3)
            }
            .glow(color: color, radius: 6)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.5))
                .font(.caption)
        }
        .modernCard()
    }
}

#Preview {
    NavigationView {
        MoreView()
            .environmentObject(ReferenceService())
    }
}

