//
//  ChatTheme+Auto.swift
//
//
//  Created by btoms20 on 22.01.2025.
//

import SwiftUI

// MARK: Accent Color Theme, with default backgrounds

extension View {
    /// Creates and applies a `ChatTheme` to your `ChatView` based around the provided `accentColor`
    /// - Parameters:
    ///   - color: The main accent color of your `ChatView`
    public func chatTheme(accentColor: Color, images: ChatTheme.Images = .init()) -> some View {
        self.chatTheme(ChatTheme(accentColor: accentColor, images: images))
    }
}

// stub for earlier versions
#if swift(<6.0)
extension Color {
    func mix(with color: Color, by: CGFloat) -> Color {
        return color
    }
}
#endif
