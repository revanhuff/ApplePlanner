//
//  TaskEditor.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import SwiftUI

struct TaskEditor: View {
    @Binding var task: Task
    @State var isNew = false
    
    @Environment(\.dismiss) private var dismiss
    @FocusState var focusedTask: EventTask?
    @State private var isAddingSubject = false
    
    @ObservedObject var subjectData: SubjectData
    
    var body: some View {
        
        List {
            
            HStack {
                //Image(systemName: task.symbol)
                    //.foregroundColor(Color(task.color))
                Text("Assignment:")
                TextField("New Assignment", text: $task.title)
            }
            
            VStack(alignment: .leading, spacing: 0) {
                HStack{
                    //Text("Subject:")
                    //TextField("Enter Subject", text: $task.subject)
                    Picker("Subject", selection: Binding(
                        get: { task.subject },
                        set: { newSubjectName in
                            task.subject = newSubjectName
                            if let matchedSubject = subjectData.subjects.first(where: { $0.name == newSubjectName }) {
                                task.symbol = matchedSubject.symbol
                                task.color = matchedSubject.color
                            }
                        })) {
                        ForEach(subjectData.subjects.map(\.name), id: \.self) { name in
                            Text(name).tag(name)
                        }
                    }
                    
                    Button{
                        isAddingSubject = true
                    }label: {
                        Image(systemName: "slider.horizontal.3")
                    }
                    .buttonStyle(.plain)
                }
            }
            .listRowSeparator(.visible)
            

            
            
            HStack{
                Text("Notes:")
                TextField("Optional", text: $task.notes)
            }
            .padding(.bottom, 30)
            
            DatePicker("Date", selection: $task.date/*, displayedComponents: [.date, .time]*/)
                .labelsHidden()
                .listRowSeparator(.hidden)
                //.datePickerStyle(GraphicalDatePickerStyle())
            
            Toggle(isOn: $task.notify1Hour) {
                Text("Notify 1 Hour Before")
            }
            
            Toggle(isOn: $task.notify2Hour) {
                Text("Notify 2 Hours Before")
            }
            Toggle(isOn: $task.notify1Day) {
                Text("Notify 1 Day Before")
            }
            Toggle(isOn: $task.notify2Day) {
                Text("Notify 2 Days Before")
            }
            Toggle(isOn: $task.notify1Week) {
                Text("Notify 1 Week Before")
            }
            
        }
        .sheet(isPresented: $isAddingSubject) {
           SubjectViewer(subjectData: subjectData)
                .onDisappear{
                    isAddingSubject = false
                }
        }
        
        /*
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
        .sheet(isPresented: $isAddingSubject) {
            //SymbolPicker(task: $task)
        }*/
    }
}

#Preview {
    TaskEditor(task: .constant(Task()), isNew: true, subjectData: SubjectData())
        .environmentObject(PlannerData())
}

