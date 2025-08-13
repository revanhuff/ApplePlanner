//
//  ScheduleView.swift
//  Planner
//
//  Created by Evan Huff on 8/9/25.
//

import SwiftUI

struct ScheduleView: View {
    
    @ObservedObject var subjectData: SubjectData
    @State var currentDay: String = Date.now.formatted(.dateTime.weekday(.wide))
    
    private func filteredBlocks(for subject: Subject) -> [(offset: Int, element: ScheduleBlock)] {
        subject.schedules.enumerated()
            .filter { $0.element.day == currentDay }
            .sorted {
                let lhs = $0.element.startTime
                let rhs = $1.element.startTime
                if let lHour = lhs.hour, let rHour = rhs.hour, lHour != rHour {
                    return lHour < rHour
                } else if let lMinute = lhs.minute, let rMinute = rhs.minute {
                    return lMinute < rMinute
                } else {
                    return false
                }
            }
    }
    
    var body: some View {
        
        VStack {
            
            HStack {
                Text("Schedule")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.leading, 16)
                Spacer()
            }
            
            
            Picker(selection: $currentDay, label: Text("Day")) {
                Text("M").tag("Monday").fontWeight(.bold)
                Text("T").tag("Tuesday").fontWeight(.bold)
                Text("W").tag("Wednesday").fontWeight(.bold)
                Text("Th").tag("Thursday").fontWeight(.bold)
                Text("F").tag("Friday").fontWeight(.bold)
                Text("S").tag("Saturday").fontWeight(.bold)
                Text("Su").tag("Sunday").fontWeight(.bold)
            }
            .pickerStyle(.segmented)
            .controlSize(.extraLarge)
            .padding()
            
            
            ForEach(subjectData.subjects.indices, id: \.self) { subjectIdx in
                let subject = subjectData.subjects[subjectIdx]
                ForEach(filteredBlocks(for: subject), id: \.offset) { (schedIdx, scheduleBlock) in
                    ScheduleBlockView(
                        scheduleBlock: $subjectData.subjects[subjectIdx].schedules[schedIdx],
                        subject: subject
                    )
                    .padding(.bottom, 6)
                }
            }
        }
        
        
    }
}

#Preview {
    ScheduleView(subjectData: .preview)
}
