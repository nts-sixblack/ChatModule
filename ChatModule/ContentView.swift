//
//  ContentView.swift
//  ChatModule
//
//  Created by Thanh Sau on 6/9/25.
//

import SwiftUI

struct ContentView: View {
    
    let romeo = User(id: "romeo", name: "Romeo Montague", avatarURL: nil, isCurrentUser: true)
    let juliet = User(id: "juliet", name: "Juliet Capulet", avatarURL: nil, isCurrentUser: false)

    let monday = try! Date.iso8601Date.parse("2025-05-12")
    let tuesday = try! Date.iso8601Date.parse("2025-05-13")
    
    @State private var theme: ExampleThemeState = .accent
    @State private var color = Color.blue
    
    var body: some View {
        ChatView(messages: [
            Message(
                id: "26tb", user: romeo, status: .read, createdAt: monday,
                text: "And I’ll still stay, to have thee still forget"),
            Message(
                id: "zee6", user: romeo, status: .read, createdAt: monday,
                text: "# Forgetting any other home but this"),

            Message(
                id: "oWUN", user: juliet, status: .read, createdAt: monday,
                text: "**Forgetting any other home but this**"),
            Message(
                id: "P261", user: juliet, status: .read, createdAt: monday,
                text: "*Forgetting any other home but this*"),
            Message(
                id: "46hu", user: juliet, status: .read, createdAt: monday,
                text: "> Forgetting any other home but this"),
            Message(
                id: "Gjbm", user: juliet, status: .read, createdAt: monday,
                text: "`Forgetting any other home but this`"),
            Message(
                id: "IhRQ", user: juliet, status: .read, createdAt: monday,
                text: "And with a silken thread plucks it back again"),
            Message(
                id: "kwWd", user: juliet, status: .read, createdAt: monday,
                text: "So loving-jealous of his liberty"),

            Message(
                id: "9481", user: romeo, status: .read, createdAt: tuesday,
                text: "I would I were thy bird"),

            Message(
                id: "dzmY", user: juliet, status: .sent, createdAt: tuesday, text: "Sweet, so would I"),
            Message(
                id: "r5HH", user: juliet, status: .sent, createdAt: tuesday,
                text: "Yet I should kill thee with much cherishing"),
            Message(
                id: "quy1", user: juliet, status: .sent, createdAt: tuesday,
                text: "Good night, good night. Parting is such sweet sorrow"),
            Message(
                id: "Mwh6", user: juliet, status: .sending, createdAt: tuesday,
                text: "That I shall say 'Good night' till it be morrow"),
            
        ]) { draft in }
            .keyboardDismissMode(.onDrag)
            .messageUseMarkdown(true)
            .chatTheme(
                accentColor: color,
                images: theme.images
            )
    }
}

enum ExampleThemeState: String {
    case accent
    case image
    
    @available(iOS 18, *)
    case themed
    
    var title:String {
        self.rawValue.capitalized
    }
    
    func next() -> ExampleThemeState {
        switch self {
        case .accent:
            if #available(iOS 18.0, *) {
                return .themed
            } else {
                return .image
            }
        case .themed:
            return .image
        case .image:
            return .accent
        }
    }
    
    var images: ChatTheme.Images {
        switch self {
        case .accent, .themed: return .init()
        case .image:
            return .init(
                background: ChatTheme.Images.Background(
                    portraitBackgroundLight: Image("chatBackgroundLight"),
                    portraitBackgroundDark: Image("chatBackgroundDark"),
                    landscapeBackgroundLight: Image("chatBackgroundLandscapeLight"),
                    landscapeBackgroundDark: Image("chatBackgroundLandscapeDark")
                )
            )
        }
    }
    
    var isAccent: Bool {
        if #available(iOS 18.0, *) {
            return self != .themed
        }
        return true
    }
}

#Preview {
    ContentView()
}
