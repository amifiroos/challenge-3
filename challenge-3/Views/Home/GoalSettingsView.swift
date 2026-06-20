//
//  GoalSettingsView.swift
//  challenge-3
//

import SwiftUI

enum GoalType: String, Identifiable {
    case daily
    case yearly
    var id: String { self.rawValue }
}

struct GoalSettingsView: View {
    let type: GoalType
    @Environment(BookStore.self) private var store
    @Environment(\.dismiss) var dismiss
    
    @State private var isAdjusting: Bool = false
    @State private var tempValue: Int = 0
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.nookBackground
                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Spacer()
                    
                    // Header Text
                    Text(type == .daily ? "Your daily goal is" : "Your yearly goal is")
                        .font(.headline)
                        .foregroundStyle(.nookTextSecondary)
                    
                    // Goal Number
                    Text("\(currentValue)")
                        .font(.system(size: 80, weight: .bold, design: .rounded))
                        .foregroundStyle(.nookTextPrimary)
                        .accessibilityLabel(Text("\(currentValue) \(type == .daily ? "minutes" : "books")"))
                    
                    // Description
                    if type == .daily {
                        let remaining = max(0, currentValue - store.todayMinutesRead)
                        VStack(spacing: 4) {
                            Text("You have read for **\(store.todayMinutesRead) minutes**")
                            if remaining > 0 {
                                Text("**\(remaining) minutes** to go!")
                                    .foregroundStyle(.nookAccent)
                            } else {
                                Text("Goal completed! 🎉")
                                    .foregroundStyle(.green)
                            }
                        }
                        .font(.body)
                        .foregroundStyle(.nookTextPrimary)
                    } else {
                        let remaining = max(0, currentValue - store.yearlyBooksRead)
                        VStack(spacing: 4) {
                            Text("You have read **\(store.yearlyBooksRead) books**")
                            if remaining > 0 {
                                Text("**\(remaining) more** books to go!")
                                    .foregroundStyle(.nookAccent)
                            } else {
                                Text("Goal completed! 🎉")
                                    .foregroundStyle(.green)
                            }
                        }
                        .font(.body)
                        .foregroundStyle(.nookTextPrimary)
                    }
                    
                    Spacer()
                    
                    // Adjust Goal Button
                    Button(action: {
                        tempValue = currentValue
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                            isAdjusting = true
                        }
                    }) {
                        Text("Adjust Goal")
                            .font(.headline)
                            .foregroundStyle(.nookTextPrimary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                Capsule()
                                    .fill(Color.nookTextSecondary.opacity(0.15))
                            )
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                    .accessibilityHint(Text("Opens settings panel to increase or decrease target limit."))
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button(action: { dismiss() }) {
                            Image(systemName: "xmark.circle.fill")
                                .symbolRenderingMode(.hierarchical)
                                .foregroundStyle(Color.nookTextSecondary)
                                .font(.title3)
                        }
                        .accessibilityLabel(Text("Close"))
                    }
                }
                
                // Adjustment Bottom Panel
                if isAdjusting {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation { isAdjusting = false }
                        }
                    
                    VStack {
                        Spacer()
                        
                        VStack(spacing: 20) {
                            // Panel Header
                            HStack {
                                Text(type == .daily ? "Daily Goal" : "Yearly Goal")
                                    .font(.headline)
                                    .foregroundStyle(.nookTextPrimary)
                                Spacer()
                                Button(action: {
                                    withAnimation { isAdjusting = false }
                                }) {
                                    Image(systemName: "xmark")
                                        .foregroundStyle(.nookTextSecondary)
                                        .font(.headline)
                                }
                                .accessibilityLabel(Text("Close settings"))
                            }
                            .padding(.horizontal, 24)
                            .padding(.top, 20)
                            
                            // Adjuster Buttons
                            HStack(spacing: 40) {
                                Button(action: {
                                    let step = type == .daily ? 5 : 1
                                    if tempValue - step >= 1 {
                                        tempValue -= step
                                    } else {
                                        tempValue = 1
                                    }
                                }) {
                                    Image(systemName: "minus")
                                        .font(.title2.bold())
                                        .foregroundStyle(.nookTextPrimary)
                                        .frame(width: 44, height: 44)
                                        .background(Circle().fill(Color.nookBackground))
                                }
                                .accessibilityLabel(Text(type == .daily ? "Decrease goal by 5 minutes" : "Decrease goal by 1 book"))
                                
                                Text("\(tempValue)")
                                    .font(.system(size: 48, weight: .bold, design: .rounded))
                                    .foregroundStyle(.nookTextPrimary)
                                    .frame(minWidth: 100)
                                    .accessibilityValue(Text("\(tempValue)"))
                                
                                Button(action: {
                                    let maxLimit = type == .daily ? 1440 : 1460
                                    let step = type == .daily ? 5 : 1
                                    if tempValue + step <= maxLimit {
                                        tempValue += step
                                    } else {
                                        tempValue = maxLimit
                                    }
                                }) {
                                    Image(systemName: "plus")
                                        .font(.title2.bold())
                                        .foregroundStyle(.nookTextPrimary)
                                        .frame(width: 44, height: 44)
                                        .background(Circle().fill(Color.nookBackground))
                                }
                                .accessibilityLabel(Text(type == .daily ? "Increase goal by 5 minutes" : "Increase goal by 1 book"))
                            }
                            .padding(.vertical, 10)
                            
                            // Done Button
                            Button(action: {
                                saveValue(tempValue)
                                withAnimation {
                                    isAdjusting = false
                                }
                            }) {
                                Text("Done")
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(Color.nookAccent)
                                    )
                            }
                            .padding(.horizontal, 24)
                            .padding(.bottom, 34)
                        }
                        .background(
                            UnevenRoundedRectangle(topLeadingRadius: 28, topTrailingRadius: 28)
                                .fill(Color.nookCard)
                        )
                        .transition(.move(edge: .bottom))
                    }
                    .ignoresSafeArea()
                }
            }
        }
    }
    
    private var currentValue: Int {
        type == .daily ? store.dailyReadingGoal : store.yearlyReadingGoal
    }
    
    private func saveValue(_ value: Int) {
        if type == .daily {
            store.updateDailyGoal(to: value)
        } else {
            store.updateYearlyGoal(to: value)
        }
    }
}

#Preview {
    GoalSettingsView(type: .daily)
        .environment(BookStore())
}
