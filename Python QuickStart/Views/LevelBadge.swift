//
//  LevelBadge.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct LevelBadge: View {
    let level: ExerciseLevel
    
    var body: some View {
        Text(level.rawValue)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(levelColor)
            .cornerRadius(6)
    }
    
    private var levelColor: Color {
        switch level {
        case .beginner:
            return .green
        case .intermediate:
            return .orange
        case .advanced:
            return .red
        }
    }
}

#Preview {
    HStack {
        LevelBadge(level: .beginner)
        LevelBadge(level: .intermediate)
        LevelBadge(level: .advanced)
    }
    .padding()
}

