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
    
    
    func getBindingToSubject(_ subject: Subject) -> Binding<Subject> {
        Binding<Subject>(
            get: {
                guard let index = self.subjects.firstIndex(where: {$0.id == subject.id}) else {return Subject.delete}
                return self.subjects[index]
            },
            set: { subject in
                guard let index = self.subjects.firstIndex(where: { $0.id == subject.id}) else {return}
                self.subjects[index] = subject
            }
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
