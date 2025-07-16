//
//  Home.swift
//  Planner
//
//  Created by Evan Huff on 6/18/25.
//
//
import SwiftUI

struct Home: View {
    
    @ObservedObject var subjectData: SubjectData
    @ObservedObject var plannerData: PlannerData
    @State private var isActive = false
    
    var body: some View {
        
        var countNotStarted = plannerData.getCountNotStarted()
        var countInProgress = plannerData.getCountInProgress()
        var countDone = plannerData.getCountDone()
        var totalCount = countNotStarted + countInProgress + countDone
        
        ZStack {
            if isActive {
                Color.white
                    .ignoresSafeArea(.all)
                    .fbmWarpingShader()
            }
            
            
            VStack() {
                HStack {
                    Text(Date.now.formatted(date: .long, time: .omitted))
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.primary)
                        .padding(.leading, 16)
                        .padding(.vertical, 16)
                        
                    Spacer()
                }
                
                Spacer()
                
                VStack {
                    HStack{
                        Spacer()
                        Gauge(value: Double(countNotStarted + countInProgress), in: 0...Double(totalCount)) {
                            /*@START_MENU_TOKEN@*/Text("Label")/*@END_MENU_TOKEN@*/
                        } currentValueLabel: {
                            Text(countNotStarted + countInProgress, format: .number)
                        } minimumValueLabel: {
                            Text("0")
                        } maximumValueLabel: {
                            Text(String(totalCount))
                        }
                        .tint(Gradient(colors: [.blue, .green, .pink]))
                        .gaugeStyle(.accessoryCircular)
                        
                        Spacer()
                    }
                }
                .frame(width: 175, height: 150)
                .background(Color.gray.opacity(0.5))
                .cornerRadius(20)
                .shadow(radius: 10)
                
                Spacer()
                
                
                
                SubjectGridScroll(subjectData: subjectData)
                
            }
            
            
            
        }
        .onAppear { isActive = true }
        .onDisappear { isActive = false }
        
        
    }
}

#Preview {
    Home(subjectData: SubjectData(), plannerData: PlannerData())
}
