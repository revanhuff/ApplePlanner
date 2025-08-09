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
    var location = ""
    var classNumber = ""
    
    var symbol : String = SubjectSymbols.randomName()
    var color: RGBAColor = ColorOptions.random().rgbaColor
    // we also need color
    
    var schedules: [ScheduleBlock] = []
    
    static var example = Subject(
        name: "Example Subject",
        schedules: []
    )
    
    
    
    static var delete = Subject(name: "trash", schedules: [])
}
