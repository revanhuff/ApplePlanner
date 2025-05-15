//
//  TaskList.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import SwiftUI

struct TaskList: View {
    
    @ObservedObject var plannerData: PlannerData
    @State private var isAddingNewTask = false
    @State private var newTask = Task()
    
    @State private var selection: Task?
    
    var body: some View
    {
        NavigationSplitView {
            List(selection: $selection) {
                ForEach(Period.allCases) { period in
                    Section(content: {
                        ForEach(plannerData.sortedTasks(period: period)) {
                            $task in
                            TaskRow(task: task)
                                .tag(task)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        //selection = nil
                                        plannerData.remove(task)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                        }
                    }, header: {
                        Text(period.name)
                            .font(.callout)
                            .foregroundColor(.secondary)
                            .fontWeight(.bold)
                    })
                    .disabled(plannerData.sortedTasks(period: period).isEmpty)
                }
            }
            .navigationTitle("Planner")
            .toolbar{
                ToolbarItem {
                    Button {
                        newTask = Task()
                        isAddingNewTask = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isAddingNewTask) {
                NavigationStack {
                    TaskEditor(task: $newTask, isNew: true)
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button("Cancel"){
                                    isAddingNewTask = false
                                }
                            }
                            ToolbarItem {
                                Button {
                                    plannerData.add(newTask)
                                    isAddingNewTask = false
                                } label: {
                                    Text("Add")
                                }
                                .disabled(newTask.title.isEmpty)
                                .disabled(newTask.subject.isEmpty)
                            }
                        }
                }
            }
        } detail: {
            ZStack {
                if let task = selection, let taskBinding =        plannerData.getBindingToTask(task) {
                    TaskEditor(task: taskBinding)
                } else {
                    Text("Select an Assignment")
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

#Preview {
    TaskList(plannerData: PlannerData())
}
