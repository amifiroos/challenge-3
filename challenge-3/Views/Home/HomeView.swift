//
//  HomeView.swift
//  challenge-3
//

import SwiftUI

struct BookCategory: Identifiable {
    var id: String { name }
    let name: String
    let imageName: String
}

struct HomeView: View {
    @Environment(BookStore.self) private var store
    
    @State private var selectedGoalType: GoalType?
    
    private let categories = [
        BookCategory(name: "Romance", imageName: "romance"),
        BookCategory(name: "Literature", imageName: "literature"),
        BookCategory(name: "Fantasy", imageName: "fantasy"),
        BookCategory(name: "Sci-Fiction", imageName: "sci-fi")
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                GoalsSection(selectedGoalType: $selectedGoalType)
                
                ContinueReadingSection()
                
                RecommendationsSection()
                
                BrowseCategoriesSection(categories: categories)
            }
            .padding(.vertical, 20)
        }
        .background(Color.nookBackground)
        .safeAreaInset(edge: .bottom) {
            Color.clear.frame(height: 90)
        }
        .sheet(item: $selectedGoalType) { goalType in
            GoalSettingsView(type: goalType)
                .presentationDetents([.medium])
        }
    }
}

// MARK: - Subviews

private struct GoalsSection: View {
    @Environment(BookStore.self) private var store
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    
    @Binding var selectedGoalType: GoalType?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Reading Goals")
                .font(.title2.bold())
                .foregroundStyle(.nookTextPrimary)
            
            let layout = dynamicTypeSize.isAccessibilitySize ? AnyLayout(VStackLayout(spacing: 16)) : AnyLayout(HStackLayout(spacing: 16))
            
            layout {
                // Daily Goal Card
                Button(action: {
                    selectedGoalType = .daily
                }) {
                    GoalCard(
                        title: "Daily Goal",
                        value: "\(store.todayMinutesRead)",
                        target: "/ \(store.dailyReadingGoal) minutes",
                        systemImage: "timer",
                        progress: Double(store.todayMinutesRead) / Double(store.dailyReadingGoal)
                    )
                    .frame(maxHeight: .infinity)
                }
                .buttonStyle(PlainButtonStyle())
                
                // Yearly Goal Card
                Button(action: {
                    selectedGoalType = .yearly
                }) {
                    GoalCard(
                        title: "Yearly Goal",
                        value: "\(store.yearlyBooksRead)",
                        target: "/ \(store.yearlyReadingGoal) books",
                        systemImage: "books.vertical.fill",
                        progress: Double(store.yearlyBooksRead) / Double(store.yearlyReadingGoal)
                    )
                    .frame(maxHeight: .infinity)
                }
                .buttonStyle(PlainButtonStyle())
            }
            // Enforce equal height when laid out horizontally
            .fixedSize(horizontal: false, vertical: !dynamicTypeSize.isAccessibilitySize)
        }
        .padding(.horizontal, 24)
    }
}

private struct ContinueReadingSection: View {
    @Environment(BookStore.self) private var store
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    
    var body: some View {
        if let activeBook = store.currentlyReadingBooks.first {
            VStack(alignment: .leading, spacing: 14) {
                Text("Continue Reading")
                    .font(.title2.bold())
                    .foregroundStyle(.nookTextPrimary)
                
                NavigationLink(value: activeBook) {
                    let cardLayout = dynamicTypeSize.isAccessibilitySize ? AnyLayout(VStackLayout(alignment: .leading, spacing: 16)) : AnyLayout(HStackLayout(spacing: 16))
                    
                    cardLayout {
                        // Cover
                        Image(activeBook.coverImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 80, height: 120)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .shadow(color: Color.black.opacity(0.2), radius: 6, x: 0, y: 3)
                        
                        VStack(alignment: .leading, spacing: 0) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(activeBook.title)
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                    .lineLimit(2)
                                Text(activeBook.author)
                                    .font(.headline)
                                    .foregroundStyle(.white.opacity(0.8))
                            }
                            
                            Spacer(minLength: 16)
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text("\(Int(activeBook.progress * 100))% completed")
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                
                                // Reusable progress bar
                                NookProgressBar(progress: activeBook.progress, height: 6, trackColor: .white)
                            }
                        }
                    }
                    .padding(20)
                    .background(
                        GeometryReader { geo in
                            ZStack {
                                Image(activeBook.coverImage)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: geo.size.width, height: geo.size.height)
                                    .scaleEffect(1.2)
                                    .blur(radius: 14)
                                    .clipped()
                                
                                Color.black.opacity(0.5)
                            }
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    )
                    .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
                }
                .buttonStyle(PlainButtonStyle())
                .accessibilityElement(children: .combine)
                .accessibilityLabel(Text("Continue reading \(activeBook.title) by \(activeBook.author), \(Int(activeBook.progress * 100)) percent completed"))
                .accessibilityHint(Text("Double tap to open in reader."))
            }
            .padding(.horizontal, 24)
        }
    }
}

