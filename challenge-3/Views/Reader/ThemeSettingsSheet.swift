//
//  ThemeSettingsSheet.swift
//  challenge-3
//

import SwiftUI

struct ThemeSettingsSheet: View {
    @Environment(BookStore.self) private var store
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        @Bindable var store = store
        VStack(spacing: 24) {
            // Header
            HStack {
                Text("Themes & Settings")
                    .font(.headline)
                    .foregroundStyle(.nookTextPrimary)
                Spacer()
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill")
                        .symbolRenderingMode(.hierarchical)
                        .foregroundStyle(Color.nookTextSecondary)
                        .font(.title3)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)
            
            Divider()
                .background(Color.nookTextSecondary.opacity(0.2))
                .padding(.horizontal, 24)
            
            // Text Size Slider
            VStack(alignment: .leading, spacing: 12) {
                Text("Text Size")
                    .font(.subheadline)
                    .foregroundStyle(.nookTextSecondary)
                    .padding(.horizontal, 24)
                
                HStack(spacing: 16) {
                    Image(systemName: "textformat.size.smaller")
                        .font(.body)
                        .foregroundStyle(.nookTextPrimary)
                    
                    Slider(value: $store.readerFontSize, in: 12...32, step: 1)
                        .tint(.nookAccent)
                    
                    Image(systemName: "textformat.size.larger")
                        .font(.title3)
                        .foregroundStyle(.nookTextPrimary)
                }
                .padding(.horizontal, 24)
            }
            
            // Font Family Selector
            VStack(alignment: .leading, spacing: 12) {
                Text("Font Style")
                    .font(.subheadline)
                    .foregroundStyle(.nookTextSecondary)
                    .padding(.horizontal, 24)
                
                HStack(spacing: 12) {
                    ForEach(ReaderFont.allCases) { fontStyle in
                        Button(action: {
                            store.readerFont = fontStyle
                        }) {
                            Text(fontStyle.rawValue)
                                .font(fontStyle.font(size: 16))
                                .foregroundStyle(store.readerFont == fontStyle ? .white : .nookTextPrimary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(store.readerFont == fontStyle ? Color.nookAccent : Color.nookTextSecondary.opacity(0.1))
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(store.readerFont == fontStyle ? Color.clear : Color.nookTextSecondary.opacity(0.2), lineWidth: 1)
                                )
                        }
                    }
                }
                .padding(.horizontal, 24)
            }
            
            // Background Theme Selector
            VStack(alignment: .leading, spacing: 12) {
                Text("Theme Background")
                    .font(.subheadline)
                    .foregroundStyle(.nookTextSecondary)
                    .padding(.horizontal, 24)
                
                HStack(spacing: 12) {
                    ForEach(ReaderTheme.allCases) { theme in
                        Button(action: {
                            store.readerTheme = theme
                        }) {
                            VStack(spacing: 6) {
                                // Mini background preview
                                Text("Aa")
                                    .font(.headline)
                                    .foregroundStyle(theme.textColor)
                                    .frame(width: 50, height: 50)
                                    .background(theme.backgroundColor)
                                    .clipShape(Circle())
                                    .overlay(
                                        Circle()
                                            .stroke(store.readerTheme == theme ? Color.nookAccent : Color.nookTextSecondary.opacity(0.2), lineWidth: store.readerTheme == theme ? 3 : 1)
                                    )
                                
                                Text(theme.rawValue)
                                    .font(.caption2)
                                    .foregroundStyle(.nookTextSecondary)
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                }
                .padding(.horizontal, 24)
            }
            .padding(.bottom, 34)
        }
        .background(Color.nookCard)
    }
}

#Preview {
    ThemeSettingsSheet()
        .environment(BookStore())
}
