//
//  Python_QuickStartApp.swift
//  Python QuickStart
//
//  Created by Abdessamad El Moghir on 18/11/2025.
//

import SwiftUI
import UIKit

@main
struct Python_QuickStartApp: App {
    @StateObject private var adManager = AdMobManager.shared
    
    init() {
        // Initialiser le RatingManager au démarrage de l'application
        _ = RatingManager.shared
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(RatingManager.shared)
                .environmentObject(adManager)
                .onAppear {
                    // Initialiser AdMob
                    adManager.initialize()
                    
                    // Afficher Open App Ad après un court délai pour que l'UI soit prête
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        if let topVC = UIApplication.shared.topViewController() {
                            adManager.showAppOpenAd(from: topVC)
                        }
                    }
                }
        }
    }
}
