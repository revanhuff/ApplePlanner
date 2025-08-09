//
//  SubjectSchedules.swift
//  Planner
//
//  Created by Evan Huff on 8/9/25.
//

import SwiftUI

struct SubjectSchedules: View {
    
    @Binding var subject: Subject
    @State private var showingSheet = false
    @ObservedObject var subjectData: SubjectData
    
    var body: some View {
        Button("Add") {
            showingSheet = true
        }
        .sheet(isPresented: $showingSheet) {
            ScheduleAdd(subjectData: subjectData, subject: $subject)
        }
        Text(subject.name)
        ForEach(subject.schedules) { scheduleBlock in
            Text(scheduleBlock.day)
            
        }
    }
}

#Preview {
    SubjectSchedules(subject: .constant(Subject()), subjectData: SubjectData())
}
