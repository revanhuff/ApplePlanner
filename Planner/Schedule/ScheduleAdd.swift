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
        
        NavigationView {
            List {
                Picker(selection: $day, label: Text("Day")) {
                    Text("Monday").tag("Monday")
                    Text("Tuesday").tag("Tuesday")
                    Text("Wednesday").tag("Wednesday")
                    Text("Thursday").tag("Thursday")
                    Text("Friday").tag("Friday")
                    Text("Saturday").tag("Saturday")
                    Text("Sunday").tag("Sunday")
                }
                .pickerStyle(.automatic)
                
                DatePicker("Start Time", selection: $startTimeFull, displayedComponents: .hourAndMinute)
                    .datePickerStyle(.wheel)
                    
                
                DatePicker("End Time", selection: $endTimeFull, displayedComponents: .hourAndMinute)
                    .datePickerStyle(.wheel)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.backward")
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button (action: {
                        //showingSheet = true
                        let newBlock = ScheduleBlock(
                            id: UUID(),
                            startTime: Calendar.current.dateComponents([.hour, .minute], from: startTimeFull),
                            endTime: Calendar.current.dateComponents([.hour, .minute], from: endTimeFull),
                            day: day
                        )
                        subject.schedules.append(newBlock)
                        subjectData.save()
                        dismiss()
                    }) {
                        Image(systemName: "checkmark")
                    }
                    .modifier { content in
                        if #available(iOS 26, *) {
                            content.buttonStyle(.glassProminent)
                        } else {
                            content
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ScheduleAdd(subjectData: SubjectData(), subject: .constant(Subject()))
}
