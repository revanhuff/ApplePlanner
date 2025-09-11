//
//  MainView.swift
//  Planner
//
//  Created by Evan Huff on 6/18/25.
//

import SwiftUI

struct MainView: View {
    
    @ObservedObject var plannerData: PlannerData
    @ObservedObject var subjectData: SubjectData
    
    var body: some View {
        
        ZStack {
            
            
            
            TabView {
                Tab("Home", systemImage: "house.fill") {
                    Home(subjectData: subjectData, plannerData: plannerData)
                }
                
                Tab("Planner", systemImage: "books.vertical.fill") {
                    TaskList(plannerData: plannerData, subjectData: subjectData)
                        .onChange(of: plannerData.tasks) {
                            plannerData.save()
                            plannerData.rescheduleAllNotifications()
                        }
                        .onChange(of: subjectData.subjects) { subjectData.save() }
                }
                
                /*Tab("Notes", systemImage: "note.text") {
                    Text("Not yet implemented.")
                    //ScheduleView(subjectData: subjectData)
                }*/
                Tab("Settings", systemImage: "gear") {
                    ShaderColorSettings()
                }
            }
            .tabViewStyle(.tabBarOnly)
            //.tabBarMinimizeBehavior(.onScrollDown)
            .modifier { content in
                if #available(iOS 26, *) {
                    content.tabBarMinimizeBehavior(.onScrollDown)
                } else {
                    content
                }
            }
            //.ignoresSafeArea(.all)
        }
        //.ignoresSafeArea(.all)
        
        
    }
}

#Preview {
    MainView(plannerData: PlannerData(), subjectData:  SubjectData())
        .environmentObject(ColorPaletteManager())
}

