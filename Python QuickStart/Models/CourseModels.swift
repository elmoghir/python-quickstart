//
//  CourseModels.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation

// MARK: - Course Structure
struct CourseModule: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let icon: String
    let lessons: [Lesson]
    var isCompleted: Bool = false
}

struct Lesson: Identifiable, Codable {
    let id: String
    let title: String
    let content: String  // Legacy: introduction générale
    let sections: [LessonSection]  // Nouvelles sections enrichies
    let codeExamples: [CodeExample]  // Legacy: exemples globaux
    let keyTakeaways: [String]
    let moduleId: String
    var isCompleted: Bool = false
    var isFavorite: Bool = false
}

struct LessonSection: Identifiable, Codable {
    let id: String
    let title: String
    let content: String
    let codeExamples: [CodeExample]
    let isAdvanced: Bool  // Marque les concepts avancés
    let order: Int  // Ordre d'affichage
}

struct CodeExample: Identifiable, Codable {
    let id: String
    let code: String
    let explanation: String?
    let title: String?  // Titre optionnel pour l'exemple
    let output: String?  // Sortie attendue du code
}

// MARK: - Exercise Types
enum ExerciseType: String, Codable {
    case quiz
    case codeCompletion
    case codingChallenge
}

// MARK: - Exercise Level
enum ExerciseLevel: String, Codable {
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case advanced = "Advanced"
    
    var color: String {
        switch self {
        case .beginner: return "green"
        case .intermediate: return "orange"
        case .advanced: return "red"
        }
    }
}

// MARK: - Quiz Question
struct QuizQuestion: Identifiable, Codable {
    let id: String
    let question: String
    let options: [String]
    let correctAnswerIndex: Int
    let explanation: String
}

// MARK: - Code Completion Exercise
struct CodeCompletionExercise: Identifiable, Codable {
    let id: String
    let title: String
    let level: ExerciseLevel
    let codeTemplate: String
    let missingParts: [CodePart]
    let correctAnswers: [String]
    let explanation: String?
    let hint: String?
}

struct Exercise: Identifiable, Codable {
    let id: String
    let type: ExerciseType
    let title: String
    let moduleId: String
    let lessonId: String?
    var level: ExerciseLevel?  // Level for code completion exercises
    
    // Quiz specific - now supports multiple questions
    var quizQuestions: [QuizQuestion]?  // All 100 questions
    // Legacy support for single question (for backward compatibility)
    var quizQuestion: String?
    var quizOptions: [String]?
    var correctAnswerIndex: Int?
    var explanation: String?
    
    // Code completion specific - now supports multiple exercises
    var codeCompletionExercises: [CodeCompletionExercise]?  // All 100 exercises
    // Legacy support for single exercise
    var codeTemplate: String?
    var missingParts: [CodePart]?
    var correctAnswers: [String]?
    
    // Coding challenge specific
    var challengeDescription: String?
    var testCases: [TestCase]?
    var starterCode: String?
}

struct CodePart: Identifiable, Codable {
    let id: String
    let placeholder: String
    let correctAnswer: String
    let hint: String?
}

struct TestCase: Identifiable, Codable {
    let id: String
    let input: String
    let expectedOutput: String
    let description: String?
}

// MARK: - User Progress
struct UserProgress: Codable {
    var completedLessons: Set<String> = []
    var completedExercises: Set<String> = []
    var moduleProgress: [String: Double] = [:] // moduleId: percentage
    var overallProgress: Double = 0.0
    var currentStreak: Int = 0
    var lastActivityDate: Date?
    var badges: Set<String> = []
    var favoriteLessons: Set<String> = []
}

// MARK: - Badge
struct Badge: Identifiable {
    let id: String
    let name: String
    let description: String
    let icon: String
    let isUnlocked: Bool
}

// MARK: - Cheat Sheet Item
struct CheatSheetItem: Identifiable {
    let id: String
    let category: String
    let title: String
    let syntax: String
    let example: String
    let description: String
}

// MARK: - Glossary Term
struct GlossaryTerm: Identifiable {
    let id: String
    let term: String
    let definition: String
    let example: String?
}

