//
//  Color+Nook.swift
//  challenge-3
//

import SwiftUI
import UIKit

extension Color {
    static var nookBackground: Color {
        Color(uiColor: UIColor { traitCollection in
            if traitCollection.userInterfaceStyle == .dark {
                // Dark warm charcoal
                return UIColor(red: 0.12, green: 0.10, blue: 0.09, alpha: 1.0)
            } else {
                // Light warm beige
                return UIColor(red: 0.96, green: 0.94, blue: 0.92, alpha: 1.0)
            }
        })
    }
    
    static var nookCard: Color {
        Color(uiColor: UIColor { traitCollection in
            if traitCollection.userInterfaceStyle == .dark {
                // Dark warm brown card
                return UIColor(red: 0.18, green: 0.15, blue: 0.13, alpha: 1.0)
            } else {
                // White card
                return UIColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
            }
        })
    }
    
    static var nookAccent: Color {
        Color(uiColor: UIColor { traitCollection in
            if traitCollection.userInterfaceStyle == .dark {
                // Golden brown
                return UIColor(red: 0.83, green: 0.64, blue: 0.45, alpha: 1.0)
            } else {
                // Deep warm brown
                return UIColor(red: 0.61, green: 0.43, blue: 0.28, alpha: 1.0)
            }
        })
    }
    
    static var nookTextPrimary: Color {
        Color(uiColor: UIColor { traitCollection in
            if traitCollection.userInterfaceStyle == .dark {
                // Warm off-white
                return UIColor(red: 0.96, green: 0.93, blue: 0.89, alpha: 1.0)
            } else {
                // Dark espresso
                return UIColor(red: 0.17, green: 0.12, blue: 0.07, alpha: 1.0)
            }
        })
    }
    
    static var nookTextSecondary: Color {
        Color(uiColor: UIColor { traitCollection in
            if traitCollection.userInterfaceStyle == .dark {
                // High contrast warm gray for dark mode (contrast ~6.5:1)
                return UIColor(red: 0.72, green: 0.66, blue: 0.61, alpha: 1.0)
            } else {
                // High contrast dark warm gray for light mode (contrast ~5.3:1)
                return UIColor(red: 0.48, green: 0.40, blue: 0.34, alpha: 1.0)
            }
        })
    }
    
    // E-reader Theme Colors
    static var readerSepiaBackground: Color {
        Color(red: 0.94, green: 0.89, blue: 0.82)
    }
    
    static var readerSepiaText: Color {
        Color(red: 0.24, green: 0.16, blue: 0.08)
    }
    
    static var readerAshBackground: Color {
        Color(red: 0.88, green: 0.88, blue: 0.88)
    }
    
    static var readerAshText: Color {
        Color(red: 0.15, green: 0.15, blue: 0.15)
    }
    
    static var readerDarkBackground: Color {
        Color(red: 0.10, green: 0.10, blue: 0.10)
    }
    
    static var readerDarkText: Color {
        Color(red: 0.85, green: 0.85, blue: 0.85)
    }
}

extension ShapeStyle where Self == Color {
    static var nookBackground: Color { Color.nookBackground }
    static var nookCard: Color { Color.nookCard }
    static var nookAccent: Color { Color.nookAccent }
    static var nookTextPrimary: Color { Color.nookTextPrimary }
    static var nookTextSecondary: Color { Color.nookTextSecondary }
    
    static var readerSepiaBackground: Color { Color.readerSepiaBackground }
    static var readerSepiaText: Color { Color.readerSepiaText }
    static var readerAshBackground: Color { Color.readerAshBackground }
    static var readerAshText: Color { Color.readerAshText }
    static var readerDarkBackground: Color { Color.readerDarkBackground }
    static var readerDarkText: Color { Color.readerDarkText }
}

