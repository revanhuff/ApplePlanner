//
//  PlannerApp.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//  Initially heavily based on Date Planner from Swift Playground

import SwiftUI

// After saving tasks, reschedule all related notifications to keep them up to date.

@main
struct PlannerApp: App {
    
    @StateObject private var plannerData = PlannerData()
    @StateObject private var subjectData = SubjectData()
    
    var body: some Scene {
        WindowGroup {
            TaskList(plannerData: plannerData, subjectData: subjectData)
                .task { plannerData.load() }
                .onChange(of: plannerData.tasks) {
                    plannerData.save()
                    plannerData.rescheduleAllNotifications()
                }
                .task { subjectData.load() }
                .onChange(of: subjectData.subjects) { subjectData.save() }
        }
    }
}
