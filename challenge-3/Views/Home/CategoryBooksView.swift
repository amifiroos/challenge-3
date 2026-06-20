//
//  CategoryBooksView.swift
//  challenge-3
//

import SwiftUI

struct CategoryBooksView: View {
    let categoryName: String
    @Environment(BookStore.self) private var store
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .largeTitle) private var emptyStateIconSize: CGFloat = 50
    
    // Filter books by category
    var filteredBooks: [Book] {
        if categoryName == "All Recommendations" {
            return store.books
        }
        return store.books.filter { $0.genre.lowercased() == categoryName.lowercased() }
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if filteredBooks.isEmpty {
                    VStack(spacing: 12) {
                        Spacer(minLength: 40)
                        Image(systemName: "books.vertical.fill")
                            .font(.system(size: emptyStateIconSize))
                            .foregroundStyle(.nookTextSecondary.opacity(0.3))
                        
                        Text("No Books Found")
                            .font(.headline)
                            .foregroundStyle(.nookTextPrimary)
                        
                        Text("There are no books available in this category yet.")
                            .font(.subheadline)
                            .foregroundStyle(.nookTextSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                } else {
                    let columns = dynamicTypeSize.isAccessibilitySize ? [GridItem(.flexible())] : [GridItem(.flexible()), GridItem(.flexible())]
                    
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(filteredBooks) { book in
                            NavigationLink(value: book) {
                                VStack(alignment: .leading, spacing: 8) {
                                    Image(book.coverImage)
                                        .resizable()
                                        .aspectRatio(2/3, contentMode: .fill)
                                        .frame(maxWidth: .infinity)
                                        .clipped()
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                        .shadow(color: Color.black.opacity(0.12), radius: 4, x: 0, y: 2)
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(book.title)
                                            .font(.subheadline.bold())
                                            .foregroundStyle(.nookTextPrimary)
                                            .lineLimit(1)
                                        
                                        Text(book.author)
                                            .font(.caption)
                                            .foregroundStyle(.nookTextSecondary)
                                            .lineLimit(1)
                                        
                                        HStack(spacing: 4) {
                                            Image(systemName: "star.fill")
                                                .font(.caption2)
                                                .foregroundStyle(.orange)
                                            Text(String(format: "%.1f", book.rating))
                                                .font(.caption2.bold())
                                                .foregroundStyle(.nookTextPrimary)
                                        }
                                        .padding(.top, 2)
                                    }
                                    .padding(.horizontal, 4)
                                    .padding(.bottom, 4)
                                }
                                .padding(12)
                                .background(Color.nookCard)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 4)
                            }
                            .buttonStyle(PlainButtonStyle())
                            .accessibilityElement(children: .combine)
                            .accessibilityLabel(Text("\(book.title) by \(book.author), rating is \(String(format: "%.1f", book.rating)) stars"))
                        }
                    }
                    .padding(.horizontal, 24)
                }
            }
            .padding(.vertical, 20)
        }
        .background(Color.nookBackground)
        .safeAreaInset(edge: .bottom) {
            Color.clear.frame(height: 90)
        }
        .navigationTitle(categoryName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        CategoryBooksView(categoryName: "Literature")
            .environment(BookStore())
    }
}
