//
//  GlossaryView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct GlossaryView: View {
    @EnvironmentObject var referenceService: ReferenceService
    @State private var searchText: String = ""
    
    var filteredTerms: [GlossaryTerm] {
        if searchText.isEmpty {
            return referenceService.glossaryTerms
        }
        
        return referenceService.glossaryTerms.filter {
            $0.term.localizedCaseInsensitiveContains(searchText) ||
            $0.definition.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Search Bar
                    SearchBar(text: $searchText)
                    
                    // Glossary Terms
                    ForEach(filteredTerms) { term in
                        GlossaryTermCard(term: term)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Glossary")
        .navigationBarTitleDisplayMode(.large)
        .preferredColorScheme(.dark)
    }
}

struct GlossaryTermCard: View {
    let term: GlossaryTerm
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(term.term)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(AppTheme.accentColor)
            
            Text(term.definition)
                .font(.body)
                .foregroundColor(.white.opacity(0.9))
            
            if let example = term.example {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Example:")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                    
                    ModernCodeBlock(code: example, explanation: nil)
                }
            }
        }
        .modernCard()
    }
}

#Preview {
    NavigationView {
        GlossaryView()
            .environmentObject(ReferenceService())
    }
}

