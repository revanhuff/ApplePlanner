//
//  PlannerApp.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//  Initially heavily based on Date Planner from Swift Playground

import SwiftUI

@main
struct PlannerApp: App {
    
    @StateObject private var plannerData = PlannerData()
    
    var body: some Scene {
        WindowGroup {
            TaskList(plannerData: plannerData)
                .task {
                    plannerData.load()
                }
                .onChange(of: plannerData.tasks) {
                    plannerData.save()
                }
        }
    }
}
