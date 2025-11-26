//
//  ModuleDetailView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct ModuleDetailView: View {
    let module: CourseModule
    @EnvironmentObject var contentService: CourseContentService
    @EnvironmentObject var progressManager: ProgressManager
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Module Header
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            ZStack {
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(AppTheme.accentGradient)
                                    .frame(width: 70, height: 70)
                                
                                Image(systemName: module.icon)
                                    .font(.title)
                                    .foregroundColor(.white)
                            }
                            .glow(color: AppTheme.accentColor, radius: 10)
                            
                            Spacer()
                            
                            if let progress = progressManager.progress.moduleProgress[module.id] {
                                VStack(alignment: .trailing, spacing: 4) {
                                    Text("\(Int(progress))%")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundColor(AppTheme.accentColor)
                                    Text("Complete")
                                        .font(.caption)
                                        .foregroundColor(.white.opacity(0.7))
                                }
                            }
                        }
                        
                        Text(module.title)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text(module.description)
                            .font(.body)
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .modernCard()
                
                    // Lessons List
                    VStack(alignment: .leading, spacing: 16) {
                        ModernSectionHeader("Lessons", icon: "book.fill")
                        
                        ForEach(module.lessons) { lesson in
                            NavigationLink(destination: LessonDetailView(lesson: lesson)) {
                                LessonRow(lesson: lesson, progressManager: progressManager)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                
                    // Coding Challenges Section (only coding challenges, not quizzes/completion)
                    let moduleChallenges = contentService.getCodingChallenges(forModule: module.id)
                    if !moduleChallenges.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            ModernSectionHeader("Coding Challenges", icon: "terminal.fill")
                            
                            ForEach(moduleChallenges) { exercise in
                                NavigationLink(destination: ExerciseView(exercise: exercise)) {
                                    ExerciseRow(exercise: exercise, progressManager: progressManager)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle(module.title)
        .navigationBarTitleDisplayMode(.large)
        .preferredColorScheme(.dark)
    }
}

struct LessonRow: View {
    let lesson: Lesson
    let progressManager: ProgressManager
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(AppTheme.accentColor.opacity(0.2))
                    .frame(width: 40, height: 40)
                
                Image(systemName: "doc.text.fill")
                    .foregroundColor(AppTheme.accentColor)
                    .font(.caption)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Text(lesson.title)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    if progressManager.isLessonCompleted(lesson.id) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(AppTheme.successColor)
                            .font(.caption)
                    }
                    
                    if progressManager.isFavorite(lesson.id) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(AppTheme.errorColor)
                            .font(.caption)
                    }
                }
                
                Text("Lesson")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.5))
                .font(.caption)
        }
        .modernCard()
    }
}

struct ExerciseRow: View {
    let exercise: Exercise
    let progressManager: ProgressManager
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(colorForExerciseType(exercise.type).opacity(0.2))
                    .frame(width: 40, height: 40)
                
                Image(systemName: iconForExerciseType(exercise.type))
                    .foregroundColor(colorForExerciseType(exercise.type))
                    .font(.caption)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Text(exercise.title)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    if progressManager.isExerciseCompleted(exercise.id) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(AppTheme.successColor)
                            .font(.caption)
                    }
                }
                
                Text(exerciseTypeLabel(exercise.type))
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.5))
                .font(.caption)
        }
        .modernCard()
    }
    
    private func iconForExerciseType(_ type: ExerciseType) -> String {
        switch type {
        case .quiz: return "questionmark.circle.fill"
        case .codeCompletion: return "pencil.and.outline"
        case .codingChallenge: return "terminal.fill"
        }
    }
    
    private func colorForExerciseType(_ type: ExerciseType) -> Color {
        switch type {
        case .quiz: return AppTheme.accentColor
        case .codeCompletion: return AppTheme.warningColor
        case .codingChallenge: return AppTheme.successColor
        }
    }
    
    private func exerciseTypeLabel(_ type: ExerciseType) -> String {
        switch type {
        case .quiz: return "Quiz"
        case .codeCompletion: return "Code Completion"
        case .codingChallenge: return "Coding Challenge"
        }
    }
}

#Preview {
    NavigationView {
        ModuleDetailView(module: CourseModule(
            id: "basics",
            title: "Python Basics",
            description: "Learn the fundamentals",
            icon: "book.fill",
            lessons: []
        ))
        .environmentObject(CourseContentService())
        .environmentObject(ProgressManager())
    }
}

