//
//  Subject.swift
//  Planner
//
//  Created by Evan Huff on 5/15/25.
//

import SwiftUI


struct Subject: Identifiable, Hashable, Codable {
    
    var id = UUID()
    var name = ""
    
    //var symbol = ""
    // we also need color
    
    static var delete = Subject(name: "trash")
}


