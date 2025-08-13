//
//  SubjectData.swift
//  Planner
//
//  Created by Evan Huff on 5/15/25.
//

import SwiftUI

class SubjectData: ObservableObject {
    @Published var subjects: [Subject] = []
    
    func add(_ subject: Subject) {
        subjects.append(subject)
    }
    
    
    func remove(_ subject: Subject) {
        subjects.removeAll() { $0.id == subject.id}
        save()
    }
    
    
    func getBindingToSubject(_ subject: Subject) -> Binding<Subject>? {
        guard let index = self.subjects.firstIndex(where: { $0.id == subject.id }) else { return nil }
        return Binding<Subject>(
            get: { self.subjects[index] },
            set: { self.subjects[index] = $0 }
        )
    }
    
    private static func getSubjectsFileURL() throws -> URL {
        //FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("subjects.data")
        guard let iCloudURL = FileManager.default.url(forUbiquityContainerIdentifier: "iCloud.com.astra463.Planner") else {
            throw NSError(domain: "iCloudUnavailable", code: 1, userInfo: [NSLocalizedDescriptionKey: "iCloud not available"])
        }
        let documentsURL = iCloudURL.appendingPathComponent("Documents")
        try FileManager.default.createDirectory(at: documentsURL, withIntermediateDirectories: true)
        return documentsURL.appendingPathComponent("subjects.data")
    }
    
    func load() {
        do {
            let fileURL = try SubjectData.getSubjectsFileURL()
            let data = try Data(contentsOf: fileURL)
            subjects = try JSONDecoder().decode([Subject].self, from: data)
            print("Subjects loaded: \(subjects.count)")
        } catch {
            print("Failed to load subjects from file.")
        }
    }
    
    func save() {
        do {
            let fileURL = try SubjectData.getSubjectsFileURL()
            let data = try JSONEncoder().encode(subjects)
            try data.write(to: fileURL, options: [.atomic, .completeFileProtection])
            print("Subjects saved")
        } catch {
            print("Unable to save subjects. Error: \(error)")
        }
    }
    
}

