//
//  BookStore.swift
//  challenge-3
//

import Foundation
import Observation
import SwiftUI

enum ReaderTheme: String, CaseIterable, Identifiable, Codable {
    case original = "Original"
    case ash = "Ash"
    case sepia = "Sepia"
    case dark = "Dark"
    
    var id: String { self.rawValue }
    
    var backgroundColor: Color {
        switch self {
        case .original:
            return .nookBackground
        case .ash:
            return .readerAshBackground
        case .sepia:
            return .readerSepiaBackground
        case .dark:
            return .readerDarkBackground
        }
    }
    
    var textColor: Color {
        switch self {
        case .original:
            return .nookTextPrimary
        case .ash:
            return .readerAshText
        case .sepia:
            return .readerSepiaText
        case .dark:
            return .readerDarkText
        }
    }
}

enum ReaderFont: String, CaseIterable, Identifiable, Codable {
    case system = "SF Pro"
    case serif = "New York"
    case mono = "SF Mono"
    
    var id: String { self.rawValue }
    
    var fontName: String {
        switch self {
        case .system:
            return "SF Pro"
        case .serif:
            return "New York"
        case .mono:
            return "SF Mono"
        }
    }
    
    func font(size: CGFloat) -> Font {
        switch self {
        case .system:
            return .system(size: size, design: .default)
        case .serif:
            return .system(size: size, design: .serif)
        case .mono:
            return .system(size: size, design: .monospaced)
        }
    }
}

@Observable
class BookStore {
    var books: [Book] = Book.sampleBooks
    var dailyReadingGoal: Int = 45 // minutes
    var yearlyReadingGoal: Int = 24 // books
    
    var todayMinutesRead: Int = 30
    var yearlyBooksRead: Int = 12
    
    // E-reader preference settings
    var readerTheme: ReaderTheme = .original
    var readerFont: ReaderFont = .serif
    var readerFontSize: Double = 18.0
    
    var currentlyReadingBooks: [Book] {
        books.filter { $0.isCurrentlyReading }
    }
    
    var toBeReadBooks: [Book] {
        books.filter { $0.isToBeRead }
    }
    
    func updateDailyGoal(to newGoal: Int) {
        dailyReadingGoal = min(1440, max(1, newGoal))
    }
    
    func updateYearlyGoal(to newGoal: Int) {
        yearlyReadingGoal = min(1460, max(1, newGoal))
    }
    
    func addMinutesRead(minutes: Int) {
        todayMinutesRead = max(0, todayMinutesRead + minutes)
    }
    
    func updateProgress(for bookId: UUID, progress: Double, currentPage: Int, addMinutes: Int = 0) {
        if let index = books.firstIndex(where: { $0.id == bookId }) {
            var book = books[index]
            book.progress = min(1.0, max(0.0, progress))
            book.currentPage = min(book.pages, max(0, currentPage))
            if addMinutes > 0 {
                book.timeReadMinutes += addMinutes
                todayMinutesRead += addMinutes
            }
            if book.progress >= 1.0 {
                book.isCurrentlyReading = false
                book.isToBeRead = false
                // If it wasn't completed before, we increment the yearly total
                if books[index].progress < 1.0 {
                    yearlyBooksRead += 1
                }
            }
            books[index] = book
        }
    }
    
    func toggleCurrentlyReading(for book: Book) {
        if let index = books.firstIndex(where: { $0.id == book.id }) {
            books[index].isCurrentlyReading.toggle()
            if books[index].isCurrentlyReading {
                books[index].isToBeRead = false
            }
        }
    }
    
    func toggleToBeRead(for book: Book) {
        if let index = books.firstIndex(where: { $0.id == book.id }) {
            books[index].isToBeRead.toggle()
            if books[index].isToBeRead {
                books[index].isCurrentlyReading = false
            }
        }
    }
}
