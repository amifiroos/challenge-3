//
//  BookDetailView.swift
//  challenge-3
//

import SwiftUI

struct BookDetailView: View {
    let book: Book
    @Bindable var store: BookStore
    @Environment(\.dismiss) var dismiss
    
    @State private var showingReader = false
    @State private var isSynopsisExpanded = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Book Cover
                Image(book.coverImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 6)
                    .padding(.top, 16)
                
                // Title and Author
                VStack(spacing: 6) {
                    Text(book.title)
                        .font(.title2.bold())
                        .foregroundStyle(.nookTextPrimary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                    
                    Text(book.author)
                        .font(.headline)
                        .foregroundStyle(.nookTextSecondary)
                }
                
                // Stats Row: Rating, Pages, Genre
                HStack(spacing: 0) {
                    // Rating
                    VStack(spacing: 6) {
                        Text(String(format: "%.1f", book.rating))
                            .font(.headline.bold())
                            .foregroundStyle(.nookTextPrimary)
                        Text("Rating")
                            .font(.caption)
                            .foregroundStyle(.nookTextSecondary)
                    }
                    .frame(maxWidth: .infinity)
                    
                    Divider()
                        .frame(height: 32)
                        .background(Color.nookTextSecondary.opacity(0.3))
                    
                    // Pages
                    VStack(spacing: 6) {
                        Text("\(book.pages)")
                            .font(.headline.bold())
                            .foregroundStyle(.nookTextPrimary)
                        Text("Pages")
                            .font(.caption)
                            .foregroundStyle(.nookTextSecondary)
                    }
                    .frame(maxWidth: .infinity)
                    
                    Divider()
                        .frame(height: 32)
                        .background(Color.nookTextSecondary.opacity(0.3))
                    
                    // Genre
                    VStack(spacing: 6) {
                        Text(book.genre)
                            .font(.headline.bold())
                            .foregroundStyle(.nookTextPrimary)
                        Text("Genre")
                            .font(.caption)
                            .foregroundStyle(.nookTextSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.nookCard)
                        .shadow(color: Color.black.opacity(0.02), radius: 6, x: 0, y: 3)
                )
                .padding(.horizontal, 24)
                
                // Action Buttons
                VStack(spacing: 12) {
                    // Read Now Button
                    Button(action: {
                        // Mark as currently reading if not already
                        if !book.isCurrentlyReading {
                            store.toggleCurrentlyReading(for: book)
                        }
                        showingReader = true
                    }) {
                        HStack {
                            Image(systemName: "book.fill")
                            Text("Read Now")
                        }
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.nookAccent)
                        )
                        .shadow(color: Color.nookAccent.opacity(0.3), radius: 6, x: 0, y: 3)
                    }
                    
                    // Save to wishlist button
                    Button(action: {
                        withAnimation {
                            if book.isToBeRead {
                                store.toggleToBeRead(for: book)
                            } else {
                                store.toggleToBeRead(for: book)
                            }
                        }
                    }) {
                        HStack {
                            Image(systemName: book.isToBeRead ? "bookmark.fill" : "bookmark")
                            Text(book.isToBeRead ? "Saved To Be Read" : "Save To Be Read")
                        }
                        .font(.headline)
                        .foregroundStyle(book.isToBeRead ? .nookAccent : .nookTextPrimary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(book.isToBeRead ? Color.nookAccent.opacity(0.12) : Color.nookTextSecondary.opacity(0.15))
                        )
                    }
                }
                .padding(.horizontal, 24)
                
                // Synopsis Section
                VStack(alignment: .leading, spacing: 12) {
                    Text("Synopsis")
                        .font(.title3.bold())
                        .foregroundStyle(.nookTextPrimary)
                    
                    Text(book.synopsis)
                        .font(.body)
                        .foregroundStyle(.nookTextSecondary)
                        .lineSpacing(4)
                        .lineLimit(isSynopsisExpanded ? nil : 4)
                    
                    Button(action: {
                        withAnimation(.easeInOut) {
                            isSynopsisExpanded.toggle()
                        }
                    }) {
                        Text(isSynopsisExpanded ? "Read Less" : "Read More")
                            .font(.subheadline.bold())
                            .foregroundStyle(.nookAccent)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
        .background(Color.nookBackground)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                // Native HIG share sheet via ShareLink
                ShareLink(item: URL(string: "https://nookapp.example.com/books/\(book.id.uuidString)")!,
                          subject: Text("Check out this book!"),
                          message: Text("I highly recommend reading '\(book.title)' by \(book.author) on Nook!")) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundStyle(.nookAccent)
                }
            }
        }
        .fullScreenCover(isPresented: $showingReader) {
            ReaderView(book: book, store: store)
        }
    }
}

#Preview {
    NavigationStack {
        BookDetailView(book: Book.sampleBooks[0], store: BookStore())
    }
}
