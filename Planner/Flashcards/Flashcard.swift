//
//  Flashcard.swift
//  Planner
//
//  Created by Evan Huff on 7/20/25.
//
import SwiftUI
import Playgrounds


struct Flashcard: Hashable, Identifiable, Codable {
    
    var id = UUID()
    
    var front: String
    var back: String
    
    
}




