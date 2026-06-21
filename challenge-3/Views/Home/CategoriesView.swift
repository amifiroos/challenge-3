//
//  CategoriesView.swift
//  challenge-3
//

import SwiftUI

struct CategoryItem: Identifiable {
    var id: String { name }
    let name: String
    let description: String
    let imageName: String
}

struct CategoriesView: View {
    @Environment(BookStore.self) private var store
    
    private let categories = [
        CategoryItem(name: "Romance", description: "Feel the love in different form", imageName: "romance"),
        CategoryItem(name: "Literature", description: "Story throughout history", imageName: "literature"),
        CategoryItem(name: "Fantasy", description: "Explore the world of dream", imageName: "fantasy"),
        CategoryItem(name: "Sci-Fiction", description: "Beyond Tomorrow", imageName: "sci-fi")
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(categories) { cat in
                    NavigationLink(value: cat.name) {
                        ZStack(alignment: .bottomLeading) {
                            Image(cat.imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(minWidth: 0, maxWidth: .infinity)
                                .frame(height: 140)
                                .clipped()
                                .overlay {
                                    LinearGradient(
                                        colors: [.black.opacity(0.2), .black.opacity(0.8)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(cat.name)
                                    .font(.title3.bold())
                                    .foregroundStyle(.white)
                                
                                Text(cat.description)
                                    .font(.subheadline)
                                    .foregroundStyle(.white.opacity(0.8))
                            }
                            .padding(20)
                        }
                        .frame(height: 140)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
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
