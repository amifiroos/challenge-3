//
//  HomeView.swift
//  challenge-3
//

import SwiftUI

struct BookCategory: Identifiable {
    var id: String { name }
    let name: String
    let icon: String
    let gradient: LinearGradient
}

struct HomeView: View {
    @Environment(BookStore.self) private var store
    
    @State private var selectedGoalType: GoalType?
    
    private let categories = [
        BookCategory(name: "Romance", icon: "heart.fill", gradient: LinearGradient(colors: [Color.pink.opacity(0.8), Color.orange.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing)),
        BookCategory(name: "Literature", icon: "book.closed.fill", gradient: LinearGradient(colors: [Color.brown.opacity(0.8), Color.yellow.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing)),
        BookCategory(name: "Fantasy", icon: "sparkles", gradient: LinearGradient(colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing)),
        BookCategory(name: "Sci-Fiction", icon: "globe.desk.fill", gradient: LinearGradient(colors: [Color.cyan.opacity(0.8), Color.teal.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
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
                            .frame(width: 60, height: 90)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(activeBook.title)
                                        .font(.headline)
                                        .foregroundStyle(.nookTextPrimary)
                                        .lineLimit(1)
                                    Text(activeBook.author)
                                        .font(.subheadline)
                                        .foregroundStyle(.nookTextSecondary)
                                }
                                Spacer()
                                Text("\(Int(activeBook.progress * 100))%")
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.nookAccent)
                            }
                            
                            // Reusable progress bar
                            NookProgressBar(progress: activeBook.progress, height: 6)
                            
                            Text("\(activeBook.pages - activeBook.currentPage) pages left")
                                .font(.caption)
                                .foregroundStyle(.nookTextSecondary)
                        }
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.nookCard)
                            .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 4)
                    )
                }
                .buttonStyle(PlainButtonStyle())
                .accessibilityElement(children: .combine)
                .accessibilityLabel(Text("Continue reading \(activeBook.title) by \(activeBook.author), \(Int(activeBook.progress * 100)) percent completed, \(activeBook.pages - activeBook.currentPage) pages left"))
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
                            HStack {
                                VStack(alignment: .leading, spacing: 12) {
                                    Image(systemName: cat.icon)
                                        .font(.title3)
                                        .foregroundStyle(.white)
                                        .frame(width: 36, height: 36)
                                        .background(Circle().fill(Color.white.opacity(0.2)))
                                    
                                    Text(cat.name)
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                }
                                Spacer()
                            }
                            .padding(16)
                            .frame(width: 150, height: 110)
                            .background(cat.gradient)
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
