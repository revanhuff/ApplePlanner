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
        ZStack {
            /*
            Color.white
                .ignoresSafeArea(.all)
                .fbmWarpingShader()
             */
            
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
                            }))
                        {
                            ForEach(subjectData.subjects.map(\.name), id: \.self) { name in
                                Text(name).tag(name)
                            }
                        }
                        .pickerStyle(.wheel)
                        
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
                
                Picker("Status", selection: $task.status) {
                    Text("Not Started").tag("Not Started")
                    Text("In Progress").tag("In Progress")
                    Text("Complete").tag("Complete")
                }
                .pickerStyle(.segmented)
                
                DatePicker("Date", selection: $task.date/*, displayedComponents: [.date, .time]*/)
                    .labelsHidden()
                    .listRowSeparator(.hidden)
                    .datePickerStyle(GraphicalDatePickerStyle())
                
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
            //.background(.clear)
            .scrollContentBackground(.hidden)
            .listRowBackground(Color.clear)
            .onAppear {
                if task.status.isEmpty {
                    task.status = "Not Started"
                }
                // If the date is not set or we're adding a new task, default to today at 11:59 PM
                if isNew /*|| Calendar.current.isDateInToday(task.date) == false */{
                    var components = Calendar.current.dateComponents([.year, .month, .day], from: Date())
                    components.hour = 23
                    components.minute = 59
                    if let newDate = Calendar.current.date(from: components) {
                        task.date = newDate
                    }
                }
            }
            .sheet(isPresented: $isAddingSubject) {
               SubjectViewer(subjectData: subjectData)
                    .onDisappear{
                        isAddingSubject = false
                    }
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

