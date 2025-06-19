//
//  Home.swift
//  Planner
//
//  Created by Evan Huff on 6/18/25.
//

import SwiftUI

struct Home: View {
    
    var body: some View {
        
        ZStack {
            Color.white
                .ignoresSafeArea(.all)
                .fbmWarpingShader()
            
            
            VStack(alignment: .leading) {
                HStack {
                    Text(Date.now.formatted(date: .long, time: .omitted))
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.primary)
                        .padding(.leading, 16)
                        .padding(.vertical, 16)
                        
                    Spacer()
                }
                
                Text("Test")
                
                
                Spacer()
            }
            
        }
        
        
    }
}

#Preview {
    Home()
}
