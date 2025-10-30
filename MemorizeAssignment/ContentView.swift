//
//  ContentView.swift
//  MemorizeAssignment
//
//  Created by Adrian GC on 8/2/25.
//

import SwiftUI

struct ContentView: View {
    @State private var theme = "xmas"
    var emojiArray = [["🎅", "🎄", "🎁", "✨", "🎅", "🎄", "🎁", "✨" ],["🎃", "👻", "🍬", "🦇", "🎃", "👻", "🍬", "🦇"],["🦃", "🍽", "🥧", "🏈", "🦃", "🍽", "🥧", "🏈"]]
    let themeMap = ["xmas": 0, "halloween": 1, "thanksgiving": 2]
    
    var body: some View {
        // the theme value isn't available until after SwiftUI has created the view's storage, meaning themeIndex has to be created in the body
        let themeIndex = themeMap[theme] ?? 0
        let emojiCount = emojiArray[themeIndex].count
        var randomizeEmojis = emojiArray[themeIndex].shuffled()
        
        VStack {
            Text("Memorize")
                .font(.largeTitle)
            Spacer()
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 85), spacing: 0)], spacing: 0) {
                ForEach(0..<emojiCount, id: \.self) { index in
                    CardView(cardEmoji: randomizeEmojis[index])
                        .aspectRatio(2/3, contentMode: .fit)
                        .padding(4)
                }
            }
            .foregroundColor(.orange)
            .padding()
            Spacer()
            ButtonThemes(theme: $theme)
            Spacer()
        }
    }
}

struct ButtonThemes: View {
    @Binding var theme: String
    var currentlySelected = "⬅️"
    
    var body: some View {
        VStack {
            Button(action: {
                theme = "xmas"
            }) {
                Image(systemName: "gift.fill")
                Text("Xmas")
                Text( theme == "xmas" ? currentlySelected : "")
            }
            Button(action: {
                theme = "halloween"
            }) {
                Image(systemName: "pawprint.fill")
                Text("Halloween")
                Text( theme == "halloween" ? currentlySelected : "")
            }
            Button(action: {
                theme = "thanksgiving"
            }) {
                Image(systemName: "leaf.fill")
                Text("Thanksgiving")
                Text( theme == "thanksgiving" ? currentlySelected : "")
            }
        }
    }
}

struct CardView: View {
    @State var isFaceUp: Bool = false
    var cardEmoji: String
    
    var body: some View {
        ZStack {
            if isFaceUp {
                RoundedRectangle(cornerRadius: 12.0)
                    .foregroundColor(.white)
                RoundedRectangle(cornerRadius: 12.0)
                    .strokeBorder(lineWidth: 2.0)
                Text(cardEmoji).font(.largeTitle)
            } else {
                RoundedRectangle(cornerRadius: 12.0)
            }
        }
        .onTapGesture {
            isFaceUp = !isFaceUp
        }
    }
}

#Preview {
    ContentView()
}
