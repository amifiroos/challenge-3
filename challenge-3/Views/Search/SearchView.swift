//
//  SearchView.swift
//  challenge-3
//

import SwiftUI

struct SearchView: View {
    @Environment(BookStore.self) private var store
    @State private var searchQuery: String = ""
    @FocusState private var isSearchFieldFocused: Bool
    @ScaledMetric(relativeTo: .largeTitle) private var emptyStateIconSize: CGFloat = 40
    
    // Dynamic trending searches sourced from actual available database books
    var trendingSearches: [String] {
        store.books.map { $0.title }
    }
    
    // Filtering suggestions matching query
    var suggestions: [Book] {
        if searchQuery.isEmpty {
            return []
        }
        return store.books.filter { book in
            book.title.localizedCaseInsensitiveContains(searchQuery) ||
            book.author.localizedCaseInsensitiveContains(searchQuery)
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Styled Search Bar (customized to match mockup)
//            HStack {
//                HStack {
//                    Image(systemName: "magnifyingglass")
//                        .foregroundStyle(.nookTextSecondary)
//                    
//                    TextField("Search books, authors...", text: $searchQuery)
//                        .focused($isSearchFieldFocused)
//                        .foregroundStyle(.nookTextPrimary)
//                        .autocorrectionDisabled()
//                        .textInputAutocapitalization(.never)
//                        .accessibilityLabel(Text("Search books and authors"))
//                    
//                    if !searchQuery.isEmpty {
//                        Button(action: {
//                            searchQuery = ""
//                        }) {
//                            Image(systemName: "xmark.circle.fill")
//                                .foregroundStyle(.nookTextSecondary)
//                        }
//                        .accessibilityLabel(Text("Clear search text"))
//                    }
//                }
//                .padding(.horizontal, 12)
//                .padding(.vertical, 10)
//                .background(
//                    RoundedRectangle(cornerRadius: 12)
//                        .fill(Color.nookCard)
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 12)
//                                .stroke(Color.nookTextSecondary.opacity(0.15), lineWidth: 1)
//                        )
//                )
//            }
//            .padding(.horizontal, 24)
//            .padding(.vertical, 12)
//            .background(Color.nookBackground)
            
            // List Content
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    if searchQuery.isEmpty {
                        // Trending Section (Mockup screen "Search")
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Trending")
                                .font(.title3.bold())
                                .foregroundStyle(.nookTextPrimary)
                                .padding(.horizontal, 24)
                            
                            ForEach(trendingSearches, id: \.self) { term in
                                Button(action: {
                                    searchQuery = term
                                    isSearchFieldFocused = false
                                }) {
                                    HStack(spacing: 16) {
                                        Image(systemName: "magnifyingglass")
                                            .font(.subheadline)
                                            .foregroundStyle(.nookTextSecondary)
                                        
                                        Text(term)
                                            .font(.body)
                                            .foregroundStyle(.nookTextPrimary)
                                        
                                        Spacer()
                                        
                                        Image(systemName: "arrow.up.left")
                                            .font(.caption2)
                                            .foregroundStyle(.nookTextSecondary)
                                    }
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 24)
                                    .background(Color.nookBackground)
                                }
                                .buttonStyle(PlainButtonStyle())
                                .accessibilityLabel(Text("Search for \(term)"))
                                
                                Divider()
                                    .background(Color.nookTextSecondary.opacity(0.1))
                                    .padding(.horizontal, 24)
                             }
                        }
                    } else {
                        // Suggestions Section (Mockup screen "Search Suggestions")
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Suggestions")
                                .font(.title3.bold())
                                .foregroundStyle(.nookTextPrimary)
                                .padding(.horizontal, 24)
                            
                            if suggestions.isEmpty {
                                VStack(spacing: 12) {
                                    Spacer(minLength: 20)
                                    Image(systemName: "questionmark.folder.fill")
                                        .font(.system(size: emptyStateIconSize))
                                        .foregroundStyle(.nookTextSecondary.opacity(0.3))
                                    Text("No match found")
                                        .font(.headline)
                                        .foregroundStyle(.nookTextPrimary)
                                }
                                .frame(maxWidth: .infinity, alignment: .center)
                                .accessibilityElement(children: .combine)
                                .accessibilityLabel(Text("No results found for \(searchQuery)"))
                            } else {
                                ForEach(suggestions) { book in
                                    NavigationLink(value: book) {
                                        HStack(spacing: 16) {
                                            Image(book.coverImage)
                                                .resizable()
                                                .aspectRatio(contentMode: .fill)
                                                .frame(width: 45, height: 65)
                                                .clipShape(RoundedRectangle(cornerRadius: 6))
                                                .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 1)
                                            
                                            VStack(alignment: .leading, spacing: 4) {
                                                Text(book.title)
                                                    .font(.headline)
                                                    .foregroundStyle(.nookTextPrimary)
                                                    .lineLimit(1)
                                                Text(book.author)
                                                    .font(.subheadline)
                                                    .foregroundStyle(.nookTextSecondary)
                                                    .lineLimit(1)
                                            }
                                            Spacer()
                                            
                                            Image(systemName: "chevron.right")
                                                .font(.caption)
                                                .foregroundStyle(.nookTextSecondary)
                                        }
                                        .padding(.vertical, 8)
                                        .padding(.horizontal, 24)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                    .accessibilityElement(children: .combine)
                                    .accessibilityLabel(Text("\(book.title) by \(book.author)"))
                                    
                                    Divider()
                                        .background(Color.nookTextSecondary.opacity(0.1))
                                        .padding(.horizontal, 24)
                                }
                            }
                        }
                    }
                }
                .padding(.vertical, 16)
            }
            .background(Color.nookBackground)
            .safeAreaInset(edge: .bottom) {
                Color.clear.frame(height: 90)
            }
        }
        .searchable(text: $searchQuery)
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SearchView()
            .environment(BookStore())
    }
}
