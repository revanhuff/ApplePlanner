//
//  TaskRow.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import SwiftUI

struct TaskRow: View {
    
    let task: Task
    
    var body: some View {
        HStack{
            Label{
                VStack(alignment: .leading, spacing: 5){
                    Text(task.title)
                        .fontWeight(.bold)
                    
                    Text(task.date.formatted(date: .abbreviated, time: .omitted))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            } icon: {
                Image(systemName: task.symbol)
                    .foregroundColor(Color(task.color))
            }
        }
    }
}

#Preview {
    TaskRow(task: Task.example)
}
