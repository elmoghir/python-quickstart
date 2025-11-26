//
//  MainTabView.swift
//  Python QuickStart
//
//  Created for Python Learning App
//

import SwiftUI

struct MainTabView: View {
    @StateObject private var contentService = CourseContentService()
    @StateObject private var progressManager = ProgressManager()
    @StateObject private var referenceService = ReferenceService()
    
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
            NavigationView {
                ModuleListView()
            }
            .tabItem {
                Label("Courses", systemImage: "book.fill")
            }
            
            NavigationView {
                CheatSheetView()
            }
            .tabItem {
                Label("Cheat Sheet", systemImage: "doc.text.fill")
            }
            
            NavigationView {
                ExercisesSectionView()
            }
            .tabItem {
                Label("Exercises", systemImage: "pencil.and.outline")
            }
            
            NavigationView {
                MoreView()
            }
            .tabItem {
                Label("More", systemImage: "ellipsis.circle.fill")
            }
        }
        .environmentObject(contentService)
        .environmentObject(progressManager)
        .environmentObject(referenceService)
        .preferredColorScheme(.dark)
    }
}

struct ModuleListView: View {
    @EnvironmentObject var contentService: CourseContentService
    @EnvironmentObject var progressManager: ProgressManager
    
    var body: some View {
        ZStack {
            PythonPatternBackground()
            
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(contentService.modules) { module in
                        NavigationLink(destination: ModuleDetailView(module: module)) {
                            ModernModuleCard(module: module, progressManager: progressManager)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Course Modules")
        .navigationBarTitleDisplayMode(.large)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    MainTabView()
}

