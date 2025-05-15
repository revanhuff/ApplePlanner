//
//  EventTask.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import Foundation

struct EventTask: Identifiable, Hashable, Codable
{
    var id = UUID()
    var text: String
    var isCompleted = false
    var isNew = false
}
