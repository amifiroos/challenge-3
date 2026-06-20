//
//  LibraryView.swift
//  challenge-3
//

import SwiftUI

struct LibraryView: View {
    @Bindable var store: BookStore
    @State private var libraryTab: Int = 0 // 0 = Current Read, 1 = To Be Read
    
    var body: some View {
        VStack(spacing: 0) {
            // Segmented Picker
            Picker("Library Tab", selection: $libraryTab) {
                Text("Current Read").tag(0)
                Text("To Be Read").tag(1)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            .background(Color.nookBackground)
            
            // List Content
            ScrollView {
                VStack(spacing: 16) {
                    if libraryTab == 0 {
                        // Current Read list
                        let currentBooks = store.currentlyReadingBooks
                        if currentBooks.isEmpty {
                            EmptyLibraryState(
                                icon: "book.fill",
                                title: "No Current Reads",
                                subtitle: "You are not reading any books right now. Browse recommendations or search for books to start!"
                            )
                        } else {
                            ForEach(currentBooks) { book in
                                NavigationLink(value: book) {
                                    CurrentBookCard(book: book)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                    } else {
                        // To Be Read list
                        let futureBooks = store.toBeReadBooks
                        if futureBooks.isEmpty {
                            EmptyLibraryState(
                                icon: "bookmark.fill",
                                title: "Wishlist is Empty",
                                subtitle: "Save books to your 'To Be Read' wishlist from the book detail page."
                            )
                        } else {
                            ForEach(futureBooks) { book in
                                NavigationLink(value: book) {
                                    ToBeReadBookCard(book: book, store: store)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 20)
            }
            .background(Color.nookBackground)
        }
        .navigationTitle("Library")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Current Read card layout
struct CurrentBookCard: View {
    let book: Book
    
    var body: some View {
        HStack(spacing: 16) {
            Image(book.coverImage)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 70, height: 100)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(color: Color.black.opacity(0.12), radius: 4, x: 0, y: 2)
            
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(book.title)
                            .font(.headline)
                            .foregroundStyle(.nookTextPrimary)
                            .lineLimit(1)
                        
                        Text(book.author)
                            .font(.subheadline)
                            .foregroundStyle(.nookTextSecondary)
                    }
                    Spacer()
                    
                    Text("\(Int(book.progress * 100))%")
                        .font(.subheadline.bold())
                        .foregroundStyle(.nookAccent)
                }
                
                // Progress Bar
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.nookTextSecondary.opacity(0.15))
                            .frame(height: 6)
                        
                        Capsule()
                            .fill(Color.nookAccent)
                            .frame(width: geo.size.width * CGFloat(book.progress), height: 6)
                    }
                }
                .frame(height: 6)
                
                HStack {
                    Text("\(book.currentPage) / \(book.pages) pages")
                        .font(.caption)
                        .foregroundStyle(.nookTextSecondary)
                    Spacer()
                    Text("\(book.pages - book.currentPage) pages left")
                        .font(.caption)
                        .foregroundStyle(.nookTextSecondary)
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.nookCard)
                .shadow(color: Color.black.opacity(0.03), radius: 6, x: 0, y: 3)
        )
    }
}

// To Be Read card layout
struct ToBeReadBookCard: View {
    let book: Book
    let store: BookStore
    
    var body: some View {
        HStack(spacing: 16) {
            Image(book.coverImage)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 70, height: 100)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(color: Color.black.opacity(0.12), radius: 4, x: 0, y: 2)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(book.title)
                    .font(.headline)
                    .foregroundStyle(.nookTextPrimary)
                    .lineLimit(1)
                
                Text(book.author)
                    .font(.subheadline)
                    .foregroundStyle(.nookTextSecondary)
                
                Spacer()
                
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.caption)
                            .foregroundStyle(.orange)
                        Text(String(format: "%.1f", book.rating))
                            .font(.caption.bold())
                            .foregroundStyle(.nookTextPrimary)
                    }
                    
                    Spacer()
                    
                    // Quick Action button to mark currently reading
                    Button(action: {
                        withAnimation {
                            store.toggleCurrentlyReading(for: book)
                        }
                    }) {
                        Text("Start Reading")
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Capsule().fill(Color.nookAccent))
                    }
                    .buttonStyle(BorderlessButtonStyle())
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.nookCard)
                .shadow(color: Color.black.opacity(0.03), radius: 6, x: 0, y: 3)
        )
    }
}

// Empty State helper view
struct EmptyLibraryState: View {
    let icon: String
    let title: String
    let subtitle: String
    @ScaledMetric(relativeTo: .largeTitle) private var iconSize: CGFloat = 50
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer(minLength: 40)
            Image(systemName: icon)
                .font(.system(size: iconSize))
                .foregroundStyle(.nookTextSecondary.opacity(0.25))
            
            Text(title)
                .font(.headline)
                .foregroundStyle(.nookTextPrimary)
            
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.nookTextSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }
}

#Preview {
    NavigationStack {
        LibraryView(store: BookStore())
    }
}
