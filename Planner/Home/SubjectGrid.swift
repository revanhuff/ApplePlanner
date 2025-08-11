//
//  SubjectGrid.swift
//  Planner
//
//  Created by Evan Huff on 6/19/25.
//

import SwiftUI

struct SubjectGrid: View {
    
    let subject: Subject
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: subject.symbol)
                    .foregroundColor(.white)
                    .font(.system(size: 40))
                    .padding()
                
                Spacer()
            }
            //.padding(.bottom, 4)
            
            HStack {
                Text(subject.name)
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.leading, 13)
                    .lineLimit(1)
                    .truncationMode(.tail)
                    //.frame(height: 28, alignment: .leading)
                
                Spacer()
            }
            
        }
        .frame(width: 150, height: 125)
        //.background(Color(subject.color))
        .shadow(radius: 5)
        //.glassEffect(.clear.tint(Color(subject.color).opacity(0.6)), in: .rect(cornerRadius: 35.0))
        .modifier { content in
            if #available(iOS 26, *) {
                content.glassEffect(.clear.tint(Color(subject.color).opacity(0.6)), in: .rect(cornerRadius: 35.0))
            } else {
                content
            }
        }
    }
}

#Preview {
    SubjectGrid(subject: Subject.example)
}
