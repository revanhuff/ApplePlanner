//
//  SubjectViewer.swift
//  Planner
//
//  Created by Evan Huff on 5/15/25.
//

import SwiftUI

struct SubjectViewer: View {
    
    @ObservedObject var subjectData: SubjectData
    
    @State var isAddingNewSubject = false
    @State private var newSubject = Subject()
    
    @State var selection: Subject?
    
    var body: some View {
        NavigationStack {
            Text("Current Subjects")
                .font(.title2)
                .fontWeight(.bold)
            
            List(selection: $selection) {
                ForEach(subjectData.subjects) { subject in
                    Label {
                        Text(subject.name)
                            .swipeActions {
                                Button(role: .destructive) {
                                    subjectData.remove(subject)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    } icon: {
                        Image(systemName: subject.symbol)
                            .foregroundStyle(Color(subject.color))
                            .padding(.trailing, 15)
                    }
                    
                }
            }
            .toolbar {
                ToolbarItem {
                    Button {
                        //newSubject = Subject()
                        isAddingNewSubject = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isAddingNewSubject) {
                NavigationStack {
                    SubjectEditor(subject: $newSubject, isNew: true)
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button("Cancel") {
                                    isAddingNewSubject = false
                                }
                            }
                            ToolbarItem {
                                Button {
                                    subjectData.add(newSubject)
                                    subjectData.save()
                                    isAddingNewSubject = false
                                } label: {
                                    Text("Add")
                                }
                                .disabled(newSubject.name.isEmpty)
                            }
                        }
                }
            }
        }
        
    }
}

#Preview {
    SubjectViewer(subjectData: SubjectData())
}
