//
//  BadgesView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct BadgesView: View {
    @EnvironmentObject var progressManager: ProgressManager
    
    let allBadges: [BadgeInfo] = [
        BadgeInfo(
            id: "module_basics",
            name: "Basics Master",
            description: "Complete the Python Basics module",
            icon: "book.fill",
            color: .blue
        ),
        BadgeInfo(
            id: "streak_7",
            name: "Week Warrior",
            description: "Maintain a 7-day learning streak",
            icon: "flame.fill",
            color: .orange
        ),
        BadgeInfo(
            id: "streak_30",
            name: "Monthly Champion",
            description: "Maintain a 30-day learning streak",
            icon: "star.fill",
            color: .yellow
        )
    ]
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Streak Display
                    VStack(spacing: 16) {
                        HStack {
                            ZStack {
                                Circle()
                                    .fill(AppTheme.warningColor.opacity(0.3))
                                    .frame(width: 70, height: 70)
                                
                                Image(systemName: "flame.fill")
                                    .font(.largeTitle)
                                    .foregroundColor(AppTheme.warningColor)
                            }
                            .glow(color: AppTheme.warningColor, radius: 10)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Current Streak")
                                    .font(.headline)
                                    .foregroundColor(.white.opacity(0.7))
                                Text("\(progressManager.progress.currentStreak) day\(progressManager.progress.currentStreak == 1 ? "" : "s")")
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(AppTheme.warningColor)
                            }
                            
                            Spacer()
                        }
                    }
                    .modernCard()
                
                    // Badges Grid
                    VStack(alignment: .leading, spacing: 16) {
                        ModernSectionHeader("Your Badges", icon: "star.fill")
                        
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            ForEach(allBadges) { badge in
                                BadgeCard(
                                    badge: badge,
                                    isUnlocked: progressManager.hasBadge(badge.id)
                                )
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Badges & Streaks")
        .navigationBarTitleDisplayMode(.large)
        .preferredColorScheme(.dark)
    }
}

struct BadgeInfo: Identifiable {
    let id: String
    let name: String
    let description: String
    let icon: String
    let color: Color
}

struct BadgeCard: View {
    let badge: BadgeInfo
    let isUnlocked: Bool
    
    var body: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(
                        isUnlocked ?
                        LinearGradient(
                            colors: [badge.color.opacity(0.3), badge.color.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ) :
                        LinearGradient(
                            colors: [Color.white.opacity(0.05), Color.white.opacity(0.02)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 80, height: 80)
                
                Image(systemName: badge.icon)
                    .font(.system(size: 40))
                    .foregroundColor(isUnlocked ? badge.color : Color.white.opacity(0.3))
                
                if !isUnlocked {
                    Image(systemName: "lock.fill")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.5))
                        .offset(x: 30, y: 30)
                }
            }
            .glow(color: isUnlocked ? badge.color : .clear, radius: isUnlocked ? 8 : 0)
            
            VStack(spacing: 6) {
                Text(badge.name)
                    .font(.headline)
                    .foregroundColor(isUnlocked ? .white : .white.opacity(0.5))
                    .multilineTextAlignment(.center)
                
                Text(badge.description)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .modernCard()
        .opacity(isUnlocked ? 1.0 : 0.6)
    }
}

#Preview {
    NavigationView {
        BadgesView()
            .environmentObject(ProgressManager())
    }
}