private struct RecommendationsSection: View {
    @Environment(BookStore.self) private var store
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                NavigationLink(value: "All Recommendations") {
                    HStack(spacing: 6) {
                        Text("Recommendation")
                            .font(.title2.bold())
                            .foregroundStyle(.nookTextPrimary)
                        Image(systemName: "chevron.right")
                            .font(.subheadline.bold())
                            .foregroundStyle(.nookAccent)
                    }
                }
                .buttonStyle(PlainButtonStyle())
                
                Spacer()
            }
            .padding(.horizontal, 24)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(store.books) { book in
                        NavigationLink(value: book) {
                            VStack(alignment: .leading, spacing: 8) {
                                Image(book.coverImage)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 120, height: 180)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                    .shadow(color: Color.black.opacity(0.15), radius: 6, x: 0, y: 4)
                                
                                Text(book.title)
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.nookTextPrimary)
                                    .lineLimit(1)
                                    .frame(width: 120, alignment: .leading)
                                
                                Text(book.author)
                                    .font(.caption)
                                    .foregroundStyle(.nookTextSecondary)
                                    .lineLimit(1)
                                    .frame(width: 120, alignment: .leading)
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel(Text("\(book.title) by \(book.author)"))
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 6)
            }
        }
    }
}

private struct BrowseCategoriesSection: View {
    let categories: [BookCategory]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                NavigationLink(value: "categories_list") {
                    HStack(spacing: 6) {
                        Text("Browse Categories")
                            .font(.title2.bold())
                            .foregroundStyle(.nookTextPrimary)
                        Image(systemName: "chevron.right")
                            .font(.subheadline.bold())
                            .foregroundStyle(.nookAccent)
                    }
                }
                .buttonStyle(PlainButtonStyle())
                
                Spacer()
            }
            .padding(.horizontal, 24)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(categories) { cat in
                        NavigationLink(value: cat.name) {
                            ZStack(alignment: .bottomLeading) {
                                Image(cat.imageName)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 150, height: 110)
                                    .clipped()
                                    .overlay {
                                        LinearGradient(
                                            colors: [.black.opacity(0.2), .black.opacity(0.8)],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    }
                                
                                Text(cat.name)
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                    .padding(16)
                            }
                            .frame(width: 150, height: 110)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .shadow(color: Color.black.opacity(0.06), radius: 6, x: 0, y: 3)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel(Text("Category \(cat.name)"))
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 6)
            }
        }
    }
}

// Goal Card Subview
struct GoalCard: View {
    let title: String
    let value: String
    let target: String
    let systemImage: String
    let progress: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Image(systemName: systemImage)
                    .font(.body)
                    .foregroundStyle(.nookAccent)
                    .frame(width: 36, height: 36)
                    .background(Circle().fill(Color.nookAccent.opacity(0.15)))
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.nookTextSecondary)
                
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text(value)
                        .font(.largeTitle.bold().width(.condensed))
                        .foregroundStyle(.nookTextPrimary)
                    
                    Text(target)
                        .font(.caption)
                        .foregroundStyle(.nookTextSecondary)
                }
            }
            .frame(maxHeight: .infinity, alignment: .leading)
            
            // Reusable progress bar
            NookProgressBar(progress: progress, height: 4)
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.nookCard)
                .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel(Text("\(title). Progress is \(value) \(target). \(Int(min(1.0, max(0.0, progress)) * 100)) percent completed."))
        .accessibilityHint(Text("Double tap to adjust this goal."))
    }
}

#Preview {
    NavigationStack {
        HomeView()
            .environment(BookStore())
    }
}
