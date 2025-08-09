//
//  ScheduleBlock.swift
//  Planner
//
//  Created by Evan Huff on 8/9/25.
//

import SwiftUI
import Foundation

struct ScheduleBlock: Hashable, Identifiable, Codable {
    var id: UUID
    
    var startTime: DateComponents
    var endTime: DateComponents
    var day: String
}
