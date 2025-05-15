//
//  PlannerData.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import SwiftUI

class PlannerData: ObservableObject
{
    @Published var tasks: [Task] = []
    
    
    func add(_ task: Task){
        tasks.append(task)
    }
    
    func remove(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
        save()
    }
    
    func sortedTasks(period: Period) -> Binding<[Task]> {
        Binding<[Task]>(
                    get: {
                        self.tasks
                            .filter { $0.period == period}
                            .sorted { $0.date < $1.date }
                    },
                    set: { tasks in
                        for task in tasks {
                            if let index = self.tasks.firstIndex(where: { $0.id == task.id }) {
                                self.tasks[index] = task
                            }
                        }
                    }
                )
    }
    
    func getBindingToTask(_ task: Task) -> Binding<Task>? {
        Binding<Task>(
            get: {
                guard let index = self.tasks.firstIndex(where: {$0.id == task.id}) else {return Task.delete}
                return self.tasks[index]
            },
            set: {task in
                guard let index = self.tasks.firstIndex(where: { $0.id == task.id }) else {return}
                self.tasks[index] = task
            }
        )
    }
    
    private static func getTasksFileURL() throws -> URL {
        //FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("tasks.data")
        guard let iCloudURL = FileManager.default.url(forUbiquityContainerIdentifier: "iCloud.com.astra463.Planner") else {
            throw NSError(domain: "iCloudUnavailable", code: 1, userInfo: [NSLocalizedDescriptionKey: "iCloud not available"])
        }
        let documentsURL = iCloudURL.appendingPathComponent("Documents")
        try FileManager.default.createDirectory(at: documentsURL, withIntermediateDirectories: true)
        return documentsURL.appendingPathComponent("tasks.data")
    }
    
    func load() {
        do {
            let fileURL = try PlannerData.getTasksFileURL()
            let data = try Data(contentsOf: fileURL)
            tasks = try JSONDecoder().decode([Task].self, from: data)
            print("Tasks loaded: \(tasks.count)")
        } catch {
            print("Failed to load from file. Backup data used")
        }
    }
    
    func save(){
        do{
            let fileURL = try PlannerData.getTasksFileURL()
            let data = try JSONEncoder().encode(tasks)
            try data.write(to: fileURL, options: [.atomic, .completeFileProtection])
            print("Tasks saved")
        } catch {
            print("Unable to save. Error: \(error)")
        }
    }
    
}


enum Period: String, CaseIterable, Identifiable {
    case nextSevenDays = "Next 7 Days"
    case nextThirtyDays = "Next 30 Days"
    case future = "Future"
    case past = "Past"
    
    var id: String { self.rawValue }
    var name: String { self.rawValue }
}

extension Date {
    static func from(month: Int, day: Int, year: Int) -> Date {
        var dateComponents = DateComponents()
        dateComponents.year = year
        dateComponents.month = month
        dateComponents.day = day
        
        let calendar = Calendar(identifier: .gregorian)
        if let date = calendar.date(from: dateComponents) {
            return date
        } else {
            return Date.now
        }
    }

    static func roundedHoursFromNow(_ hours: Double) -> Date {
        let exactDate = Date(timeIntervalSinceNow: hours)
        guard let hourRange = Calendar.current.dateInterval(of: .hour, for: exactDate) else {
            return exactDate
        }
        return hourRange.end
    }
}
