//
//  challenge_3App.swift
//  challenge-3
//
//  Created by Hamidah Firoos on 19/06/26.
//

import SwiftUI

@main
struct NookApp: App {
    @State private var store = BookStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