extension SubjectData {
    static var preview: SubjectData {
        let data = SubjectData()
        data.subjects = [
            .example,
            Subject(
                name: "Math",
                location: "Room 101",
                classNumber: "MATH101",
                symbol: "function",
                color: .init(r: 0.8, g: 0.3, b: 0.2, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 8, minute: 0), endTime: DateComponents(hour: 9, minute: 0), day: "Monday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 13, minute: 30), endTime: DateComponents(hour: 14, minute: 30), day: "Monday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 10, minute: 0), endTime: DateComponents(hour: 11, minute: 0), day: "Wednesday")
                ]
            ),
            Subject(
                name: "English",
                location: "Room 202",
                classNumber: "ENG202",
                symbol: "book",
                color: .init(r: 0.2, g: 0.4, b: 0.9, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 9, minute: 15), endTime: DateComponents(hour: 10, minute: 15), day: "Tuesday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 14, minute: 0), endTime: DateComponents(hour: 15, minute: 0), day: "Thursday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 16, minute: 0), endTime: DateComponents(hour: 17, minute: 0), day: "Tuesday")
                ]
            ),
            Subject(
                name: "History",
                location: "Room 303",
                classNumber: "HIST303",
                symbol: "clock",
                color: .init(r: 0.7, g: 0.5, b: 0.2, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 11, minute: 0), endTime: DateComponents(hour: 12, minute: 0), day: "Friday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 15, minute: 0), endTime: DateComponents(hour: 16, minute: 0), day: "Friday")
                ]
            ),
            Subject(
                name: "Science",
                location: "Room 404",
                classNumber: "SCI404",
                symbol: "atom",
                color: .init(r: 0.3, g: 0.8, b: 0.4, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 10, minute: 15), endTime: DateComponents(hour: 11, minute: 15), day: "Monday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 8, minute: 30), endTime: DateComponents(hour: 9, minute: 30), day: "Thursday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 9, minute: 0), endTime: DateComponents(hour: 10, minute: 0), day: "Friday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 13, minute: 0), endTime: DateComponents(hour: 14, minute: 0), day: "Friday")
                ]
            ),
            Subject(
                name: "Art",
                location: "Room 105",
                classNumber: "ART105",
                symbol: "paintpalette",
                color: .init(r: 0.9, g: 0.6, b: 0.3, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 14, minute: 0), endTime: DateComponents(hour: 15, minute: 0), day: "Wednesday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 15, minute: 15), endTime: DateComponents(hour: 16, minute: 15), day: "Wednesday")
                ]
            ),
            Subject(
                name: "Music",
                location: "Room 106",
                classNumber: "MUS106",
                symbol: "music.note",
                color: .init(r: 0.5, g: 0.3, b: 0.7, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 11, minute: 30), endTime: DateComponents(hour: 12, minute: 30), day: "Tuesday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 13, minute: 0), endTime: DateComponents(hour: 14, minute: 0), day: "Tuesday")
                ]
            ),
            Subject(
                name: "Physical Education",
                location: "Gym",
                classNumber: "PE107",
                symbol: "figure.walk",
                color: .init(r: 0.2, g: 0.7, b: 0.5, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 16, minute: 0), endTime: DateComponents(hour: 17, minute: 0), day: "Friday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 10, minute: 0), endTime: DateComponents(hour: 11, minute: 0), day: "Sunday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 15, minute: 30), endTime: DateComponents(hour: 16, minute: 30), day: "Sunday")
                ]
            ),
            Subject(
                name: "Spanish",
                location: "Room 108",
                classNumber: "SPAN108",
                symbol: "globe",
                color: .init(r: 0.9, g: 0.3, b: 0.4, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 9, minute: 0), endTime: DateComponents(hour: 10, minute: 0), day: "Saturday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 14, minute: 0), endTime: DateComponents(hour: 15, minute: 0), day: "Saturday")
                ]
            ),
            Subject(
                name: "French",
                location: "Room 109",
                classNumber: "FR109",
                symbol: "bonjour",
                color: .init(r: 0.3, g: 0.6, b: 0.8, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 12, minute: 0), endTime: DateComponents(hour: 13, minute: 0), day: "Monday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 15, minute: 0), endTime: DateComponents(hour: 16, minute: 0), day: "Tuesday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 11, minute: 0), endTime: DateComponents(hour: 12, minute: 0), day: "Saturday")
                ]
            ),
            Subject(
                name: "Computer Science",
                location: "Lab 201",
                classNumber: "CS201",
                symbol: "desktopcomputer",
                color: .init(r: 0.1, g: 0.5, b: 0.7, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 9, minute: 0), endTime: DateComponents(hour: 10, minute: 0), day: "Wednesday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 10, minute: 30), endTime: DateComponents(hour: 11, minute: 30), day: "Thursday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 15, minute: 0), endTime: DateComponents(hour: 16, minute: 0), day: "Thursday")
                ]
            ),
            Subject(
                name: "Biology",
                location: "Lab 202",
                classNumber: "BIO202",
                symbol: "leaf",
                color: .init(r: 0.4, g: 0.8, b: 0.1, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 12, minute: 0), endTime: DateComponents(hour: 13, minute: 0), day: "Sunday")
                ]
            ),
            Subject(
                name: "Chemistry",
                location: "Lab 203",
                classNumber: "CHEM203",
                symbol: "flask",
                color: .init(r: 0.6, g: 0.3, b: 0.8, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 13, minute: 30), endTime: DateComponents(hour: 14, minute: 30), day: "Saturday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 16, minute: 0), endTime: DateComponents(hour: 17, minute: 0), day: "Saturday")
                ]
            ),
            Subject(
                name: "Economics",
                location: "Room 110",
                classNumber: "ECON110",
                symbol: "dollarsign.circle",
                color: .init(r: 0.8, g: 0.8, b: 0.3, a: 1),
                schedules: [
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 12, minute: 30), endTime: DateComponents(hour: 13, minute: 30), day: "Thursday"),
                    ScheduleBlock(id: UUID(), startTime: DateComponents(hour: 16, minute: 30), endTime: DateComponents(hour: 17, minute: 30), day: "Thursday")
                ]
            )
        ]
        return data
    }
}

