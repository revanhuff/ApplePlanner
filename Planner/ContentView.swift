//
//  ContentView.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var plannerData: PlannerData
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView(plannerData: PlannerData())
}
