//
//  ExercisesSectionView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct ExercisesSectionView: View {
    @EnvironmentObject var contentService: CourseContentService
    @EnvironmentObject var progressManager: ProgressManager
    @State private var selectedModule: String? = nil
    @State private var selectedExerciseType: ExerciseType? = nil
    
    var filteredExercises: [Exercise] {
        var exercises = contentService.exercises
        
        // Filter by type (only quiz and codeCompletion)
        exercises = exercises.filter { $0.type == .quiz || $0.type == .codeCompletion }
        
        // Filter by module if selected
        if let moduleId = selectedModule {
            exercises = exercises.filter { $0.moduleId == moduleId }
        }
        
        // Filter by exercise type if selected
        if let exerciseType = selectedExerciseType {
            exercises = exercises.filter { $0.type == exerciseType }
        }
        
        return exercises
    }
    
    var modules: [CourseModule] {
        contentService.modules
    }
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Practice Exercises")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Test your knowledge with quizzes and code completion exercises")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .modernCard()
                
                    // Filters
                    VStack(alignment: .leading, spacing: 16) {
                        ModernSectionHeader("Filters", icon: "slider.horizontal.3")
                    
                    // Module Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            FilterChip(
                                title: "All Modules",
                                isSelected: selectedModule == nil
                            ) {
                                selectedModule = nil
                            }
                            
                            ForEach(modules) { module in
                                FilterChip(
                                    title: module.title,
                                    isSelected: selectedModule == module.id
                                ) {
                                    selectedModule = selectedModule == module.id ? nil : module.id
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Exercise Type Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            FilterChip(
                                title: "All Types",
                                isSelected: selectedExerciseType == nil
                            ) {
                                selectedExerciseType = nil
                            }
                            
                            FilterChip(
                                title: "Quizzes",
                                isSelected: selectedExerciseType == .quiz
                            ) {
                                selectedExerciseType = selectedExerciseType == .quiz ? nil : .quiz
                            }
                            
                            FilterChip(
                                title: "Code Completion",
                                isSelected: selectedExerciseType == .codeCompletion
                            ) {
                                selectedExerciseType = selectedExerciseType == .codeCompletion ? nil : .codeCompletion
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                    // Exercises List
                    if filteredExercises.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 50))
                                .foregroundColor(.white.opacity(0.5))
                            
                            Text("No Exercises Found")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                            
                            Text("Try adjusting your filters")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.7))
                        }
                        .padding(.top, 100)
                    } else {
                        VStack(alignment: .leading, spacing: 16) {
                            ModernSectionHeader("\(filteredExercises.count) Exercise\(filteredExercises.count == 1 ? "" : "s")")
                            
                            ForEach(filteredExercises) { exercise in
                                NavigationLink(destination: ExerciseView(exercise: exercise)) {
                                    ExerciseCard(exercise: exercise, progressManager: progressManager)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Exercises")
        .navigationBarTitleDisplayMode(.large)
        .preferredColorScheme(.dark)
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundColor(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    isSelected ?
                    AppTheme.accentGradient :
                    LinearGradient(
                        colors: [Color.white.opacity(0.1), Color.white.opacity(0.05)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(
                            isSelected ? AppTheme.accentColor.opacity(0.5) : Color.white.opacity(0.2),
                            lineWidth: 1
                        )
                )
                .glow(color: isSelected ? AppTheme.accentColor : .clear, radius: 4)
        }
    }
}

struct ExerciseCard: View {
    let exercise: Exercise
    let progressManager: ProgressManager
    @EnvironmentObject var contentService: CourseContentService
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(colorForExerciseType(exercise.type).opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Image(systemName: iconForExerciseType(exercise.type))
                    .foregroundColor(colorForExerciseType(exercise.type))
                    .font(.title3)
            }
            .glow(color: colorForExerciseType(exercise.type), radius: 6)
            
            VStack(alignment: .leading, spacing: 12) {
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
                
                HStack(spacing: 8) {
                    // Module badge
                    if let module = contentService.modules.first(where: { $0.id == exercise.moduleId }) {
                        Text(module.title)
                            .font(.caption)
                            .foregroundColor(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(AppTheme.accentColor.opacity(0.3))
                            .cornerRadius(6)
                    }
                    
                    // Level badge for code completion (shows "Mixed" if multiple levels)
                    if exercise.type == .codeCompletion {
                        if let level = exercise.level {
                            LevelBadge(level: level)
                        } else if exercise.codeCompletionExercises != nil {
                            // Multiple exercises with different levels
                            Text("Mixed Levels")
                                .font(.caption)
                                .foregroundColor(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(
                                    LinearGradient(
                                        colors: [Color.purple.opacity(0.6), Color.purple.opacity(0.4)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .cornerRadius(6)
                        }
                    }
                    
                    Text(exerciseTypeLabel(exercise.type))
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.6))
                }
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
        ExercisesSectionView()
            .environmentObject(CourseContentService())
            .environmentObject(ProgressManager())
    }
}

