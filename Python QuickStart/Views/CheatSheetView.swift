//
//  CheatSheetView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct CheatSheetView: View {
    @EnvironmentObject var referenceService: ReferenceService
    @State private var searchText: String = ""
    @State private var selectedCategory: String? = nil
    
    var filteredItems: [CheatSheetItem] {
        let items = selectedCategory == nil ?
            referenceService.cheatSheetItems :
            referenceService.cheatSheetItems.filter { $0.category == selectedCategory }
        
        if searchText.isEmpty {
            return items
        }
        
        return items.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.syntax.localizedCaseInsensitiveContains(searchText) ||
            $0.description.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var categories: [String] {
        Array(Set(referenceService.cheatSheetItems.map { $0.category })).sorted()
    }
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Search Bar
                    SearchBar(text: $searchText)
                
                // Category Filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        CategoryChip(
                            title: "All",
                            isSelected: selectedCategory == nil
                        ) {
                            selectedCategory = nil
                        }
                        
                        ForEach(categories, id: \.self) { category in
                            CategoryChip(
                                title: category,
                                isSelected: selectedCategory == category
                            ) {
                                selectedCategory = category
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                
                    // Cheat Sheet Items
                    ForEach(filteredItems) { item in
                        CheatSheetItemCard(item: item)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Cheat Sheet")
        .navigationBarTitleDisplayMode(.large)
        .preferredColorScheme(.dark)
    }
}

struct CheatSheetItemCard: View {
    let item: CheatSheetItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(item.category)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(AppTheme.accentGradient)
                    .cornerRadius(8)
                    .glow(color: AppTheme.accentColor, radius: 4)
                
                Spacer()
            }
            
            Text(item.title)
                .font(.headline)
                .foregroundColor(.white)
            
            // Syntax
            VStack(alignment: .leading, spacing: 8) {
                Text("Syntax:")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                
                ModernCodeBlock(code: item.syntax, explanation: nil)
            }
            
            // Example
            VStack(alignment: .leading, spacing: 8) {
                Text("Example:")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                
                ModernCodeBlock(code: item.example, explanation: nil)
            }
            
            Text(item.description)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.7))
        }
        .modernCard()
    }
}

struct CategoryChip: View {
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

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white.opacity(0.6))
            
            TextField("Search cheat sheet...", text: $text)
                .textFieldStyle(.plain)
                .foregroundColor(.white)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.black.opacity(0.3))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(AppTheme.accentColor.opacity(0.3), lineWidth: 1)
        )
    }
}

#Preview {
    NavigationView {
        CheatSheetView()
            .environmentObject(ReferenceService())
    }
}

