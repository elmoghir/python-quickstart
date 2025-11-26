//
//  AppTheme.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct AppTheme {
    // MARK: - Colors
    static let primaryColor = Color(red: 0.2, green: 0.2, blue: 0.25) // Dark slate
    static let secondaryColor = Color(red: 0.15, green: 0.15, blue: 0.2) // Darker slate
    static let accentColor = Color(red: 1.0, green: 0.4, blue: 0.2) // Python orange
    static let accentColorDark = Color(red: 0.9, green: 0.3, blue: 0.15) // Darker orange
    static let successColor = Color(red: 0.2, green: 0.8, blue: 0.4) // Green
    static let warningColor = Color(red: 1.0, green: 0.6, blue: 0.2) // Orange
    static let errorColor = Color(red: 0.9, green: 0.3, blue: 0.3) // Red
    
    // MARK: - Gradients
    static let primaryGradient = LinearGradient(
        colors: [Color(red: 0.25, green: 0.25, blue: 0.3), Color(red: 0.15, green: 0.15, blue: 0.2)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let accentGradient = LinearGradient(
        colors: [accentColor, accentColorDark],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let cardGradient = LinearGradient(
        colors: [Color(red: 0.22, green: 0.22, blue: 0.27), Color(red: 0.18, green: 0.18, blue: 0.23)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    // MARK: - Shadows
    static let cardShadow = Color.black.opacity(0.3)
    static let glowShadow = accentColor.opacity(0.5)
}

// MARK: - Custom Card Style
struct ModernCard: ViewModifier {
    var cornerRadius: CGFloat = 16
    var padding: CGFloat = 16
    
    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(AppTheme.cardGradient)
                    .shadow(color: AppTheme.cardShadow, radius: 10, x: 0, y: 5)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(
                        LinearGradient(
                            colors: [Color.white.opacity(0.1), Color.clear],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
    }
}

extension View {
    func modernCard(cornerRadius: CGFloat = 16, padding: CGFloat = 16) -> some View {
        modifier(ModernCard(cornerRadius: cornerRadius, padding: padding))
    }
}

// MARK: - Glow Effect
struct GlowEffect: ViewModifier {
    var color: Color = AppTheme.accentColor
    var radius: CGFloat = 10
    
    func body(content: Content) -> some View {
        content
            .shadow(color: color.opacity(0.5), radius: radius)
            .shadow(color: color.opacity(0.3), radius: radius * 2)
    }
}

extension View {
    func glow(color: Color = AppTheme.accentColor, radius: CGFloat = 10) -> some View {
        modifier(GlowEffect(color: color, radius: radius))
    }
}

// MARK: - Python Pattern Background
struct PythonPatternBackground: View {
    var body: some View {
        ZStack {
            // Base gradient
            AppTheme.primaryGradient
            
            // Subtle pattern overlay
            GeometryReader { geometry in
                Path { path in
                    let spacing: CGFloat = 30
                    let rows = Int(geometry.size.height / spacing) + 1
                    let cols = Int(geometry.size.width / spacing) + 1
                    
                    for row in 0..<rows {
                        for col in 0..<cols {
                            let x = CGFloat(col) * spacing
                            let y = CGFloat(row) * spacing
                            
                            if (row + col) % 2 == 0 {
                                path.addEllipse(in: CGRect(
                                    x: x - 2,
                                    y: y - 2,
                                    width: 4,
                                    height: 4
                                ))
                            }
                        }
                    }
                }
                .fill(Color.white.opacity(0.03))
            }
        }
        .ignoresSafeArea()
    }
}







