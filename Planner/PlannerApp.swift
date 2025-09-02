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
    @StateObject private var subjectData = SubjectData()
    @StateObject private var paletteManager = ColorPaletteManager()
    
    @State private var needsOnboarding: Bool = !UserDefaults.standard.bool(forKey: "hasOnboarded")
    
    
    var body: some Scene {
        WindowGroup {
            MainView(plannerData: plannerData, subjectData: subjectData)
                .task { plannerData.load() }
                .task { subjectData.load() }
                .environmentObject(paletteManager)
                .fullScreenCover(isPresented: $needsOnboarding, content: { OnboardMain(needsOnboarding: $needsOnboarding).interactiveDismissDisabled(true) })
        }
    }
}

