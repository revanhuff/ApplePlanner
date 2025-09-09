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
    @State private var isNew = true
    
    @State var selection: Subject?
    
    var body: some View {
        NavigationStack {
            Text("Current Subjects")
                .font(.title2)
                .fontWeight(.bold)
            
            List(selection: $selection) {
                ForEach(subjectData.subjects) { subject in
                    Button {
                        newSubject = subject
                        isNew = false
                        isAddingNewSubject = true
                    } label: {
                        Label {
                            Text(subject.name)
                        } icon: {
                            Image(systemName: subject.symbol)
                                .foregroundStyle(Color(subject.color))
                                .padding(.trailing, 15)
                        }
                    }
                    .swipeActions {
                        Button(role: .destructive) {
                            subjectData.remove(subject)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
            .toolbar {
                ToolbarItem {
                    Button {
                        newSubject = Subject()
                        isNew = true
                        isAddingNewSubject = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isAddingNewSubject) {
                NavigationStack {
                    SubjectEditor(subject: $newSubject, isNew: isNew)
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button("Cancel") {
                                    isAddingNewSubject = false
                                }
                            }
                            ToolbarItem {
                                Button {
                                    if isNew {
                                        subjectData.add(newSubject)
                                    } else {
                                        if let idx = subjectData.subjects.firstIndex(where: { $0.id == newSubject.id }) {
                                            subjectData.subjects[idx] = newSubject
                                        }
                                    }
                                    subjectData.save()
                                    isAddingNewSubject = false
                                } label: {
                                    Text(isNew ? "Add" : "Save")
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
