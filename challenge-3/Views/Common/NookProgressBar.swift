//
//  NookProgressBar.swift
//  challenge-3
//

import SwiftUI

struct NookProgressBar: View {
    let progress: Double
    var height: CGFloat = 6
    var trackColor: Color = .nookTextSecondary.opacity(0.15)
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(trackColor)
                
                Capsule()
                    .fill(.nookAccent)
                    .frame(width: geo.size.width * CGFloat(min(1.0, max(0.0, progress))))
            }
        }
        .frame(height: height)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("Reading progress"))
        .accessibilityValue(Text(String(format: "%.0f percent", min(1.0, max(0.0, progress)) * 100)))
    }
}

#Preview {
    NookProgressBar(progress: 0.43)
        .padding()
}
