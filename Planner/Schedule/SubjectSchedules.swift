//
//  SubjectSchedules.swift
//  Planner
//
//  Created by Evan Huff on 8/9/25.
//

import SwiftUI

struct SubjectSchedules: View {
    
    @Environment(\.dismiss) private var dismiss
    @Binding var subject: Subject
    @State private var showingSheet = false
    @ObservedObject var subjectData: SubjectData
    
    var body: some View {
        
        
        
        NavigationView {
            VStack {
                /*Button("Add") { showingSheet = true }
                    .sheet(isPresented: $showingSheet) {
                        ScheduleAdd(subjectData: subjectData, subject: $subject)
                    }*/
                
                Text(subject.name)
                //Text("SubjectName")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                List {
                        ForEach(subject.schedules) { scheduleBlock in
                            Text(scheduleBlock.day)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        if let index = subject.schedules.firstIndex(where: { $0.id == scheduleBlock.id }) {
                                            subject.schedules.remove(at: index)
                                        }
                                        subjectData.save()
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }

                        }
                }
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
                        showingSheet = true
                    }) {
                        Image(systemName: "plus")
                    }
                    .modifier { content in
                        if #available(iOS 26, *) {
                            content.buttonStyle(.glassProminent)
                        } else {
                            content
                        }
                    }
                    .sheet(isPresented: $showingSheet) {
                        ScheduleAdd(subjectData: subjectData, subject: $subject)
                    }
                }
            }
        }
        
    }
}

#Preview {
    SubjectSchedules(subject: .constant(Subject()), subjectData: SubjectData())
}
