//
//  PlannerData.swift
//  Planner
//
//  Created by Evan Huff on 5/14/25.
//

import SwiftUI
import UserNotifications


class PlannerData: ObservableObject
{
    @Published var tasks: [Task] = []
    
    init() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            
        }
    }
    
    private func notificationIdentifiers(for task: Task) -> [String] {
        var ids: [String] = []
        if task.notify1Hour { ids.append("task-\(task.id)-1hour") }
        if task.notify2Hour { ids.append("task-\(task.id)-2hour") }
        if task.notify1Day { ids.append("task-\(task.id)-1day") }
        if task.notify2Day { ids.append("task-\(task.id)-2day") }
        if task.notify1Week { ids.append("task-\(task.id)-1week") }
        return ids
    }
    
        func markComplete(_ task: Task) {
            if let idx = tasks.firstIndex(where: { $0.id == task.id }) {
                tasks[idx].status = "Complete"
                // persist if needed
            }
        }
    
        func markInProgress(_ task: Task) {
            if let idx = tasks.firstIndex(where: { $0.id == task.id }) {
                tasks[idx].status = "In Progress"
                // persist if needed
            }
        }
    
    
    func add(_ task: Task){
        tasks.append(task)
        
        //Check all notification booleans and add it to the notification queue
        if(task.notify1Hour)
        {
            let newDate:Date = task.date.addingTimeInterval(-3600)
            //let newDate:Date = task.date.addingTimeInterval(-60)
            let title = "Task Due In 1 Hour"
            let body = task.title
            
            scheduleNotification(identifier: "task-\(task.id)-1hour", title: title, body: body, date: newDate)
        }
        if(task.notify2Hour)
        {
            let newDate:Date = task.date.addingTimeInterval(-7200)
            let title = "Task Due In 2 Hours"
            let body = task.title
            
            scheduleNotification(identifier: "task-\(task.id)-2hour", title: title, body: body, date: newDate)
        }
        if(task.notify1Day)
        {
            let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400)
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
            components.hour = 12
            components.minute = 0
            components.second = 0
            let newDate = calendar.date(from: components)!
            
            let title = "Task Due In 1 Day"
            let body = task.title
            
            scheduleNotification(identifier: "task-\(task.id)-1day", title: title, body: body, date: newDate)
        }
        if(task.notify2Day)
        {
            let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400 * 2)
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
            components.hour = 12
            components.minute = 0
            components.second = 0
            let newDate = calendar.date(from: components)!
            
            let title = "Task Due In 1 Day"
            let body = task.title
            
            scheduleNotification(identifier: "task-\(task.id)-2day", title: title, body: body, date: newDate)
        }
        if(task.notify1Week)
        {
            let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400 * 7)
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
            components.hour = 12
            components.minute = 0
            components.second = 0
            let newDate = calendar.date(from: components)!
            
            let title = "Task Due In 1 Day"
            let body = task.title
            
            scheduleNotification(identifier: "task-\(task.id)-1week", title: title, body: body, date: newDate)
        }
        
    }
    
    func update(_ task: Task) {
        // Remove any previously scheduled notifications for this task
        let ids = notificationIdentifiers(for: task)
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ids)
        
        // Update the task in the array
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
        }
        
        // Reschedule notifications for the updated task
        if task.notify1Hour {
            let newDate = task.date.addingTimeInterval(-3600)
            let title = "Task Due In 1 Hour"
            let body = task.title
            scheduleNotification(identifier: "task-\(task.id)-1hour", title: title, body: body, date: newDate)
        }
        if task.notify2Hour {
            let newDate = task.date.addingTimeInterval(-7200)
            let title = "Task Due In 2 Hours"
            let body = task.title
            scheduleNotification(identifier: "task-\(task.id)-2hour", title: title, body: body, date: newDate)
        }
        if task.notify1Day {
            let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400)
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
            components.hour = 12
            components.minute = 0
            components.second = 0
            let newDate = calendar.date(from: components)!
            let title = "Task Due In 1 Day"
            let body = task.title
            scheduleNotification(identifier: "task-\(task.id)-1day", title: title, body: body, date: newDate)
        }
        if task.notify2Day {
            let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400 * 2)
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
            components.hour = 12
            components.minute = 0
            components.second = 0
            let newDate = calendar.date(from: components)!
            let title = "Task Due In 2 Days"
            let body = task.title
            scheduleNotification(identifier: "task-\(task.id)-2day", title: title, body: body, date: newDate)
        }
        if task.notify1Week {
            let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400 * 7)
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
            components.hour = 12
            components.minute = 0
            components.second = 0
            let newDate = calendar.date(from: components)!
            let title = "Task Due In 1 Week"
            let body = task.title
            scheduleNotification(identifier: "task-\(task.id)-1week", title: title, body: body, date: newDate)
        }
        
        save()
    }
    
    func remove(_ task: Task) {
        let ids = notificationIdentifiers(for: task)
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ids)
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
            print("Failed to load from file. Backup data used \(error)")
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
    
    
    func scheduleNotification(identifier: String, title: String, body: String, date: Date) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: date)
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling notification: \(error)")
            }
        }
        
        
        
    }
    
    /// Removes and reschedules notifications for all tasks in the planner.
    public func rescheduleAllNotifications() {
        let center = UNUserNotificationCenter.current()
        // Remove all existing task-related notifications
        let allIds = tasks.flatMap { notificationIdentifiers(for: $0) }
        center.removePendingNotificationRequests(withIdentifiers: allIds)
        // Reschedule notifications for each task
        for task in tasks {
            if task.status != "Complete" {
                if task.notify1Hour {
                    let newDate = task.date.addingTimeInterval(-3600)
                    let title = "Task Due In 1 Hour"
                    let body = task.title
                    scheduleNotification(identifier: "task-\(task.id)-1hour", title: title, body: body, date: newDate)
                }
                if task.notify2Hour {
                    let newDate = task.date.addingTimeInterval(-7200)
                    let title = "Task Due In 2 Hours"
                    let body = task.title
                    scheduleNotification(identifier: "task-\(task.id)-2hour", title: title, body: body, date: newDate)
                }
                if task.notify1Day {
                    let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400)
                    let calendar = Calendar.current
                    var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
                    components.hour = 12
                    components.minute = 0
                    components.second = 0
                    let newDate = calendar.date(from: components)!
                    let title = "Task Due In 1 Day"
                    let body = task.title
                    scheduleNotification(identifier: "task-\(task.id)-1day", title: title, body: body, date: newDate)
                }
                if task.notify2Day {
                    let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400 * 2)
                    let calendar = Calendar.current
                    var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
                    components.hour = 12
                    components.minute = 0
                    components.second = 0
                    let newDate = calendar.date(from: components)!
                    let title = "Task Due In 2 Days"
                    let body = task.title
                    scheduleNotification(identifier: "task-\(task.id)-2day", title: title, body: body, date: newDate)
                }
                if task.notify1Week {
                    let newDateBeforeTimeChange = task.date.addingTimeInterval(-86400 * 7)
                    let calendar = Calendar.current
                    var components = calendar.dateComponents([.year, .month, .day], from: newDateBeforeTimeChange)
                    components.hour = 12
                    components.minute = 0
                    components.second = 0
                    let newDate = calendar.date(from: components)!
                    let title = "Task Due In 1 Week"
                    let body = task.title
                    scheduleNotification(identifier: "task-\(task.id)-1week", title: title, body: body, date: newDate)
                }
            }
        }
    }
    
    func getCountNotStarted() -> Int
    {
        var count = 0
        
        for task in tasks {
            if task.status == "Not Started"{
                count += 1
            }
        }
        
        return count
    }

    func getCountInProgress() -> Int
    {
        var count = 0
        
        for task in tasks {
            if task.status == "In Progress"{
                count += 1
            }
        }
        return count
    }
    
    func getCountDone() -> Int
    {
        var count = 0
        
        for task in tasks {
            if task.status == "Complete" {
                count += 1
            }
        }
        return count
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

