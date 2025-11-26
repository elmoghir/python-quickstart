//
//  ExerciseView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI
import UIKit

struct ExerciseView: View {
    let exercise: Exercise
    @EnvironmentObject var progressManager: ProgressManager
    @EnvironmentObject var adManager: AdMobManager
    @State private var selectedAnswerIndex: Int? = nil
    @State private var showFeedback: Bool = false
    @State private var isCorrect: Bool = false
    @State private var codeCompletionAnswers: [String: String] = [:]
    @State private var challengeCode: String = ""
    @State private var challengeResult: CodeExecutor.ExecutionResult? = nil
    @State private var showChallengeResult: Bool = false
    @State private var hasShownInterstitialAd = false
    
    // Multi-question quiz state
    @State private var selectedQuestions: [QuizQuestion] = []
    @State private var currentQuestionIndex: Int = 0
    @State private var userAnswers: [Int?] = []
    @State private var showResults: Bool = false
    @State private var quizScore: Int = 0
    @State private var reviewMode: Bool = false
    
    // Multi-exercise code completion state
    @State private var selectedExercises: [CodeCompletionExercise] = []
    @State private var currentExerciseIndex: Int = 0
    @State private var completionAnswers: [[String: String]] = []
    @State private var completionResults: [Bool] = []
    @State private var showCompletionResults: Bool = false
    @State private var completionScore: Int = 0
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Exercise Header
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            ZStack {
                                Circle()
                                    .fill(colorForExerciseType(exercise.type).opacity(0.3))
                                    .frame(width: 50, height: 50)
                                
                                Image(systemName: iconForExerciseType(exercise.type))
                                    .foregroundColor(colorForExerciseType(exercise.type))
                                    .font(.title3)
                            }
                            .glow(color: colorForExerciseType(exercise.type), radius: 8)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(exercise.title)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                
                                Text(exerciseTypeLabel(exercise.type))
                                    .font(.subheadline)
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            
                            Spacer()
                        }
                    }
                    .modernCard()
                
                // Exercise Content based on type
                switch exercise.type {
                case .quiz:
                    quizView
                case .codeCompletion:
                    codeCompletionView
                case .codingChallenge:
                    codingChallengeView
                }
                }
                .padding()
            }
        }
        .navigationTitle(exercise.title)
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .onAppear {
            if let starterCode = exercise.starterCode {
                challengeCode = starterCode
            }
            
            // Initialize multi-question quiz
            if exercise.type == .quiz, let allQuestions = exercise.quizQuestions {
                initializeQuiz(questions: allQuestions)
            }
            
            // Initialize multi-exercise code completion
            if exercise.type == .codeCompletion, let allExercises = exercise.codeCompletionExercises {
                initializeCodeCompletion(exercises: allExercises)
            }
            
            // Afficher l'annonce interstitielle lors de l'ouverture de l'exercice
            if !hasShownInterstitialAd, let topVC = UIApplication.shared.topViewController() {
                hasShownInterstitialAd = true
                adManager.showInterstitialAd(from: topVC)
            }
        }
    }
    
    // MARK: - Quiz View
    private var quizView: some View {
        VStack(alignment: .leading, spacing: 16) {
            if showResults {
                quizResultsView
            } else if !selectedQuestions.isEmpty {
                if reviewMode {
                    reviewModeView
                } else {
                    multiQuestionQuizView
                }
            } else {
                // Legacy single question support
                legacyQuizView
            }
        }
        .modernCard()
    }
    
    private var multiQuestionQuizView: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Progress indicator
            HStack {
                Text("Question \(currentQuestionIndex + 1) of \(selectedQuestions.count)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                ProgressView(value: Double(currentQuestionIndex + 1), total: Double(selectedQuestions.count))
                    .frame(width: 100)
            }
            
            // Question
            let currentQuestion = selectedQuestions[currentQuestionIndex]
            Text(currentQuestion.question)
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.black.opacity(0.3))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(AppTheme.accentColor.opacity(0.3), lineWidth: 1)
                )
            
            // Options
            ForEach(Array(currentQuestion.options.enumerated()), id: \.offset) { index, option in
                Button(action: {
                    selectedAnswerIndex = index
                    userAnswers[currentQuestionIndex] = index
                }) {
                    HStack {
                        Text(option)
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        if userAnswers[currentQuestionIndex] == index {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(AppTheme.accentColor)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(
                                userAnswers[currentQuestionIndex] == index ?
                                AppTheme.accentColor.opacity(0.2) :
                                Color.black.opacity(0.2)
                            )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(
                                userAnswers[currentQuestionIndex] == index ?
                                AppTheme.accentColor :
                                Color.white.opacity(0.1),
                                lineWidth: 2
                            )
                    )
                }
            }
            
            // Navigation buttons
            HStack {
                if currentQuestionIndex > 0 {
                    Button(action: {
                        currentQuestionIndex -= 1
                        selectedAnswerIndex = userAnswers[currentQuestionIndex]
                        showFeedback = false
                    }) {
                        HStack {
                            Image(systemName: "chevron.left")
                            Text("Previous")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.systemGray5))
                        .foregroundColor(.primary)
                        .cornerRadius(12)
                    }
                }
                
                Spacer()
                
                if currentQuestionIndex < selectedQuestions.count - 1 {
                    Button(action: {
                        currentQuestionIndex += 1
                        selectedAnswerIndex = userAnswers[currentQuestionIndex]
                        showFeedback = false
                    }) {
                        HStack {
                            Text("Next")
                            Image(systemName: "chevron.right")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppTheme.accentGradient)
                        .glow(color: AppTheme.accentColor, radius: 8)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                } else {
                    Button(action: {
                        calculateScore()
                        // Afficher rewarded ad avant de montrer les résultats
                        if let topVC = UIApplication.shared.topViewController() {
                            adManager.showRewardedAd(from: topVC) {
                                // Afficher les résultats après l'annonce
                                showResults = true
                            }
                        } else {
                            showResults = true
                        }
                    }) {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                            Text("Finish Quiz")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [AppTheme.successColor, AppTheme.successColor.opacity(0.8)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .glow(color: AppTheme.successColor, radius: 8)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                }
            }
        }
    }
    
    private var quizResultsView: some View {
        VStack(spacing: 20) {
            Image(systemName: quizScore == selectedQuestions.count ? "star.fill" : "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(quizScore == selectedQuestions.count ? .yellow : .green)
            
            Text("Quiz Complete!")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            Text("Score: \(quizScore) / \(selectedQuestions.count)")
                .font(.title2)
                .foregroundColor(.white.opacity(0.7))
            
            let percentage = Double(quizScore) / Double(selectedQuestions.count) * 100
            Text("\(Int(percentage))%")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(percentage >= 80 ? AppTheme.successColor : percentage >= 60 ? AppTheme.warningColor : AppTheme.errorColor)
            
            // Review answers button
            Button(action: {
                showResults = false
                reviewMode = true
                currentQuestionIndex = 0
                selectedAnswerIndex = userAnswers[0]
            }) {
                Text("Review Answers")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(AppTheme.accentGradient)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .glow(color: AppTheme.accentColor, radius: 8)
            }
            
            // Restart quiz button
            Button(action: {
                if let allQuestions = exercise.quizQuestions {
                    initializeQuiz(questions: allQuestions)
                }
            }) {
                Text("Restart Quiz")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                    )
            }
        }
        .padding()
    }
    
    private var legacyQuizView: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let question = exercise.quizQuestion {
                Text(question)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.black.opacity(0.3))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(AppTheme.accentColor.opacity(0.3), lineWidth: 1)
                    )
            }
            
            if let options = exercise.quizOptions {
                ForEach(Array(options.enumerated()), id: \.offset) { index, option in
                    Button(action: {
                        selectedAnswerIndex = index
                        checkQuizAnswer(selectedIndex: index)
                    }) {
                        HStack {
                        Text(option)
                            .foregroundColor(.white)
                            
                            Spacer()
                            
                            if showFeedback {
                                if index == selectedAnswerIndex {
                                    Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                                        .foregroundColor(isCorrect ? .green : .red)
                                } else if index == exercise.correctAnswerIndex {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(
                                    selectedAnswerIndex == index ?
                                    (isCorrect ? AppTheme.successColor.opacity(0.2) : AppTheme.errorColor.opacity(0.2)) :
                                    Color.black.opacity(0.2)
                                )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(
                                    selectedAnswerIndex == index ?
                                    (isCorrect ? AppTheme.successColor : AppTheme.errorColor) :
                                    Color.white.opacity(0.1),
                                    lineWidth: 2
                                )
                        )
                    }
                    .disabled(showFeedback)
                }
            }
            
            if showFeedback, let explanation = exercise.explanation {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .foregroundColor(isCorrect ? .green : .red)
                        
                        Text(isCorrect ? "Correct!" : "Incorrect")
                            .font(.headline)
                            .foregroundColor(isCorrect ? .green : .red)
                    }
                    
                    Text(explanation)
                        .font(.body)
                        .foregroundColor(.white.opacity(0.7))
                }
                .modernCard()
            }
        }
    }
    
    // MARK: - Helper Methods
    private var reviewModeView: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Progress indicator
            HStack {
                Text("Review: Question \(currentQuestionIndex + 1) of \(selectedQuestions.count)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                ProgressView(value: Double(currentQuestionIndex + 1), total: Double(selectedQuestions.count))
                    .frame(width: 100)
            }
            
            // Question
            let currentQuestion = selectedQuestions[currentQuestionIndex]
            let userAnswer = userAnswers[currentQuestionIndex]
            let isCorrect = userAnswer == currentQuestion.correctAnswerIndex
            
            Text(currentQuestion.question)
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.black.opacity(0.3))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(AppTheme.accentColor.opacity(0.3), lineWidth: 1)
                )
            
            // Options with feedback
            ForEach(Array(currentQuestion.options.enumerated()), id: \.offset) { index, option in
                    HStack {
                        Text(option)
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        // Show correct/incorrect indicators
                        if index == currentQuestion.correctAnswerIndex {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(AppTheme.successColor)
                        } else if index == userAnswer && !isCorrect {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(AppTheme.errorColor)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(
                                index == currentQuestion.correctAnswerIndex ?
                                AppTheme.successColor.opacity(0.2) :
                                (index == userAnswer && !isCorrect ? AppTheme.errorColor.opacity(0.2) : Color.black.opacity(0.2))
                            )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(
                                index == currentQuestion.correctAnswerIndex ?
                                AppTheme.successColor :
                                (index == userAnswer && !isCorrect ? AppTheme.errorColor : Color.white.opacity(0.1)),
                                lineWidth: 2
                            )
                    )
            }
            
            // Explanation
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundColor(isCorrect ? .green : .red)
                    
                    Text(isCorrect ? "Correct!" : "Incorrect")
                        .font(.headline)
                        .foregroundColor(isCorrect ? .green : .red)
                }
                
                    Text(currentQuestion.explanation)
                        .font(.body)
                        .foregroundColor(.white.opacity(0.7))
                }
                .modernCard()
            
            // Navigation buttons
            HStack {
                if currentQuestionIndex > 0 {
                    Button(action: {
                        currentQuestionIndex -= 1
                        selectedAnswerIndex = userAnswers[currentQuestionIndex]
                    }) {
                        HStack {
                            Image(systemName: "chevron.left")
                            Text("Previous")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.systemGray5))
                        .foregroundColor(.primary)
                        .cornerRadius(12)
                    }
                }
                
                Spacer()
                
                if currentQuestionIndex < selectedQuestions.count - 1 {
                    Button(action: {
                        currentQuestionIndex += 1
                        selectedAnswerIndex = userAnswers[currentQuestionIndex]
                    }) {
                        HStack {
                            Text("Next")
                            Image(systemName: "chevron.right")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppTheme.accentGradient)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .glow(color: AppTheme.accentColor, radius: 8)
                    }
                } else {
                    Button(action: {
                        reviewMode = false
                        showResults = true
                    }) {
                        Text("Back to Results")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [AppTheme.successColor, AppTheme.successColor.opacity(0.8)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .glow(color: AppTheme.successColor, radius: 8)
                    }
                }
            }
        }
    }
    
    private func initializeQuiz(questions: [QuizQuestion]) {
        // Select 10 random questions from the pool of 100
        let shuffled = questions.shuffled()
        selectedQuestions = Array(shuffled.prefix(10))
        userAnswers = Array(repeating: nil, count: selectedQuestions.count)
        currentQuestionIndex = 0
        selectedAnswerIndex = nil
        showResults = false
        reviewMode = false
        quizScore = 0
    }
    
    private func calculateScore() {
        quizScore = 0
        for (index, question) in selectedQuestions.enumerated() {
            if let userAnswer = userAnswers[index],
               userAnswer == question.correctAnswerIndex {
                quizScore += 1
            }
        }
        
        // Mark exercise as completed if score is good
        if quizScore >= 7 { // 70% or more
            progressManager.markExerciseCompleted(exercise.id)
            progressManager.updateStreak()
        }
    }
    
    // MARK: - Code Completion View
    private var codeCompletionView: some View {
        VStack(alignment: .leading, spacing: 16) {
            if showCompletionResults {
                codeCompletionResultsView
            } else if !selectedExercises.isEmpty {
                multiExerciseCompletionView
            } else if let template = exercise.codeTemplate, let missingParts = exercise.missingParts {
                Text("Fill in the blanks to complete the code:")
                    .font(.headline)
                
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(missingParts) { part in
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Fill in: \(part.placeholder)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            
                            TextField("Enter answer", text: Binding(
                                get: { codeCompletionAnswers[part.id] ?? "" },
                                set: { codeCompletionAnswers[part.id] = $0 }
                            ))
                            .textFieldStyle(.roundedBorder)
                            .autocapitalization(.none)
                            .disableAutocorrection(true)
                            
                            if let hint = part.hint {
                                Text("Hint: \(hint)")
                                    .font(.caption2)
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                }
                
                // Show code with filled values
                let filledCode = fillCodeTemplate(template: template, answers: codeCompletionAnswers, parts: missingParts)
                ModernCodeBlock(code: filledCode, explanation: nil)
                
                Button(action: {
                    checkCodeCompletion()
                }) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Check Answer")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                
                if showFeedback {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .foregroundColor(isCorrect ? .green : .red)
                            
                            Text(isCorrect ? "Correct!" : "Incorrect")
                                .font(.headline)
                                .foregroundColor(isCorrect ? .green : .red)
                        }
                        
                        if let explanation = exercise.explanation {
                            Text(explanation)
                                .font(.body)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .background(Color.black.opacity(0.2))
                    .cornerRadius(12)
                }
            }
        }
        .modernCard()
    }
    
    private var multiExerciseCompletionView: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Progress indicator
            HStack {
                Text("Exercise \(currentExerciseIndex + 1) of \(selectedExercises.count)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                // Level badge
                if currentExerciseIndex < selectedExercises.count {
                    let currentExercise = selectedExercises[currentExerciseIndex]
                    LevelBadge(level: currentExercise.level)
                }
                
                ProgressView(value: Double(currentExerciseIndex + 1), total: Double(selectedExercises.count))
                    .frame(width: 100)
            }
            
            // Current exercise
            let currentExercise = selectedExercises[currentExerciseIndex]
            
            Text(currentExercise.title)
                .font(.headline)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(8)
            
            Text("Fill in the blanks to complete the code:")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            VStack(alignment: .leading, spacing: 12) {
                ForEach(currentExercise.missingParts) { part in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Fill in: \(part.placeholder)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        TextField("Enter answer", text: Binding(
                            get: { completionAnswers[currentExerciseIndex][part.id] ?? "" },
                            set: { completionAnswers[currentExerciseIndex][part.id] = $0 }
                        ))
                        .textFieldStyle(.roundedBorder)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        
                        if let hint = part.hint {
                            Text("Hint: \(hint)")
                                .font(.caption2)
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
            
            // Show code with filled values
            let filledCode = fillCodeTemplate(
                template: currentExercise.codeTemplate,
                answers: completionAnswers[currentExerciseIndex],
                parts: currentExercise.missingParts
            )
            ModernCodeBlock(code: filledCode, explanation: nil)
            
            // Navigation buttons
            HStack {
                if currentExerciseIndex > 0 {
                    Button(action: {
                        currentExerciseIndex -= 1
                    }) {
                        HStack {
                            Image(systemName: "chevron.left")
                            Text("Previous")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.systemGray5))
                        .foregroundColor(.primary)
                        .cornerRadius(12)
                    }
                }
                
                Spacer()
                
                if currentExerciseIndex < selectedExercises.count - 1 {
                    Button(action: {
                        checkCurrentExercise()
                        currentExerciseIndex += 1
                    }) {
                        HStack {
                            Text("Next")
                            Image(systemName: "chevron.right")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppTheme.accentGradient)
                        .glow(color: AppTheme.accentColor, radius: 8)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                } else {
                    Button(action: {
                        checkCurrentExercise()
                        calculateCompletionScore()
                        // Afficher rewarded ad avant de montrer les résultats
                        if let topVC = UIApplication.shared.topViewController() {
                            adManager.showRewardedAd(from: topVC) {
                                // Afficher les résultats après l'annonce
                                showCompletionResults = true
                            }
                        } else {
                            showCompletionResults = true
                        }
                    }) {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                            Text("Finish Exercises")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [AppTheme.successColor, AppTheme.successColor.opacity(0.8)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .glow(color: AppTheme.successColor, radius: 8)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                }
            }
        }
    }
    
    private var codeCompletionResultsView: some View {
        VStack(spacing: 20) {
            Image(systemName: completionScore == selectedExercises.count ? "star.fill" : "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(completionScore == selectedExercises.count ? .yellow : .green)
            
            Text("Exercises Complete!")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Score: \(completionScore) / \(selectedExercises.count)")
                .font(.title2)
                .foregroundColor(.secondary)
            
            let percentage = Double(completionScore) / Double(selectedExercises.count) * 100
            Text("\(Int(percentage))%")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(percentage >= 80 ? .green : percentage >= 60 ? .orange : .red)
            
            // Restart button
            Button(action: {
                if let allExercises = exercise.codeCompletionExercises {
                    initializeCodeCompletion(exercises: allExercises)
                }
            }) {
                Text("Restart Exercises")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
    }
    
    private func initializeCodeCompletion(exercises: [CodeCompletionExercise]) {
        // Select 10 random exercises from the pool of 100
        let shuffled = exercises.shuffled()
        selectedExercises = Array(shuffled.prefix(10))
        completionAnswers = Array(repeating: [:], count: selectedExercises.count)
        completionResults = Array(repeating: false, count: selectedExercises.count)
        currentExerciseIndex = 0
        showCompletionResults = false
        completionScore = 0
    }
    
    private func checkCurrentExercise() {
        let currentExercise = selectedExercises[currentExerciseIndex]
        var allCorrect = true
        
        for (index, part) in currentExercise.missingParts.enumerated() {
            let userAnswer = completionAnswers[currentExerciseIndex][part.id]?.trimmingCharacters(in: .whitespaces).lowercased() ?? ""
            let correctAnswer = currentExercise.correctAnswers[index].trimmingCharacters(in: .whitespaces).lowercased()
            
            if userAnswer != correctAnswer {
                allCorrect = false
                break
            }
        }
        
        completionResults[currentExerciseIndex] = allCorrect
    }
    
    private func calculateCompletionScore() {
        completionScore = completionResults.filter { $0 }.count
        
        // Mark exercise as completed if score is good
        if completionScore >= 7 { // 70% or more
            progressManager.markExerciseCompleted(exercise.id)
            progressManager.updateStreak()
        }
    }
    
    // MARK: - Coding Challenge View
    private var codingChallengeView: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let description = exercise.challengeDescription {
                Text(description)
                    .font(.body)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
            }
            
            if let testCases = exercise.testCases {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Test Cases:")
                        .font(.headline)
                    
                    ForEach(testCases) { testCase in
                        VStack(alignment: .leading, spacing: 4) {
                            if let desc = testCase.description {
                                Text(desc)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Text("Input: \(testCase.input)")
                                .font(.system(.caption, design: .monospaced))
                            
                            Text("Expected: \(testCase.expectedOutput)")
                                .font(.system(.caption, design: .monospaced))
                        }
                        .padding(8)
                        .background(Color(.systemGray6))
                        .cornerRadius(6)
                    }
                }
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Your Code:")
                    .font(.headline)
                
                TextEditor(text: $challengeCode)
                    .font(.system(.body, design: .monospaced))
                    .frame(minHeight: 200)
                    .padding(8)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color(.separator), lineWidth: 1)
                    )
            }
            
            Button(action: {
                runChallenge()
            }) {
                HStack {
                    Image(systemName: "play.fill")
                    Text("Run Tests")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            
            if showChallengeResult, let result = challengeResult {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: result.success ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .foregroundColor(result.success ? .green : .red)
                        
                        Text(result.success ? "All Tests Passed!" : "Tests Failed")
                            .font(.headline)
                            .foregroundColor(result.success ? .green : .red)
                    }
                    
                    if let output = result.output {
                        Text(output)
                            .font(.body)
                    }
                    
                    if let error = result.error {
                        Text(error)
                            .font(.body)
                            .foregroundColor(.red)
                    }
                    
                    // Test case results
                    ForEach(result.testResults) { testResult in
                        HStack {
                            Image(systemName: testResult.passed ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .foregroundColor(testResult.passed ? .green : .red)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(testResult.testCase.input)
                                    .font(.system(.caption, design: .monospaced))
                                
                                if testResult.passed {
                                    Text("✓ Passed")
                                        .font(.caption)
                                        .foregroundColor(.green)
                                } else {
                                    if let error = testResult.error {
                                        Text("✗ \(error)")
                                            .font(.caption)
                                            .foregroundColor(.red)
                                    }
                                }
                            }
                        }
                        .padding(8)
                        .background(Color(.systemGray6))
                        .cornerRadius(6)
                    }
                }
                .padding()
                    .background(Color.black.opacity(0.2))
                .cornerRadius(12)
            }
        }
        .modernCard()
    }
    
    // MARK: - Helper Methods
    private func checkQuizAnswer(selectedIndex: Int) {
        isCorrect = selectedIndex == exercise.correctAnswerIndex
        
        // Afficher rewarded ad avant de montrer le feedback
        if let topVC = UIApplication.shared.topViewController() {
            adManager.showRewardedAd(from: topVC) {
                // Afficher le feedback après l'annonce
                self.showFeedback = true
                
                if self.isCorrect {
                    self.progressManager.markExerciseCompleted(self.exercise.id)
                    self.progressManager.updateStreak()
                }
            }
        } else {
            showFeedback = true
            if isCorrect {
                progressManager.markExerciseCompleted(exercise.id)
                progressManager.updateStreak()
            }
        }
    }
    
    private func checkCodeCompletion() {
        guard let correctAnswers = exercise.correctAnswers,
              let missingParts = exercise.missingParts else {
            return
        }
        
        var allCorrect = true
        for (index, part) in missingParts.enumerated() {
            let userAnswer = codeCompletionAnswers[part.id]?.trimmingCharacters(in: .whitespaces).lowercased() ?? ""
            let correctAnswer = correctAnswers[index].trimmingCharacters(in: .whitespaces).lowercased()
            
            if userAnswer != correctAnswer {
                allCorrect = false
                break
            }
        }
        
        isCorrect = allCorrect
        showFeedback = true
        
        if isCorrect {
            progressManager.markExerciseCompleted(exercise.id)
            progressManager.updateStreak()
        }
    }
    
    private func fillCodeTemplate(template: String, answers: [String: String], parts: [CodePart]) -> String {
        var filled = template
        for part in parts {
            let answer = answers[part.id] ?? part.placeholder
            filled = filled.replacingOccurrences(of: part.placeholder, with: answer)
        }
        return filled
    }
    
    private func runChallenge() {
        let executor = CodeExecutor()
        let result = executor.executeChallenge(challengeCode, exercise: exercise)
        challengeResult = result
        showChallengeResult = true
        
        if result.success {
            progressManager.markExerciseCompleted(exercise.id)
            progressManager.updateStreak()
        }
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
        case .quiz: return "Multiple Choice Quiz"
        case .codeCompletion: return "Code Completion"
        case .codingChallenge: return "Coding Challenge"
        }
    }
}

#Preview {
    NavigationView {
        ExerciseView(exercise: Exercise(
            id: "test",
            type: .quiz,
            title: "Test Exercise",
            moduleId: "basics",
            lessonId: nil
        ))
        .environmentObject(ProgressManager())
    }
}

