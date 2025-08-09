//
//  ScheduleAdd.swift
//  Planner
//
//  Created by Evan Huff on 8/9/25.
//

import SwiftUI

struct ScheduleAdd: View {
    
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var subjectData: SubjectData
    
    @Binding var subject: Subject
    
    @State private var day: String = "Monday"
    @State private var startTimeFull = Date.now
    @State private var endTimeFull = Date.now
    
    var body: some View {
        
        
        Button("Confirm") {
            let newBlock = ScheduleBlock(
                id: UUID(),
                startTime: Calendar.current.dateComponents([.hour, .minute], from: startTimeFull),
                endTime: Calendar.current.dateComponents([.hour, .minute], from: endTimeFull),
                day: day
            )
            subject.schedules.append(newBlock)
            subjectData.save()
            dismiss()
        }
        .padding()

        
        
        Picker(selection: $day, label: Text("Picker")) {
            Text("Sunday").tag("Sunday")
            Text("Monday").tag("Monday")
            Text("Tuesday").tag("Tuesday")
            Text("Wednesday").tag("Wednesday")
            Text("Thursday").tag("Thursday")
            Text("Friday").tag("Friday")
            Text("Saturday").tag("Saturday")
        }
        
        DatePicker("Select Start Time", selection: $startTimeFull, displayedComponents: .hourAndMinute)
        
        DatePicker("Select End Time", selection: $endTimeFull, displayedComponents: .hourAndMinute)
        
    }
}

#Preview {
    ScheduleAdd(subjectData: SubjectData(), subject: .constant(Subject()))
}
