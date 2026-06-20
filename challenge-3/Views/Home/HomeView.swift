//
//  HomeView.swift
//  challenge-3
//

import SwiftUI

struct HomeView: View {
    @Bindable var store: BookStore
    
    @State private var selectedGoalType: GoalType?
    @State private var showingGoalSheet = false
    
    let categories = [
        (name: "Romance", icon: "heart.fill", gradient: Gradient(colors: [Color.pink.opacity(0.8), Color.orange.opacity(0.6)])),
        (name: "Literature", icon: "book.closed.fill", gradient: Gradient(colors: [Color.brown.opacity(0.8), Color.yellow.opacity(0.6)])),
        (name: "Fantasy", icon: "sparkles", gradient: Gradient(colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.6)])),
        (name: "Sci-Fiction", icon: "globe.desk.fill", gradient: Gradient(colors: [Color.cyan.opacity(0.8), Color.teal.opacity(0.6)]))
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                // Reading Goals Section
                VStack(alignment: .leading, spacing: 14) {
                    Text("Reading Goals")
                        .font(.title2.bold())
                        .foregroundStyle(.nookTextPrimary)
                    
                    HStack(spacing: 16) {
                        // Daily Goal Card
                        Button(action: {
                            selectedGoalType = .daily
                            showingGoalSheet = true
                        }) {
                            GoalCard(
                                title: "Daily Goal",
                                value: "\(store.todayMinutesRead)",
                                target: "/ \(store.dailyReadingGoal) minutes",
                                systemImage: "timer",
                                progress: Double(store.todayMinutesRead) / Double(store.dailyReadingGoal)
                            )
                        }
                        
                        // Yearly Goal Card
                        Button(action: {
                            selectedGoalType = .yearly
                            showingGoalSheet = true
                        }) {
                            GoalCard(
                                title: "Yearly Goal",
                                value: "\(store.yearlyBooksRead)",
                                target: "/ \(store.yearlyReadingGoal) books",
                                systemImage: "books.vertical.fill",
                                progress: Double(store.yearlyBooksRead) / Double(store.yearlyReadingGoal)
                            )
                        }
                    }
                }
                .padding(.horizontal, 24)
                
                // Continue Reading Section
                if let activeBook = store.currentlyReadingBooks.first {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Continue Reading")
                            .font(.title2.bold())
                            .foregroundStyle(.nookTextPrimary)
                        
                        NavigationLink(value: activeBook) {
                            HStack(spacing: 16) {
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
                                    
                                    // Progress Bar
                                    GeometryReader { geo in
                                        ZStack(alignment: .leading) {
                                            Capsule()
                                                .fill(Color.nookTextSecondary.opacity(0.15))
                                                .frame(height: 6)
                                            
                                            Capsule()
                                                .fill(Color.nookAccent)
                                                .frame(width: geo.size.width * CGFloat(activeBook.progress), height: 6)
                                        }
                                    }
                                    .frame(height: 6)
                                    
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
                    }
                    .padding(.horizontal, 24)
                }
                
                // Recommendations Section
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("Recommendation")
                            .font(.title2.bold())
                            .foregroundStyle(.nookTextPrimary)
                        Spacer()
                        
                        NavigationLink(value: "All Recommendations") {
                            Text("See All")
                                .font(.subheadline.bold())
                                .foregroundStyle(.nookAccent)
                        }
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
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 6)
                    }
                }
                
                // Browse Categories Section
                VStack(alignment: .leading, spacing: 14) {
                    Text("Browse Categories")
                        .font(.title2.bold())
                        .foregroundStyle(.nookTextPrimary)
                        .padding(.horizontal, 24)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(categories, id: \.name) { cat in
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
                                .frame(height: 110)
                                .background(
                                    LinearGradient(gradient: cat.gradient, startPoint: .topLeading, endPoint: .bottomTrailing)
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .shadow(color: Color.black.opacity(0.06), radius: 6, x: 0, y: 3)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 32)
                }
            }
            .padding(.vertical, 20)
        }
        .background(Color.nookBackground)
        .sheet(isPresented: $showingGoalSheet) {
            if let goalType = selectedGoalType {
                GoalSettingsView(type: goalType, store: store)
                    .presentationDetents([.medium])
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
            
            // Progress pill outline indicator
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.nookTextSecondary.opacity(0.1))
                        .frame(height: 4)
                    
                    Capsule()
                        .fill(Color.nookAccent)
                        .frame(width: geo.size.width * CGFloat(min(1.0, progress)), height: 4)
                }
            }
            .frame(height: 4)
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.nookCard)
                .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
        )
    }
}

#Preview {
    NavigationStack {
        HomeView(store: BookStore())
    }
}
