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
    
    private var blocksForCurrentDay: [(subjectIdx: Int, schedIdx: Int, subject: Subject, block: ScheduleBlock)] {
        var blocks: [(subjectIdx: Int, schedIdx: Int, subject: Subject, block: ScheduleBlock)] = []
        for (subjectIdx, subject) in subjectData.subjects.enumerated() {
            for (schedIdx, block) in subject.schedules.enumerated() {
                if block.day == currentDay {
                    blocks.append((subjectIdx, schedIdx, subject, block))
                }
            }
        }
        return blocks.sorted {
            guard
                let lhsDate = Calendar.current.date(from: $0.block.startTime),
                let rhsDate = Calendar.current.date(from: $1.block.startTime)
            else { return false }
            return lhsDate < rhsDate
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
            
            
            ForEach(blocksForCurrentDay, id: \.block.id) { element in
                ScheduleBlockView(
                    scheduleBlock: $subjectData.subjects[element.subjectIdx].schedules[element.schedIdx],
                    subject: element.subject
                )
                .padding(.bottom, 6)
            }
        }
        
        
    }
}

#Preview {
    ScheduleView(subjectData: .preview)
}
