//
//  MainTabView.swift
//  challenge-3
//

import SwiftUI

struct MainTabView: View {
    @State private var store = BookStore()
    @State private var selectedTab: Int = 0
    
    // Manage navigation paths for each tab independently (modern HIG standard)
    @State private var homePath = NavigationPath()
    @State private var libraryPath = NavigationPath()
    @State private var searchPath = NavigationPath()
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Home Tab
            NavigationStack(path: $homePath) {
                HomeView(store: store)
                    .navigationTitle("Home")
                    .navigationBarTitleDisplayMode(.large)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button(action: {
                                // Profile action
                            }) {
                                Image(systemName: "person.crop.circle")
                                    .font(.title3)
                                    .foregroundStyle(.nookAccent)
                            }
                        }
                    }
                    .navigationDestination(for: Book.self) { book in
                        BookDetailView(book: book, store: store)
                    }
                    .navigationDestination(for: String.self) { categoryName in
                        CategoryBooksView(categoryName: categoryName, store: store)
                    }
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }
            .tag(0)
            
            // Library Tab
            NavigationStack(path: $libraryPath) {
                LibraryView(store: store)
                    .navigationDestination(for: Book.self) { book in
                        BookDetailView(book: book, store: store)
                    }
            }
            .tabItem {
                Label("Library", systemImage: "books.vertical")
            }
            .tag(1)
            
            // Search Tab
            NavigationStack(path: $searchPath) {
                SearchView(store: store)
                    .navigationDestination(for: Book.self) { book in
                        BookDetailView(book: book, store: store)
                    }
            }
            .tabItem {
                Label("Search", systemImage: "magnifyingglass")
            }
            .tag(2)
        }
        .tint(.nookAccent) // Apply primary accent tint color to the tab bar
        .onAppear {
            // Configure tab bar appearance in UIKit to match the premium styling if needed
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor(Color.nookCard)
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}

#Preview {
    MainTabView()
}
