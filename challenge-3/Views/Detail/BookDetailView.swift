//
//  BookDetailView.swift
//  challenge-3
//

import SwiftUI

struct BookDetailView: View {
    let book: Book
    @Environment(BookStore.self) private var store
    
    @State private var showingReader = false
    @State private var isSynopsisExpanded = false
    
    // Toast pop-up states
    @State private var showSavedToast = false
    @State private var showWarningToast = false
    @State private var toastId = UUID()
    
    private var currentBook: Book {
        store.books.first(where: { $0.id == book.id }) ?? book
    }
    
    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 24) {
                    BookHeaderSection(book: currentBook)
                    
                    BookStatsRow(book: currentBook)
                    
                    BookActionButtons(
                        book: currentBook,
                        showingReader: $showingReader,
                        onShowSaved: {
                            triggerSavedToast()
                        },
                        onAlreadyRead: {
                            triggerWarningToast()
                        }
                    )
                    
                    BookSynopsisSection(book: currentBook, isExpanded: $isSynopsisExpanded)
                }
            }
            .background(Color.nookBackground)
            
            // Pop-up Toast overlays
            if showSavedToast {
                toastView(
                    title: "Saved to Library",
                    message: "'\(currentBook.title)' added to To Be Read.",
                    systemImage: "bookmark.fill",
                    color: .nookAccent
                )
            }
            
            if showWarningToast {
                toastView(
                    title: "Already in Progress",
                    message: "This book has already been started or read.",
                    systemImage: "exclamationmark.circle.fill",
                    color: .orange
                )
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                // Native HIG share sheet via ShareLink
                ShareLink(
                    item: URL(string: "https://nookapp.example.com/books/\(currentBook.id.uuidString)")!,
                    subject: Text("Check out this book!"),
                    message: Text("I highly recommend reading '\(currentBook.title)' by \(currentBook.author) on Nook!")
                ) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundStyle(.nookAccent)
                }
                .accessibilityLabel(Text("Share book info"))
            }
        }
        .fullScreenCover(isPresented: $showingReader) {
            ReaderView(book: currentBook)
        }
    }
    
    private func triggerSavedToast() {
        showWarningToast = false
        let currentId = UUID()
        toastId = currentId
        withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
            showSavedToast = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            if toastId == currentId {
                withAnimation(.easeInOut(duration: 0.3)) {
                    showSavedToast = false
                }
            }
        }
    }
    
    private func triggerWarningToast() {
        showSavedToast = false
        let currentId = UUID()
        toastId = currentId
        withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
            showWarningToast = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            if toastId == currentId {
                withAnimation(.easeInOut(duration: 0.3)) {
                    showWarningToast = false
                }
            }
        }
    }
    
    private func toastView(title: String, message: String, systemImage: String, color: Color) -> some View {
        ZStack {
            // Screen-wide dim backdrop overlay
            Color.black.opacity(0.15)
                .ignoresSafeArea()
                .transition(.opacity)
            
            VStack(spacing: 16) {
                Image(systemName: systemImage)
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .padding(16)
                    .background(Circle().fill(color))
                    .shadow(color: color.opacity(0.3), radius: 8, x: 0, y: 4)
                
                VStack(spacing: 6) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.nookTextPrimary)
                        .multilineTextAlignment(.center)
                    
                    Text(message)
                        .font(.subheadline)
                        .foregroundStyle(.nookTextSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 16)
                }
            }
            .padding(.vertical, 24)
            .padding(.horizontal, 24)
            .frame(width: 280)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(.ultraThinMaterial)
                    .shadow(color: Color.black.opacity(0.15), radius: 20, x: 0, y: 10)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(color.opacity(0.25), lineWidth: 1.5)
            )
            .transition(.scale(scale: 0.9).combined(with: .opacity))
        }
        .ignoresSafeArea()
    }
}

// MARK: - Subviews

private struct BookHeaderSection: View {
    let book: Book
    
    var body: some View {
        VStack(spacing: 24) {
            // Book Cover
            Image(book.coverImage)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(height: 300)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 6)
                .padding(.top, 16)
                .accessibilityLabel(Text("\(book.title) cover art"))
            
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
        }
        .accessibilityElement(children: .combine)
    }
}

