//
//  ModernComponents.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

// MARK: - Modern Button
struct ModernButton: View {
    let title: String
    let icon: String?
    let action: () -> Void
    var style: ButtonStyle = .primary
    
    enum ButtonStyle {
        case primary
        case secondary
        case success
        case danger
    }
    
    var body: some View {
        Button(action: action) {
            HStack {
                if let icon = icon {
                    Image(systemName: icon)
                }
                Text(title)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(buttonGradient)
            .foregroundColor(.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
            )
            .shadow(color: buttonColor.opacity(0.4), radius: 8, x: 0, y: 4)
        }
    }
    
    private var buttonGradient: LinearGradient {
        switch style {
        case .primary:
            return AppTheme.accentGradient
        case .secondary:
            return LinearGradient(
                colors: [Color.gray.opacity(0.3), Color.gray.opacity(0.2)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .success:
            return LinearGradient(
                colors: [AppTheme.successColor, AppTheme.successColor.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .danger:
            return LinearGradient(
                colors: [AppTheme.errorColor, AppTheme.errorColor.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
    
    private var buttonColor: Color {
        switch style {
        case .primary: return AppTheme.accentColor
        case .secondary: return .gray
        case .success: return AppTheme.successColor
        case .danger: return AppTheme.errorColor
        }
    }
}

// MARK: - Modern Card View
struct ModernCardView<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .modernCard()
    }
}

// MARK: - Stat Card with Modern Design
struct ModernStatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [color.opacity(0.3), color.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 60, height: 60)
                
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
            }
            .glow(color: color, radius: 8)
            
            Text(value)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .modernCard()
    }
}

// MARK: - Module Card with Modern Design
struct ModernModuleCard: View {
    let module: CourseModule
    let progressManager: ProgressManager
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon with gradient background
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(AppTheme.accentGradient)
                    .frame(width: 60, height: 60)
                
                Image(systemName: module.icon)
                    .font(.title2)
                    .foregroundColor(.white)
            }
            .glow(color: AppTheme.accentColor, radius: 8)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(module.title)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(module.description)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(2)
                
                if let progress = progressManager.progress.moduleProgress[module.id] {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("Progress")
                                .font(.caption2)
                                .foregroundColor(.white.opacity(0.6))
                            Spacer()
                            Text("\(Int(progress))%")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(AppTheme.accentColor)
                        }
                        
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color.white.opacity(0.1))
                                    .frame(height: 6)
                                
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(AppTheme.accentGradient)
                                    .frame(width: geometry.size.width * CGFloat(progress / 100), height: 6)
                                    .glow(color: AppTheme.accentColor, radius: 4)
                            }
                        }
                        .frame(height: 6)
                    }
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.5))
                .font(.caption)
        }
        .modernCard()
    }
}

// MARK: - Code Block with Modern Design
struct ModernCodeBlock: View {
    let code: String
    let explanation: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ScrollView(.horizontal, showsIndicators: false) {
                Text(code)
                    .font(.system(.body, design: .monospaced))
                    .foregroundColor(.white)
                    .textSelection(.enabled)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.black.opacity(0.3))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(AppTheme.accentColor.opacity(0.3), lineWidth: 1)
            )
            
            if let explanation = explanation {
                Text(explanation)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                    .padding(.horizontal, 4)
            }
        }
    }
}

// MARK: - Section Header
struct ModernSectionHeader: View {
    let title: String
    let icon: String?
    
    init(_ title: String, icon: String? = nil) {
        self.title = title
        self.icon = icon
    }
    
    var body: some View {
        HStack(spacing: 8) {
            if let icon = icon {
                Image(systemName: icon)
                    .foregroundColor(AppTheme.accentColor)
                    .font(.title3)
            }
            
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
        }
        .padding(.horizontal)
    }
}







