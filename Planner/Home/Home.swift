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
    
    var body: some View {
        
        var countNotStarted = plannerData.getCountNotStarted()
        
        ZStack {
            Color.white
                .ignoresSafeArea(.all)
                .fbmWarpingShader()
            
            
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
                        Text("Total not done: \(countNotStarted)")
                            .font(.headline)
                        Spacer()
                    }
                }
                .frame(width: 350, height: 175)
                .background(.red)
                .cornerRadius(20)
                .shadow(radius: 10)
                
                Spacer()
                
                
                
                SubjectGridScroll(subjectData: subjectData)
                
            }
            
            
            
        }
        
        
    }
}

#Preview {
    Home(subjectData: SubjectData(), plannerData: PlannerData())
}
