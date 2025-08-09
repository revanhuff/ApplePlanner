//
//  FlashcardSet.swift
//  Planner
//
//  Created by Evan Huff on 7/20/25.
//

import Foundation
import SwiftUI
import Playgrounds

let flashcard1 = Flashcard(front: "What is the capital of France?", back: "Paris")
let flashcard2 = Flashcard(front: "What is 2 + 2?", back: "4")
let flashSet = FlashcardSet(name: "Sample Set", flashcards: [flashcard1, flashcard2])

struct FlashcardSet: Hashable, Identifiable, Codable {
    var id = UUID()
    var name: String
    
    //var subject: String
    
    var flashcards: [Flashcard]
}

struct SetView: View {
    
    var flashSet: FlashcardSet
    
    var body: some View {
        ForEach(flashSet.flashcards) { card in
            cardView(card: card)
        }
    }
}

struct cardView: View {
    
    var card: Flashcard
    
    var body: some View {
        VStack {
            HStack {
                //Spacer()
                Text("Front").bold()
                Spacer()
                Text(card.front)
                Spacer()
            }
            
            HStack {
                //Spacer()
                Text("Back").bold()
                Spacer()
                Text(card.back)
                Spacer()
            }
            
        }
    }
}


#Playground {
    let flashcard1 = Flashcard(front: "What is the capital of France?", back: "Paris")
    let flashcard2 = Flashcard(front: "What is 2 + 2?", back: "4")
    let set = FlashcardSet(name: "Sample Set", flashcards: [flashcard1, flashcard2])
}

#Preview {
    SetView(flashSet: flashSet)
    //cardView(card: flashcard1)
}
