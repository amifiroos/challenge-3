//
//  ContentView.swift
//  challenge-3
//
//  Created by Hamidah Firoos on 19/06/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        MainTabView()
        
    }
}

#Preview {
    ContentView()
        .environment(BookStore())
}

