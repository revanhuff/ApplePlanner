//
//  Task.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import SwiftUI

struct Task: Identifiable, Hashable, Codable
{
    var id = UUID()

    var title = ""
    var subject = ""
    var symbol : String = SubjectSymbols.randomName()
    var color: RGBAColor = ColorOptions.random().rgbaColor
    var date = Date.now
    var notes = ""
    var notify1Hour: Bool = false
    var notify2Hour: Bool = false
    var notify1Day: Bool = false
    var notify2Day: Bool = false
    var notify1Week: Bool = false
    
    
    //Extra variables that could be used later
    var notifyMe: Bool = false
    var urgent: Bool = false
    var status: String = ""
    
    
    var period: Period
    {
        if date < Date.now
        {
            return .past
        }
        else if date < Date.now.sevenDaysOut
        {
            return .nextSevenDays
        }
        else if date < Date.now.thirtyDaysOut
        {
            return .nextThirtyDays
        }
        else
        {
            return .future
        }
    }
     
    
    
    static var example = Task(
        title: "Assignment 1",
        subject: "SE361",
        date: Date.now,
        notes: ""
    )
    
    static var delete = Task(title: "trash")
}

extension Date {
    var sevenDaysOut: Date {
        Calendar.autoupdatingCurrent.date(byAdding: .day, value: 7, to: self) ?? self
    }
    
    var thirtyDaysOut: Date {
        Calendar.autoupdatingCurrent.date(byAdding: .day, value: 30, to: self) ?? self
    }
}