private struct BookStatsRow: View {
    let book: Book
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    
    var body: some View {
        let rowLayout = dynamicTypeSize.isAccessibilitySize ? AnyLayout(VStackLayout(spacing: 12)) : AnyLayout(HStackLayout(spacing: 0))
        
        rowLayout {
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
            .accessibilityElement(children: .combine)
            .accessibilityLabel(Text("Rating: \(String(format: "%.1f", book.rating)) stars"))
            
            if !dynamicTypeSize.isAccessibilitySize {
                Divider()
                    .frame(height: 32)
                    .background(Color.nookTextSecondary.opacity(0.3))
            }
            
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
            .accessibilityElement(children: .combine)
            .accessibilityLabel(Text("Length: \(book.pages) pages"))
            
            if !dynamicTypeSize.isAccessibilitySize {
                Divider()
                    .frame(height: 32)
                    .background(Color.nookTextSecondary.opacity(0.3))
            }
            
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
            .accessibilityElement(children: .combine)
            .accessibilityLabel(Text("Genre: \(book.genre)"))
        }
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.nookCard)
                .shadow(color: Color.black.opacity(0.02), radius: 6, x: 0, y: 3)
        )
        .padding(.horizontal, 24)
    }
}

private struct BookActionButtons: View {
    let book: Book
    @Environment(BookStore.self) private var store
    @Binding var showingReader: Bool
    var onShowSaved: (() -> Void)? = nil
    var onAlreadyRead: (() -> Void)? = nil
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    
    var body: some View {
        let actionsLayout = dynamicTypeSize.isAccessibilitySize ? AnyLayout(VStackLayout(spacing: 12)) : AnyLayout(VStackLayout(spacing: 12)) // keeping it stacked as per design but wrapping items if necessary
        
        actionsLayout {
            // Read Now Button
            Button(action: {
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
            .accessibilityLabel(Text("Read \(book.title) now"))
            
            // Save to wishlist button
            Button(action: {
                if book.isToBeRead {
                    // Toggling off / removing is always allowed
                    withAnimation {
                        store.toggleToBeRead(for: book)
                    }
                } else {
                    // Check if it has been read before
                    let hasBeenRead = book.progress > 0 || book.isCurrentlyReading || book.currentPage > 0
                    if hasBeenRead {
                        onAlreadyRead?()
                    } else {
                        withAnimation {
                            store.toggleToBeRead(for: book)
                        }
                        onShowSaved?()
                    }
                }
            }) {
                HStack {
                    Image(systemName: book.isToBeRead ? "bookmark.fill" : "bookmark")
                    Text(book.isToBeRead ? "Saved To Be Read" : "Save To Be Read")
                }
                .font(.headline)
                .foregroundStyle(
                    book.isToBeRead ? .nookAccent :
                    (book.progress > 0 || book.isCurrentlyReading || book.currentPage > 0 ? .nookTextSecondary.opacity(0.4) : .nookTextPrimary)
                )
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(
                            book.isToBeRead ? Color.nookAccent.opacity(0.12) :
                            (book.progress > 0 || book.isCurrentlyReading || book.currentPage > 0 ? Color.nookTextSecondary.opacity(0.05) : Color.nookTextSecondary.opacity(0.15))
                        )
                )
            }
            .accessibilityLabel(Text(book.isToBeRead ? "Remove \(book.title) from saved list" : "Save \(book.title) to read list"))
        }
        .padding(.horizontal, 24)
    }
}

private struct BookSynopsisSection: View {
    let book: Book
    @Binding var isExpanded: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Synopsis")
                .font(.title3.bold())
                .foregroundStyle(.nookTextPrimary)
            
            Text(book.synopsis)
                .font(.body)
                .foregroundStyle(.nookTextSecondary)
                .lineSpacing(4)
                .lineLimit(isExpanded ? nil : 4)
            
            Button(action: {
                withAnimation(.easeInOut) {
                    isExpanded.toggle()
                }
            }) {
                Text(isExpanded ? "Read Less" : "Read More")
                    .font(.subheadline.bold())
                    .foregroundStyle(.nookAccent)
            }
            .accessibilityLabel(Text(isExpanded ? "Read less synopsis" : "Read more synopsis"))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 24)
        .padding(.bottom, 40)
    }
}

#Preview {
    NavigationStack {
        BookDetailView(book: Book.sampleBooks[0])
            .environment(BookStore())
    }
}
