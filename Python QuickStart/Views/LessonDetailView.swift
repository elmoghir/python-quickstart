//
//  LessonDetailView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI
import UIKit

struct LessonDetailView: View {
    let lesson: Lesson
    @EnvironmentObject var progressManager: ProgressManager
    @EnvironmentObject var contentService: CourseContentService
    @EnvironmentObject var adManager: AdMobManager
    @State private var isFavorite: Bool = false
    @State private var hasShownAd = false
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Lesson Header
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text(lesson.title)
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Button(action: {
                                progressManager.toggleFavorite(lesson.id)
                                isFavorite = progressManager.isFavorite(lesson.id)
                            }) {
                                ZStack {
                                    Circle()
                                        .fill(isFavorite ? AppTheme.errorColor.opacity(0.3) : Color.white.opacity(0.1))
                                        .frame(width: 44, height: 44)
                                    
                                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                                        .foregroundColor(isFavorite ? AppTheme.errorColor : .white.opacity(0.7))
                                        .font(.title3)
                                }
                                .glow(color: isFavorite ? AppTheme.errorColor : .clear, radius: 8)
                            }
                        }
                        
                        if progressManager.isLessonCompleted(lesson.id) {
                            HStack(spacing: 8) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(AppTheme.successColor)
                                Text("Completed")
                                    .font(.subheadline)
                                    .foregroundColor(AppTheme.successColor)
                            }
                        }
                    }
                    .modernCard()
                
                    // Introduction (legacy content)
                    if !lesson.content.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            Text(lesson.content)
                                .font(.body)
                                .lineSpacing(6)
                                .foregroundColor(.white.opacity(0.9))
                        }
                        .modernCard()
                    }
                    
                    // Sections enrichies
                    if !lesson.sections.isEmpty {
                        ForEach(lesson.sections.sorted(by: { $0.order < $1.order })) { section in
                            LessonSectionView(section: section)
                        }
                    }
                    
                    // Code Examples globaux (legacy)
                    if !lesson.codeExamples.isEmpty && lesson.sections.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            ModernSectionHeader("Code Examples", icon: "curlybraces")
                            
                            ForEach(lesson.codeExamples) { example in
                                CodeExampleCard(example: example)
                            }
                        }
                    }
                
                    // Key Takeaways
                    if !lesson.keyTakeaways.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            ModernSectionHeader("Key Takeaways", icon: "lightbulb.fill")
                            
                            VStack(alignment: .leading, spacing: 12) {
                                ForEach(Array(lesson.keyTakeaways.enumerated()), id: \.offset) { index, takeaway in
                                    HStack(alignment: .top, spacing: 12) {
                                        ZStack {
                                            Circle()
                                                .fill(AppTheme.accentColor.opacity(0.2))
                                                .frame(width: 24, height: 24)
                                            
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundColor(AppTheme.accentColor)
                                                .font(.caption)
                                        }
                                        
                                        Text(takeaway)
                                            .font(.subheadline)
                                            .foregroundColor(.white.opacity(0.9))
                                    }
                                }
                            }
                            .modernCard()
                        }
                    }
                    
                    // Complete Button
                    if !progressManager.isLessonCompleted(lesson.id) {
                        ModernButton(
                            title: "Mark as Completed",
                            icon: "checkmark.circle.fill",
                            action: {
                                progressManager.markLessonCompleted(lesson.id)
                                progressManager.updateStreak()
                                
                                // Update module progress
                                if let module = contentService.modules.first(where: { $0.id == lesson.moduleId }) {
                                    let completedCount = module.lessons.filter { progressManager.isLessonCompleted($0.id) }.count
                                    progressManager.updateModuleProgress(
                                        moduleId: module.id,
                                        totalLessons: module.lessons.count,
                                        completedLessons: completedCount
                                    )
                                }
                            }
                        )
                    }
                }
                .padding()
            }
        }
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .onAppear {
            isFavorite = progressManager.isFavorite(lesson.id)
            
            // Afficher l'annonce interstitielle lors de l'ouverture de la leçon
            if !hasShownAd, let topVC = UIApplication.shared.topViewController() {
                hasShownAd = true
                adManager.showInterstitialAd(from: topVC)
            }
        }
    }
}

// MARK: - Lesson Section View
struct LessonSectionView: View {
    let section: LessonSection
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Section Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(section.title)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        if section.isAdvanced {
                            Text("ADVANCED")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(AppTheme.errorColor.opacity(0.6))
                                .cornerRadius(6)
                                .glow(color: AppTheme.errorColor, radius: 4)
                        }
                    }
                }
                
                Spacer()
            }
            
            // Section Content
            Text(section.content)
                .font(.body)
                .lineSpacing(6)
                .foregroundColor(.white.opacity(0.9))
            
            // Code Examples in Section
            if !section.codeExamples.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Examples")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.top, 8)
                    
                    ForEach(section.codeExamples) { example in
                        CodeExampleCard(example: example)
                    }
                }
            }
        }
        .modernCard()
    }
}

// MARK: - Code Example Card
struct CodeExampleCard: View {
    let example: CodeExample
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let title = example.title {
                Text(title)
                    .font(.headline)
                    .foregroundColor(AppTheme.accentColor)
            }
            
            ModernCodeBlock(code: example.code, explanation: example.explanation)
            
            if let output = example.output {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Output:")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                    
                    Text(output)
                        .font(.system(.caption, design: .monospaced))
                        .foregroundColor(AppTheme.successColor)
                        .padding(8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.black.opacity(0.3))
                        .cornerRadius(6)
                        .overlay(
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(AppTheme.successColor.opacity(0.3), lineWidth: 1)
                        )
                }
            }
        }
    }
}


#Preview {
    NavigationView {
        LessonDetailView(lesson: Lesson(
            id: "test",
            title: "Test Lesson",
            content: "Test content",
            sections: [],
            codeExamples: [],
            keyTakeaways: [],
            moduleId: "basics"
        ))
        .environmentObject(ProgressManager())
        .environmentObject(CourseContentService())
    }
}

