//
//  TaskList.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import SwiftUI
//import UIKit

struct TaskList: View {
    
    @ObservedObject var plannerData: PlannerData
    @ObservedObject var subjectData: SubjectData
    
    @State private var isAddingNewTask = false
    @State private var newTask = Task()
    
    @State private var selection: Task?
    
    @State private var isAddingNewSubject = false
    @State private var newSubject = Subject()
    @State private var isActive = false
    
    @EnvironmentObject var palette: ColorPaletteManager
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    @State private var shaderOn: Bool = UserDefaults.standard.bool(forKey: "ShaderOn")
    
    var body: some View
    {
        ZStack {
            
            NavigationSplitView {
                
                ZStack {
                    if horizontalSizeClass == .compact{
                        if isActive && shaderOn{
                            Color.white
                                .fbmWarpingShader(colorA: palette.color1, colorB: palette.color2, colorC: palette.color3)
                                .ignoresSafeArea()
                        }
                        
                    }
                    
                    let incompleteTasksByPeriod: [Period: [Task]] = {
                        var dict: [Period: [Task]] = [:]
                        for period in Period.allCases {
                            dict[period] = plannerData.tasks.filter { $0.period == period && $0.status != "Complete" }.sorted { $0.date < $1.date }
                        }
                        return dict
                    }()
                    let completeTasks = plannerData.tasks.filter { $0.status == "Complete" }.sorted { $0.date < $1.date }
                    
                    List(selection: $selection) {
                        ForEach(Period.allCases) { period in
                            Section(content: {
                                ForEach(incompleteTasksByPeriod[period] ?? [], id: \.id) { task in
                                    TaskRow(task: task)
                                        .tag(task)
                                        .swipeActions(edge: .trailing) {
                                            Button(role: .destructive) {
                                                plannerData.remove(task)
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                        .swipeActions(edge: .leading) {
                                            
                                            Button() {
                                                //task.status = "Complete"
                                                plannerData.markComplete(task)
                                            } label: {
                                                Label("", systemImage: "checkmark")
                                            }
                                            .tint(.green)
                                            
                                            Button() {
                                                plannerData.markInProgress(task)
                                            } label: {
                                                Label("", systemImage: "progress.indicator")
                                            }
                                            .tint(.yellow)
                                        }
                                }
                            }, header: {
                                Text(period.name)
                                    .font(.callout)
                                    .foregroundColor(.secondary)
                                    .fontWeight(.bold)
                            })
                            .disabled((incompleteTasksByPeriod[period] ?? []).isEmpty)
                        }
                        if !completeTasks.isEmpty {
                            Section(header: Text("Complete").font(.callout).foregroundColor(.secondary).fontWeight(.bold)) {
                                ForEach(completeTasks, id: \.id) { task in
                                    TaskRow(task: task)
                                        .tag(task)
                                        .swipeActions {
                                            Button(role: .destructive) {
                                                plannerData.remove(task)
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                            }
                        }
                    }
                    .scrollContentBackground(.hidden)
                    //.background(Color.white)
                    .navigationBarTitleDisplayMode(.inline)
                    .refreshable {
                        plannerData.load()
                        subjectData.load()
                    }
                    .toolbar {
                        ToolbarItem {
                            Button {
                                newTask = Task()
                                isAddingNewTask = true
                            } label: {
                                Image(systemName: "plus")
                            }
                        }
                    }
                    .toolbar(.visible, for: .navigationBar)
                    .sheet(isPresented: $isAddingNewTask) {
                        NavigationStack {
                            TaskEditor(task: $newTask, isNew: true, subjectData: subjectData)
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
                        .background(Color.clear)
                    }
                }
                .background(Color.clear)
                .navigationTitle("Planner")
                .onAppear {
                    isActive = true
                    shaderOn = UserDefaults.standard.bool(forKey: "ShaderOn")
                }
                .onDisappear { isActive = false }
            } detail: {
                
                ZStack {
                    if shaderOn {
                        Color.white
                            .fbmWarpingShader(colorA: palette.color1, colorB: palette.color2, colorC: palette.color3)
                            .ignoresSafeArea()
                    }
                    
                    if let task = selection, let taskBinding = plannerData.getBindingToTask(task) {
                        TaskEditor(task: taskBinding, subjectData: subjectData)
                            .onDisappear {
                                plannerData.update(taskBinding.wrappedValue)
                            }
                    } else {
                        Text("Select an Assignment")
                            .foregroundStyle(.secondary)
                    }
                }
                .background(Color.clear)
            }
        }
        //.background(Color.clear.ignoresSafeArea(edges: .all))
        
    }
}

#Preview {
    TaskList(plannerData: PlannerData(), subjectData:  SubjectData())
        .environmentObject(ColorPaletteManager())
}
