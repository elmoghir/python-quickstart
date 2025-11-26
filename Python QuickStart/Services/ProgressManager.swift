//
//  ProgressManager.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation

class ProgressManager: ObservableObject {
    @Published var progress: UserProgress = UserProgress()
    
    private let userDefaultsKey = "userProgress"
    
    init() {
        loadProgress()
        updateStreak()
    }
    
    func markLessonCompleted(_ lessonId: String) {
        progress.completedLessons.insert(lessonId)
        saveProgress()
    }
    
    func markExerciseCompleted(_ exerciseId: String) {
        progress.completedExercises.insert(exerciseId)
        saveProgress()
    }
    
    func updateModuleProgress(moduleId: String, totalLessons: Int, completedLessons: Int) {
        let percentage = Double(completedLessons) / Double(totalLessons) * 100.0
        progress.moduleProgress[moduleId] = percentage
        
        if percentage >= 100.0 {
            unlockBadge("module_\(moduleId)")
        }
        
        updateOverallProgress()
        saveProgress()
    }
    
    func updateOverallProgress() {
        // Calculate overall progress based on all modules
        let totalModules = progress.moduleProgress.count
        guard totalModules > 0 else {
            progress.overallProgress = 0.0
            return
        }
        
        let sum = progress.moduleProgress.values.reduce(0, +)
        progress.overallProgress = sum / Double(totalModules)
    }
    
    func toggleFavorite(_ lessonId: String) {
        if progress.favoriteLessons.contains(lessonId) {
            progress.favoriteLessons.remove(lessonId)
        } else {
            progress.favoriteLessons.insert(lessonId)
        }
        saveProgress()
    }
    
    func isFavorite(_ lessonId: String) -> Bool {
        return progress.favoriteLessons.contains(lessonId)
    }
    
    func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        
        if let lastDate = progress.lastActivityDate {
            let lastDay = calendar.startOfDay(for: lastDate)
            let daysDifference = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0
            
            if daysDifference == 1 {
                // Consecutive day
                progress.currentStreak += 1
            } else if daysDifference > 1 {
                // Streak broken
                progress.currentStreak = 1
            }
            // If daysDifference == 0, same day, keep streak
        } else {
            // First time
            progress.currentStreak = 1
        }
        
        progress.lastActivityDate = Date()
        
        // Unlock streak badges
        if progress.currentStreak >= 7 {
            unlockBadge("streak_7")
        }
        if progress.currentStreak >= 30 {
            unlockBadge("streak_30")
        }
        
        saveProgress()
    }
    
    func unlockBadge(_ badgeId: String) {
        progress.badges.insert(badgeId)
        saveProgress()
    }
    
    func hasBadge(_ badgeId: String) -> Bool {
        return progress.badges.contains(badgeId)
    }
    
    func isLessonCompleted(_ lessonId: String) -> Bool {
        return progress.completedLessons.contains(lessonId)
    }
    
    func isExerciseCompleted(_ exerciseId: String) -> Bool {
        return progress.completedExercises.contains(exerciseId)
    }
    
    private func saveProgress() {
        if let encoded = try? JSONEncoder().encode(progress) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
    
    private func loadProgress() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let decoded = try? JSONDecoder().decode(UserProgress.self, from: data) {
            progress = decoded
        }
    }
}

