//
//  MainTabView.swift
//  challenge-3
//

import SwiftUI

struct MainTabView: View {
    @State private var homePath = NavigationPath()
    @State private var libraryPath = NavigationPath()
    @State private var searchPath = NavigationPath()
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                NavigationStack(path: $homePath) {
                    HomeView()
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
                            BookDetailView(book: book)
                        }
                        .navigationDestination(for: String.self) { value in
                            if value == "categories_list" {
                                CategoriesView()
                            } else {
                                CategoryBooksView(categoryName: value)
                            }
                        }
                }
            }

            Tab("Library", systemImage: "books.vertical") {
                NavigationStack(path: $libraryPath) {
                    LibraryView()
                        .navigationDestination(for: Book.self) { book in
                            BookDetailView(book: book)
                        }
                }
            }

            Tab(role: .search) {
                NavigationStack(path: $searchPath) {
                    SearchView()
                        .navigationDestination(for: Book.self) { book in
                            BookDetailView(book: book)
                        }
                }
            }
        }
        .tint(.brown)
    }
}

#Preview {
    MainTabView()
        .environment(BookStore())
}
