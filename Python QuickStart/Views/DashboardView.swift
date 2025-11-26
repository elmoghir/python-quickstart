//
//  DashboardView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct DashboardView: View {
    @StateObject private var contentService = CourseContentService()
    @StateObject private var progressManager = ProgressManager()
    @StateObject private var referenceService = ReferenceService()
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background
                PythonPatternBackground()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Header
                        headerSection
                        
                        // Progress Overview
                        progressSection
                        
                        // Quick Stats
                        statsSection
                        
                        // Modules
                        modulesSection
                        
                        // Quick Access
                        quickAccessSection
                    }
                    .padding()
                }
            }
            .navigationTitle("PyQuest")
            .navigationBarTitleDisplayMode(.large)
            .preferredColorScheme(.dark)
        }
        .environmentObject(contentService)
        .environmentObject(progressManager)
        .environmentObject(referenceService)
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome Back!")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Continue your Python learning journey")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                // Python icon
                ZStack {
                    Circle()
                        .fill(AppTheme.accentGradient)
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: "sparkles")
                        .font(.title2)
                        .foregroundColor(.white)
                }
                .glow(color: AppTheme.accentColor, radius: 10)
            }
        }
        .modernCard()
    }
    
    private var progressSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Overall Progress")
                    .font(.headline)
                    .foregroundColor(.white)
                Spacer()
                Text("\(Int(progressManager.progress.overallProgress))%")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(AppTheme.accentColor)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.white.opacity(0.1))
                        .frame(height: 20)
                    
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.accentGradient)
                        .frame(width: geometry.size.width * CGFloat(progressManager.progress.overallProgress / 100), height: 20)
                        .glow(color: AppTheme.accentColor, radius: 8)
                }
            }
            .frame(height: 20)
        }
        .modernCard()
    }
    
    private var statsSection: some View {
        HStack(spacing: 16) {
            ModernStatCard(
                title: "Current Streak",
                value: "\(progressManager.progress.currentStreak)",
                icon: "flame.fill",
                color: AppTheme.warningColor
            )
            
            NavigationLink(destination: BadgesView()) {
                ModernStatCard(
                    title: "Badges",
                    value: "\(progressManager.progress.badges.count)",
                    icon: "star.fill",
                    color: AppTheme.warningColor
                )
            }
            .buttonStyle(PlainButtonStyle())
            
            ModernStatCard(
                title: "Completed",
                value: "\(progressManager.progress.completedLessons.count)",
                icon: "checkmark.circle.fill",
                color: AppTheme.successColor
            )
        }
    }
    
    private var modulesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            ModernSectionHeader("Course Modules", icon: "book.fill")
            
            ForEach(contentService.modules) { module in
                NavigationLink(destination: ModuleDetailView(module: module)) {
                    ModernModuleCard(module: module, progressManager: progressManager)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
    
    private var quickAccessSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            ModernSectionHeader("Quick Access", icon: "bolt.fill")
            
            HStack(spacing: 12) {
                NavigationLink(destination: CheatSheetView()) {
                    QuickAccessButton(
                        title: "Cheat Sheet",
                        icon: "doc.text.fill",
                        color: AppTheme.accentColor
                    ) {}
                }
                .buttonStyle(PlainButtonStyle())
                
                NavigationLink(destination: ExercisesSectionView()) {
                    QuickAccessButton(
                        title: "Exercises",
                        icon: "pencil.and.outline",
                        color: AppTheme.accentColor
                    ) {}
                }
                .buttonStyle(PlainButtonStyle())
                
                NavigationLink(destination: MoreView()) {
                    QuickAccessButton(
                        title: "More",
                        icon: "ellipsis.circle.fill",
                        color: AppTheme.accentColor
                    ) {}
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
}



struct QuickAccessButton: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [color.opacity(0.3), color.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 50, height: 50)
                
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(color)
            }
            .glow(color: color, radius: 6)
            
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .modernCard(padding: 16)
    }
}

#Preview {
    DashboardView()
}








