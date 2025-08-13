//
//  ScheduleBlockView.swift
//  Planner
//
//  Created by Evan Huff on 8/9/25.
//

import SwiftUI
//import UIKit

struct ScheduleBlockView: View {
    
    @Binding var scheduleBlock: ScheduleBlock
    var subject: Subject
    
    //@State var size = 115.0       //75 for < 30, 90 for < 60, 115 for < 120, else 130
    
    private var size: CGFloat {
        switch distance {
        case ..<30:
            return 75
        case ..<60:
            return 90
        case ..<120:
            return 115
        default:
            return 130
        }
    }
    
    private var formattedStartTime: String {
        if let date = Calendar.current.date(from: scheduleBlock.startTime) {
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a"
            return formatter.string(from: date)
        } else {
            return "Invalid time"
        }
    }
    private var formattedEndTime: String {
        if let date = Calendar.current.date(from: scheduleBlock.endTime) {
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a"
            return formatter.string(from: date)
        } else {
            return "Invalid time"
        }
    }
    
    private var distance: Int {
        guard let start = Calendar.current.date(from: scheduleBlock.startTime),
              let end = Calendar.current.date(from: scheduleBlock.endTime) else {
            return 0
        }
        let interval = end.timeIntervalSince(start)
        return max(Int(interval / 60), 0)
    }

    
    var body: some View {
        VStack {
            HStack {
                VStack {
                    Text(formattedStartTime)
                        .font(.footnote)
                        .foregroundStyle(.primary)
                    
                    RoundedRectangle(cornerRadius: 25)
                        .fill(.primary)
                        .frame(width: 5, height: size - 50)
                    
                    Text(formattedEndTime)
                        .font(.footnote)
                }
                
                VStack() {
                    
                    
                    HStack {
                        
                        
                        
                        VStack(alignment: .leading) {
                            Text(subject.name)
                            //Text("Subject")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text(subject.classNumber)
                            //Text("Class #")
                            
                            Text(subject.location)
                            //Text("Location")
                        }
                        .padding(.leading)
                        
                        Spacer()
                        
                        Image(systemName: subject.symbol)
                            .foregroundColor(Color(subject.color))
                            .font(.largeTitle)
                            .padding(.trailing)
                    }
                    
                }
                .frame(width: 300, height: size)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(25)
                //.shadow(radius: 3)
            }
        }
        .frame(width: 380, height: size)
        //.background(Color(.gray))
    }
}

#Preview {
    ScheduleBlockView(
        scheduleBlock: .constant(ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 12, minute: 0), endTime: DateComponents(hour: 13, minute: 15), day: "Monday")),
        subject: Subject.example
    )
}
