//
//  CategoriesView.swift
//  challenge-3
//

import SwiftUI

struct CategoryItem: Identifiable {
    var id: String { name }
    let name: String
    let description: String
    let icon: String
    let gradient: LinearGradient
}

struct CategoriesView: View {
    @Environment(BookStore.self) private var store
    
    private let categories = [
        CategoryItem(name: "Romance", description: "Feel the love in different form", icon: "heart.fill", gradient: LinearGradient(colors: [Color.pink.opacity(0.8), Color.orange.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing)),
        CategoryItem(name: "Literature", description: "Story throughout history", icon: "book.closed.fill", gradient: LinearGradient(colors: [Color.brown.opacity(0.8), Color.yellow.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing)),
        CategoryItem(name: "Fantasy", description: "Explore the world of dream", icon: "sparkles", gradient: LinearGradient(colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing)),
        CategoryItem(name: "Sci-Fiction", description: "Beyond Tomorrow", icon: "globe.desk.fill", gradient: LinearGradient(colors: [Color.cyan.opacity(0.8), Color.teal.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(categories) { cat in
                    NavigationLink(value: cat.name) {
                        HStack {
                            VStack(alignment: .leading, spacing: 10) {
                                Text(cat.name)
                                    .font(.title3.bold())
                                    .foregroundStyle(.white)
                                
                                Text(cat.description)
                                    .font(.subheadline)
                                    .foregroundStyle(.white.opacity(0.8))
                            }
                            Spacer()
                            Image(systemName: cat.icon)
                                .font(.title)
                                .foregroundStyle(.white.opacity(0.3))
                        }
                        .padding(24)
                        .frame(height: 120)
                        .background(cat.gradient)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 3)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel(Text("\(cat.name) category. \(cat.description)"))
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
            // Extra bottom safe area padding to avoid floating tab bar overlap
            .safeAreaInset(edge: .bottom) {
                Color.clear.frame(height: 90)
            }
        }
        .background(Color.nookBackground)
        .navigationTitle("Categories")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        CategoriesView()
            .environment(BookStore())
    }
}
