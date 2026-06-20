//
//  CategoryBooksView.swift
//  challenge-3
//

import SwiftUI

struct CategoryBooksView: View {
    let categoryName: String
    @Bindable var store: BookStore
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
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        ForEach(filteredBooks) { book in
                            NavigationLink(value: book) {
                                VStack(alignment: .leading, spacing: 8) {
                                    Image(book.coverImage)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(height: 240)
                                        .frame(maxWidth: .infinity)
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                        .shadow(color: Color.black.opacity(0.15), radius: 6, x: 0, y: 4)
                                    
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
                                            .font(.caption)
                                            .foregroundStyle(.orange)
                                        Text(String(format: "%.1f", book.rating))
                                            .font(.caption.bold())
                                            .foregroundStyle(.nookTextPrimary)
                                    }
                                }
                                .padding(8)
                                .background(Color.nookCard)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .shadow(color: Color.black.opacity(0.02), radius: 6, x: 0, y: 3)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal, 24)
                }
            }
            .padding(.vertical, 20)
        }
        .background(Color.nookBackground)
        .navigationTitle(categoryName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        CategoryBooksView(categoryName: "Literature", store: BookStore())
    }
}
