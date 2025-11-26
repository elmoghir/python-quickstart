//
//  RatingManager.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation
import StoreKit
import UIKit

class RatingManager: ObservableObject {
    static let shared = RatingManager()
    
    private let appLaunchTimeKey = "appLaunchTime"
    private let ratingRequestedKey = "ratingRequested"
    private let lastRatingRequestDateKey = "lastRatingRequestDate"
    private let sessionStartTimeKey = "sessionStartTime"
    
    private var sessionStartTime: Date?
    private var timer: Timer?
    
    private let minimumUsageTime: TimeInterval = 60 // 1 minute
    
    init() {
        setupAppLifecycleObservers()
        // Déclencher immédiatement pour enregistrer le lancement
        if UIApplication.shared.applicationState == .active {
            appDidBecomeActive()
        }
    }
    
    private func setupAppLifecycleObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appDidBecomeActive),
            name: UIApplication.didBecomeActiveNotification,
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appWillResignActive),
            name: UIApplication.willResignActiveNotification,
            object: nil
        )
    }
    
    @objc private func appDidBecomeActive() {
        // Si c'est une nouvelle session, enregistrer l'heure
        if sessionStartTime == nil {
            sessionStartTime = Date()
            saveSessionStartTime()
            startTimer()
        } else {
            // Vérifier si on doit demander l'évaluation
            checkAndRequestRating()
        }
    }
    
    @objc private func appWillResignActive() {
        timer?.invalidate()
        timer = nil
    }
    
    private func startTimer() {
        // Annuler le timer existant s'il y en a un
        timer?.invalidate()
        
        // Démarrer le timer pour vérifier après 1 minute
        timer = Timer.scheduledTimer(withTimeInterval: minimumUsageTime, repeats: false) { [weak self] _ in
            self?.checkAndRequestRating()
        }
        // scheduledTimer ajoute déjà le timer au RunLoop, mais on peut l'ajouter aussi au mode .common
        if let timer = timer {
            RunLoop.main.add(timer, forMode: .common)
        }
    }
    
    private func checkAndRequestRating() {
        guard let startTime = sessionStartTime else { return }
        
        // Vérifier si on a déjà demandé l'évaluation récemment (dans les 365 derniers jours)
        if let lastRequestDate = UserDefaults.standard.object(forKey: lastRatingRequestDateKey) as? Date {
            let daysSinceLastRequest = Calendar.current.dateComponents([.day], from: lastRequestDate, to: Date()).day ?? 0
            if daysSinceLastRequest < 365 {
                return // On ne demande pas plus d'une fois par an
            }
        }
        
        // Calculer le temps d'utilisation depuis le début de la session
        let usageTime = Date().timeIntervalSince(startTime)
        
        if usageTime >= minimumUsageTime {
            requestRating()
        }
    }
    
    private func requestRating() {
        // S'assurer qu'on est sur le thread principal pour StoreKit
        DispatchQueue.main.async {
            // Vérifier si on est dans un environnement de développement
            #if DEBUG
            print("Rating request would be shown now (DEBUG mode)")
            #else
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                SKStoreReviewController.requestReview(in: windowScene)
            }
            #endif
            
            // Marquer qu'on a demandé l'évaluation
            UserDefaults.standard.set(true, forKey: self.ratingRequestedKey)
            UserDefaults.standard.set(Date(), forKey: self.lastRatingRequestDateKey)
            
            // Réinitialiser le timer
            self.timer?.invalidate()
            self.timer = nil
        }
    }
    
    private func saveSessionStartTime() {
        if let startTime = sessionStartTime {
            UserDefaults.standard.set(startTime, forKey: sessionStartTimeKey)
        }
    }
    
    private func loadSessionStartTime() {
        if let savedTime = UserDefaults.standard.object(forKey: sessionStartTimeKey) as? Date {
            // Si la session précédente était il y a plus de 5 minutes, considérer comme nouvelle session
            let timeSinceLastSession = Date().timeIntervalSince(savedTime)
            if timeSinceLastSession > 300 { // 5 minutes
                sessionStartTime = Date()
            } else {
                sessionStartTime = savedTime
            }
        }
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
        timer?.invalidate()
    }
}
