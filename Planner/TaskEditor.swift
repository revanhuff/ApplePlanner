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
    @State private var isPickingSymbol = false //Maybe add symbol picking later
    
    var body: some View {
        
        List {
            
            HStack {
                Text("Assignment:")
                TextField("New Assignment", text: $task.title)
            }
            
            HStack{
                Text("Subject:")
                TextField("Enter Subject", text: $task.subject)
            }
            
            HStack{
                Text("Notes:")
                TextField("Optional", text: $task.notes)
            }
            .padding(.bottom, 30)
            
            DatePicker("Date", selection: $task.date, displayedComponents: [.date])
                .labelsHidden()
                .listRowSeparator(.hidden)
                .datePickerStyle(GraphicalDatePickerStyle())
        }
        
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
        .sheet(isPresented: $isPickingSymbol) {
            //SymbolPicker(task: $task)
        }
    }
}

#Preview {
    TaskEditor(task: .constant(Task()), isNew: true)
        .environmentObject(PlannerData())
}
