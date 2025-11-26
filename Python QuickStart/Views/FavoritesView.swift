//
//  FavoritesView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var contentService: CourseContentService
    @EnvironmentObject var progressManager: ProgressManager
    
    var favoriteLessons: [Lesson] {
        contentService.modules.flatMap { $0.lessons }
            .filter { progressManager.isFavorite($0.id) }
    }
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                if favoriteLessons.isEmpty {
                    VStack(spacing: 20) {
                        ZStack {
                            Circle()
                                .fill(AppTheme.errorColor.opacity(0.2))
                                .frame(width: 100, height: 100)
                            
                            Image(systemName: "heart.slash")
                                .font(.system(size: 50))
                                .foregroundColor(AppTheme.errorColor)
                        }
                        .glow(color: AppTheme.errorColor, radius: 10)
                        
                        Text("No Favorites Yet")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                        
                        Text("Tap the heart icon on any lesson to add it to your favorites")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding(.top, 100)
                } else {
                    VStack(alignment: .leading, spacing: 20) {
                        ModernSectionHeader("\(favoriteLessons.count) Favorite Lesson\(favoriteLessons.count == 1 ? "" : "s")", icon: "heart.fill")
                        
                        ForEach(favoriteLessons) { lesson in
                            NavigationLink(destination: LessonDetailView(lesson: lesson)) {
                                FavoriteLessonRow(lesson: lesson, progressManager: progressManager)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Favorites")
        .navigationBarTitleDisplayMode(.large)
        .preferredColorScheme(.dark)
    }
}

struct FavoriteLessonRow: View {
    let lesson: Lesson
    let progressManager: ProgressManager
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(AppTheme.errorColor.opacity(0.2))
                    .frame(width: 40, height: 40)
                
                Image(systemName: "heart.fill")
                    .foregroundColor(AppTheme.errorColor)
                    .font(.caption)
            }
            .glow(color: AppTheme.errorColor, radius: 6)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(lesson.title)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text("Lesson")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
            }
            
            Spacer()
            
            if progressManager.isLessonCompleted(lesson.id) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(AppTheme.successColor)
                    .font(.caption)
            }
            
            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.5))
                .font(.caption)
        }
        .modernCard()
    }
}

#Preview {
    NavigationView {
        FavoritesView()
            .environmentObject(CourseContentService())
            .environmentObject(ProgressManager())
    }
}

