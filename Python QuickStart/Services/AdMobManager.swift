//
//  AdMobManager.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import Foundation
import GoogleMobileAds
import SwiftUI
import UIKit

class AdMobManager: NSObject, ObservableObject {
    static let shared = AdMobManager()
    
    // Remplacez ces IDs par vos vrais Ad Unit IDs d'AdMob
    private let interstitialAdUnitID = "ca-app-pub-9573992840114565/3566765980"
    private let rewardedAdUnitID = "ca-app-pub-9573992840114565/7868973071"
    private let appOpenAdUnitID = "ca-app-pub-9573992840114565/4336922170"
    
    // Interstitial Ad
    private var interstitialAd: GADInterstitialAd?
    
    // Rewarded Ad
    private var rewardedAd: GADRewardedAd?
    private var rewardedAdCompletion: (() -> Void)?
    
    // App Open Ad
    private var appOpenAd: GADAppOpenAd?
    private var loadTime: Date?
    private let adExpirationInterval: TimeInterval = 4 * 60 * 60 // 4 heures
    
    private var isInitialized = false
    
    override init() {
        super.init()
    }
    
    // MARK: - Initialization
    func initialize() {
        guard !isInitialized else { return }
        
        GADMobileAds.sharedInstance().start(completionHandler: { [weak self] status in
            print("AdMob initialized with status: \(status.adapterStatusesByClassName)")
            self?.isInitialized = true
            self?.loadInterstitialAd()
            self?.loadRewardedAd()
            self?.loadAppOpenAd()
        })
    }
    
    // MARK: - Interstitial Ads
    func loadInterstitialAd() {
        let request = GADRequest()
        GADInterstitialAd.load(withAdUnitID: interstitialAdUnitID, request: request) { [weak self] ad, error in
            if let error = error {
                print("Failed to load interstitial ad: \(error.localizedDescription)")
                return
            }
            
            self?.interstitialAd = ad
            self?.interstitialAd?.fullScreenContentDelegate = self
            print("Interstitial ad loaded successfully")
        }
    }
    
    func showInterstitialAd(from viewController: UIViewController, completion: (() -> Void)? = nil) {
        guard let ad = interstitialAd else {
            print("Interstitial ad not ready")
            loadInterstitialAd() // Recharger pour la prochaine fois
            completion?()
            return
        }
        
        ad.present(fromRootViewController: viewController)
        completion?()
    }
    
    // MARK: - Rewarded Ads
    func loadRewardedAd() {
        let request = GADRequest()
        GADRewardedAd.load(withAdUnitID: rewardedAdUnitID, request: request) { [weak self] ad, error in
            if let error = error {
                print("Failed to load rewarded ad: \(error.localizedDescription)")
                return
            }
            
            self?.rewardedAd = ad
            self?.rewardedAd?.fullScreenContentDelegate = self
            print("Rewarded ad loaded successfully")
        }
    }
    
    func showRewardedAd(from viewController: UIViewController, completion: @escaping () -> Void) {
        guard let ad = rewardedAd else {
            print("Rewarded ad not ready")
            loadRewardedAd() // Recharger pour la prochaine fois
            // Si l'annonce n'est pas prête, on exécute quand même le completion
            completion()
            return
        }
        
        rewardedAdCompletion = completion
        
        ad.present(fromRootViewController: viewController) { [weak self] in
            let reward = ad.adReward
            print("User earned reward: \(reward.amount) \(reward.type)")
            // Le completion sera appelé dans adDidDismissFullScreenContent
        }
    }
    
    // MARK: - App Open Ads
    func loadAppOpenAd() {
        let request = GADRequest()
        GADAppOpenAd.load(withAdUnitID: appOpenAdUnitID, request: request) { [weak self] (ad: GADAppOpenAd?, error: Error?) in
            if let error = error {
                print("Failed to load app open ad: \(error.localizedDescription)")
                return
            }
            
            guard let ad = ad else { return }
            
            self?.appOpenAd = ad
            self?.loadTime = Date()
            self?.appOpenAd?.fullScreenContentDelegate = self
            print("App open ad loaded successfully")
        }
    }
    
    func showAppOpenAd(from viewController: UIViewController) {
        guard let ad = appOpenAd, wasLoadTimeLessThanNHoursAgo(4) else {
            print("App open ad not ready or expired")
            loadAppOpenAd() // Recharger pour la prochaine fois
            return
        }
        
        ad.present(fromRootViewController: viewController)
    }
    
    private func wasLoadTimeLessThanNHoursAgo(_ n: Int) -> Bool {
        guard let loadTime = loadTime else { return false }
        let timeInterval = Date().timeIntervalSince(loadTime)
        return timeInterval < TimeInterval(n * 60 * 60)
    }
}

// MARK: - GADFullScreenContentDelegate
extension AdMobManager: GADFullScreenContentDelegate {
    func adDidDismissFullScreenContent(_ ad: GADFullScreenPresentingAd) {
        print("Ad dismissed")
        
        // Si c'était une rewarded ad, exécuter le completion
        if ad is GADRewardedAd, let completion = rewardedAdCompletion {
            DispatchQueue.main.async {
                completion()
                self.rewardedAdCompletion = nil
            }
        }
        
        // Recharger les annonces
        if ad is GADInterstitialAd {
            loadInterstitialAd()
        } else if ad is GADRewardedAd {
            loadRewardedAd()
        } else if ad is GADAppOpenAd {
            loadAppOpenAd()
        }
    }
    
    func ad(_ ad: GADFullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
        print("Ad failed to present: \(error.localizedDescription)")
        
        // Si c'était une rewarded ad qui a échoué, exécuter quand même le completion
        if ad is GADRewardedAd, let completion = rewardedAdCompletion {
            DispatchQueue.main.async {
                completion()
                self.rewardedAdCompletion = nil
            }
        }
        
        // Recharger les annonces
        if ad is GADInterstitialAd {
            loadInterstitialAd()
        } else if ad is GADRewardedAd {
            loadRewardedAd()
        } else if ad is GADAppOpenAd {
            loadAppOpenAd()
        }
    }
    
    func adWillPresentFullScreenContent(_ ad: GADFullScreenPresentingAd) {
        print("Ad will present")
    }
}

// MARK: - SwiftUI Helper
struct AdMobViewModifier: ViewModifier {
    @StateObject private var adManager = AdMobManager.shared
    
    func body(content: Content) -> some View {
        content
            .onAppear {
                adManager.initialize()
            }
    }
}

extension View {
    func withAdMob() -> some View {
        modifier(AdMobViewModifier())
    }
}

// MARK: - UIViewController Helper for SwiftUI
extension UIApplication {
    func rootViewController() -> UIViewController? {
        guard let windowScene = connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else {
            return nil
        }
        return window.rootViewController
    }
    
    func topViewController() -> UIViewController? {
        guard var topController = rootViewController() else { return nil }
        
        while let presented = topController.presentedViewController {
            topController = presented
        }
        
        return topController
    }
}

